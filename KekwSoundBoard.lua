-- KekwSoundBoard: núcleo. Lee las frases de /decir y reproduce su sonido.
local addonName, ns = ...

-- Opciones guardadas como bits en Kekw_ignoreMode (mismos valores que la versión antigua).
local IGNORE_ENEMY  = 2   -- no reproducir lo que dice la otra facción
local IGNORE_SOUNDS = 4   -- no reproducir sonidos
local IGNORE_EMOTES = 8   -- no mostrar las líneas "Nombre invoca..."
local PLAY_NSFW     = 16  -- reproducir los sonidos marcados como NSFW
local IGNORE_RAID   = 32  -- nada dentro de bandas

local SOUND_COOLDOWN = 2  -- segundos mínimos entre sonidos de otros jugadores
local STOP_FADE_MS = 400
local MAX_RECENT = 15
local EXTENSIONS = { ".mp3", ".ogg", ".wav" }

-- Frase que dice quien para su propio sonido para los demás.
-- Cada cliente solo para los sonidos que inició ese mismo jugador.
local STOP_TEXT = "* stops the music *"
local STOP_MSG = " para su sonido."

ns.CHANNELS = {
	{ id = "Master", label = "General" },
	{ id = "SFX", label = "Efectos" },
	{ id = "Music", label = "Música" },
	{ id = "Dialog", label = "Diálogo" },
	{ id = "Ambience", label = "Ambiente" },
}

local DEFAULT_SETTINGS = {
	channel = "Master",
	oneAtATime = true,
	hideMinimap = false,
	deathLaugh = true,	-- risa de payaso (solo para ti) al morir
}

local DEATH_LAUGH_FILE = "Interface\\AddOns\\KekwSoundBoard\\Sounds\\payaso.wav"

function ns.PlayDeathLaugh()
	PlaySoundFile(DEATH_LAUGH_FILE, Kekw_settings.channel)
end

local phrases = {}        -- texto del chat -> clave del sonido
local playablePath = {}   -- clave -> ruta que el juego aceptó
local nextSoundTime = 0
local enemyTextKey        -- "AllianceEnemyText" o "HordeEnemyText", se resuelve tarde
local commandList         -- líneas de /kekw list
local slashRegistered = false
local active = {}         -- sonidos sonando: { handle, key, sender, mine }
local ticker
local listeners = {}

---
--- Utilidades
---

local function Print(text, r, g, b)
	DEFAULT_CHAT_FRAME:AddMessage(text, r, g, b)
end
ns.Print = Print

local function PrintLines(lines)
	for _, line in ipairs(lines) do
		Print(line)
	end
end

local function Debug(...)
	if not ns.debug then return end
	local parts = {}
	for i = 1, select("#", ...) do
		parts[#parts + 1] = tostring((select(i, ...)))
	end
	Print("|cff888888Kekw:|r " .. table.concat(parts, " "))
end

-- La UI se suscribe para enterarse de cambios (sonidos, opciones, recientes).
function ns.OnChange(callback)
	listeners[#listeners + 1] = callback
end

local function Notify()
	for _, callback in ipairs(listeners) do
		callback()
	end
end

local function GetMode()
	if type(Kekw_globalIgnoreMode) == "number" then
		return Kekw_globalIgnoreMode
	end
	return Kekw_ignoreMode or 0
end

local function SetMode(mode)
	Kekw_ignoreMode = mode
	if type(Kekw_globalIgnoreMode) == "number" then
		Kekw_globalIgnoreMode = mode
	end
	Notify()
end

local function Has(flag)
	return bit.band(GetMode(), flag) ~= 0
end

local function SetFlag(flag, on)
	local mode = GetMode()
	if on then
		mode = bit.bor(mode, flag)
	else
		mode = bit.band(mode, bit.bnot(flag))
	end
	SetMode(mode)
end

local function InRaidInstance()
	local inInstance, instanceType = IsInInstance()
	return inInstance and instanceType == "raid"
end

-- La facción puede ser nil justo al entrar al juego: se pide cuando hace falta.
local function GetEnemyTextKey()
	if not enemyTextKey then
		local faction = UnitFactionGroup("player")
		if faction == "Alliance" or faction == "Horde" then
			enemyTextKey = faction .. "EnemyText"
		end
	end
	return enemyTextKey
end

local function BuildPhrases()
	local enemyKey = GetEnemyTextKey()
	for key, entry in pairs(ns.data) do
		local texts = { entry.text, entry.alttext, enemyKey and entry[enemyKey] }
		for i = 1, 3 do
			local text = texts[i]
			if type(text) == "string" and text ~= "" then
				phrases[text] = key
			end
		end
	end
	return enemyKey ~= nil
end

local function FindKey(name)
	if not name or name == "" then return nil end
	if ns.data[name] then return name end
	local lower = string.lower(name)
	for key in pairs(ns.data) do
		if string.lower(key) == lower then return key end
	end
end
ns.FindKey = FindKey

local function AddRecent(key)
	local recent = Kekw_recent
	for i = #recent, 1, -1 do
		if recent[i] == key then table.remove(recent, i) end
	end
	table.insert(recent, 1, key)
	while #recent > MAX_RECENT do
		table.remove(recent)
	end
end

---
--- Sonido
---

local function PruneActive()
	for i = #active, 1, -1 do
		if not C_Sound.IsPlaying(active[i].handle) then
			table.remove(active, i)
		end
	end
	if #active == 0 and ticker then
		ticker:Cancel()
		ticker = nil
	end
end

local function Watch()
	if not ticker then
		ticker = C_Timer.NewTicker(0.5, function()
			local before = #active
			PruneActive()
			if #active ~= before then Notify() end
		end)
	end
end

-- Para en tu cliente los sonidos que cumplan `match` (o todos).
local function StopWhere(match)
	local stopped = 0
	for i = #active, 1, -1 do
		local sound = active[i]
		if not match or match(sound) then
			StopSound(sound.handle, STOP_FADE_MS)
			table.remove(active, i)
			stopped = stopped + 1
		end
	end
	if stopped > 0 then Notify() end
	return stopped
end

function ns.StopAll()
	return StopWhere(nil)
end

local function TryPlay(path)
	local willPlay, handle = PlaySoundFile(path, Kekw_settings.channel)
	if willPlay then return handle or true end
end

local function PlayEntrySound(key, sender, mine)
	local entry = ns.data[key]
	if not entry or not entry.file then return false end

	if Kekw_settings.oneAtATime then
		StopWhere(nil)
	end

	local handle
	local known = playablePath[key]
	if known then
		handle = TryPlay(known)
	else
		local candidates = { entry.file }
		if not string.find(string.lower(entry.file), "%.%a%a%a$") then
			for _, ext in ipairs(EXTENSIONS) do
				candidates[#candidates + 1] = entry.file .. ext
			end
		end
		for _, path in ipairs(candidates) do
			handle = TryPlay(path)
			if handle then
				playablePath[key] = path
				break
			end
		end
	end

	if not handle then
		Debug("no se pudo reproducir", entry.file)
		return false
	end
	if type(handle) == "number" then
		active[#active + 1] = { handle = handle, key = key, sender = sender, mine = mine }
		Watch()
		Notify()
	end
	return true
end

-- Lista de lo que suena ahora, la más reciente primero.
function ns.GetActive()
	PruneActive()
	local list = {}
	for i = #active, 1, -1 do
		list[#list + 1] = active[i]
	end
	return list
end

function ns.HasOwnActive()
	PruneActive()
	for _, sound in ipairs(active) do
		if sound.mine then return true end
	end
	return false
end

local function SoundAllowed(entry)
	if Has(IGNORE_SOUNDS) then return false end
	if entry.nsfw and not Has(PLAY_NSFW) then return false end
	return true
end

---
--- Frases que llegan por /decir
---

local function IsOwnName(sender)
	return Ambiguate(sender, "short") == UnitName("player")
end

-- Devuelve la clave, la entrada y si hay que mostrar la línea "Nombre invoca...".
-- Se usa también desde el filtro del chat, así que no puede tener efectos.
local function Classify(text)
	if issecretvalue(text) then return nil end
	local key = phrases[text]
	if not key then return nil end
	local entry = ns.data[key]
	if not entry then return nil end

	if Has(IGNORE_RAID) and InRaidInstance() then return nil end
	local enemyKey = GetEnemyTextKey()
	if enemyKey and entry[enemyKey] == text and Has(IGNORE_ENEMY) then return nil end

	local showLine = entry.msg ~= nil and not Has(IGNORE_EMOTES)
	return key, entry, showLine
end

local function ShowLine(sender, msg)
	local info = ChatTypeInfo["EMOTE"]
	Print(Ambiguate(sender, "short") .. msg, info.r, info.g, info.b)
end

local function OnSay(text, sender)
	if issecretvalue(text) or issecretvalue(sender) then return end

	if text == STOP_TEXT then
		local stopped = StopWhere(function(sound) return sound.sender == sender end)
		if stopped > 0 and not Has(IGNORE_EMOTES) then
			ShowLine(sender, STOP_MSG)
		end
		return
	end

	local key, entry, showLine = Classify(text)
	if not key then return end
	Debug("frase", key, "de", sender)

	if showLine then
		ShowLine(sender, entry.msg)
	end

	local mine = IsOwnName(sender)
	-- Tus propios sonidos no esperan al tiempo entre sonidos.
	if SoundAllowed(entry) and (mine or GetTime() >= nextSoundTime) then
		if PlayEntrySound(key, sender, mine) and not mine then
			nextSoundTime = GetTime() + SOUND_COOLDOWN
		end
	end
end

-- Oculta la frase original de /decir cuando se muestra la línea sustituta.
local function SayFilter(_, _, text, sender)
	if issecretvalue(text) or issecretvalue(sender) then return false end
	if text == STOP_TEXT then
		return not Has(IGNORE_EMOTES)
	end
	local key, _, showLine = Classify(text)
	return key ~= nil and showLine == true
end

---
--- Enviar y parar
---

local function PlayLocal(name)
	local key = FindKey(name)
	if not key then
		Print("KekwSoundBoard: no existe ese sonido. Mira /kekw list.", 1, 0.3, 0.3)
		return
	end
	local entry = ns.data[key]
	if entry.nsfw and not Has(PLAY_NSFW) then
		Print("KekwSoundBoard: ese sonido es NSFW (actívalos en Opciones o con /kekw nsfw).", 1, 0.8, 0.2)
		return
	end
	AddRecent(key)
	PlayEntrySound(key, nil, false)
end
ns.PlayLocal = PlayLocal

local function ChatBlocked()
	if C_ChatInfo.InChatMessagingLockdown() then
		Print("KekwSoundBoard: el juego no deja enviar mensajes ahora mismo.", 1, 0.8, 0.2)
		return true
	end
	return false
end

local function SayPhrase(name)
	local key = FindKey(name)
	if not key then
		Print("KekwSoundBoard: no existe /" .. tostring(name) .. ". Mira /kekw list.", 1, 0.3, 0.3)
		return
	end
	local entry = ns.data[key]

	-- Sin frase no hay nada que decir: se reproduce solo para ti.
	if type(entry.text) ~= "string" or entry.text == "" or ChatBlocked() then
		PlayLocal(key)
		return
	end

	AddRecent(key)
	C_ChatInfo.SendChatMessage(entry.text, "SAY")
	if entry.emote then
		C_ChatInfo.PerformEmote(string.upper(entry.emote), nil, true)
	end
	Notify()
end
ns.SayPhrase = SayPhrase

function ns.SayRandom(keys)
	if not keys or #keys == 0 then return end
	SayPhrase(keys[math.random(#keys)])
end

-- Para tus sonidos en tu cliente y, si alguno salió por /decir, también en el de los demás.
function ns.StopMineForEveryone()
	local hadOwn = ns.HasOwnActive()
	StopWhere(function(sound) return sound.mine end)
	if hadOwn and not ChatBlocked() then
		C_ChatInfo.SendChatMessage(STOP_TEXT, "SAY")
	end
end

---
--- Opciones (las usan /kekw y la pestaña Opciones de la ventana)
---

local function ToggleGlobal(on)
	if on then
		Kekw_globalIgnoreMode = Kekw_ignoreMode or 0
	elseif type(Kekw_globalIgnoreMode) == "number" then
		Kekw_ignoreMode = Kekw_globalIgnoreMode
		Kekw_globalIgnoreMode = false
	end
	Notify()
end

ns.options = {
	{ label = "Reproducir sonidos",
	  get = function() return not Has(IGNORE_SOUNDS) end,
	  set = function(on) SetFlag(IGNORE_SOUNDS, not on); if not on then ns.StopAll() end end },
	{ label = "Mostrar los mensajes (\"Nombre invoca...\")",
	  get = function() return not Has(IGNORE_EMOTES) end,
	  set = function(on) SetFlag(IGNORE_EMOTES, not on) end },
	{ label = "Un sonido a la vez (el nuevo para el anterior)",
	  get = function() return Kekw_settings.oneAtATime end,
	  set = function(on) Kekw_settings.oneAtATime = on; Notify() end },
	{ label = "Escuchar a la otra facción",
	  get = function() return not Has(IGNORE_ENEMY) end,
	  set = function(on) SetFlag(IGNORE_ENEMY, not on) end },
	{ label = "Sonidos dentro de bandas",
	  get = function() return not Has(IGNORE_RAID) end,
	  set = function(on) SetFlag(IGNORE_RAID, not on) end },
	{ label = "Sonidos NSFW",
	  get = function() return Has(PLAY_NSFW) end,
	  set = function(on) SetFlag(PLAY_NSFW, on) end },
	{ label = "Mismas opciones en todos mis personajes",
	  get = function() return type(Kekw_globalIgnoreMode) == "number" end,
	  set = ToggleGlobal },
	{ label = "Botón en el minimapa",
	  get = function() return not Kekw_settings.hideMinimap end,
	  set = function(on) Kekw_settings.hideMinimap = not on; Notify() end },
	{ label = "Risa de payaso al morir (solo tú la oyes)",
	  get = function() return Kekw_settings.deathLaugh end,
	  set = function(on) Kekw_settings.deathLaugh = on end,
	  test = function() ns.PlayDeathLaugh() end },
}

function ns.GetChannelLabel()
	for _, channel in ipairs(ns.CHANNELS) do
		if channel.id == Kekw_settings.channel then return channel.label end
	end
	return Kekw_settings.channel
end

function ns.NextChannel()
	local index = 1
	for i, channel in ipairs(ns.CHANNELS) do
		if channel.id == Kekw_settings.channel then index = i end
	end
	Kekw_settings.channel = ns.CHANNELS[index % #ns.CHANNELS + 1].id
	Notify()
end

---
--- Comandos de barra
---

local function CollectUsedSlashCommands()
	local used = {}
	for name in pairs(SlashCmdList) do
		local i = 1
		local cmd = _G["SLASH_" .. name .. i]
		while cmd do
			used[string.lower(cmd)] = true
			i = i + 1
			cmd = _G["SLASH_" .. name .. i]
		end
	end
	-- Emotes del juego (/dance, /victory...): no se tapan.
	for i = 1, (MAXEMOTEINDEX or 800) do
		for j = 1, 6 do
			local cmd = _G["EMOTE" .. i .. "_CMD" .. j]
			if cmd then used[string.lower(cmd)] = true end
		end
	end
	return used
end

local function RegisterSoundCommands()
	if slashRegistered then return end
	slashRegistered = true

	local used = CollectUsedSlashCommands()
	local skipped = {}
	for key, entry in pairs(ns.data) do
		local id = "KEKWSB_" .. key
		local index = 0
		local names = { key }
		local j = 1
		while entry["cmd" .. j] do
			names[#names + 1] = entry["cmd" .. j]
			j = j + 1
		end
		for _, name in ipairs(names) do
			local cmd = "/" .. string.lower(name)
			if used[cmd] then
				skipped[#skipped + 1] = name
			else
				index = index + 1
				_G["SLASH_" .. id .. index] = cmd
				used[cmd] = true
			end
		end
		if index > 0 then
			SlashCmdList[id] = function() SayPhrase(key) end
		end
	end
	if #skipped > 0 then
		table.sort(skipped)
		Debug("comandos ocupados, usa /kekw NOMBRE:", table.concat(skipped, ", "))
	end
end

local function ShowStatus()
	if Has(IGNORE_SOUNDS) and Has(IGNORE_EMOTES) then
		Print("Kekw: ignorando sonidos y mensajes", 0, 1, 0)
	elseif Has(IGNORE_SOUNDS) then
		Print("Kekw: modo silencio (sin sonidos)", 0, 1, 0)
	end
	if Has(IGNORE_ENEMY) then Print("Kekw: ignorando a la otra facción", 0, 1, 0) end
	if Has(PLAY_NSFW) then Print("Kekw: sonidos NSFW activados", 0, 1, 0) end
	if Has(IGNORE_RAID) then Print("Kekw: sin sonidos dentro de bandas", 0, 1, 0) end
	if type(Kekw_globalIgnoreMode) == "number" then Print("Kekw: opciones globales (todos tus personajes)", 0, 1, 0) end
end

local function List()
	if not commandList then
		local names = {}
		for key, entry in pairs(ns.data) do
			names[#names + 1] = key
			local j = 1
			while entry["cmd" .. j] do
				names[#names + 1] = entry["cmd" .. j]
				j = j + 1
			end
		end
		table.sort(names, function(a, b) return string.lower(a) < string.lower(b) end)
		commandList = {}
		local line = ""
		for _, name in ipairs(names) do
			if string.len(line) + string.len(name) > 60 then
				commandList[#commandList + 1] = line
				line = ""
			end
			line = line .. " " .. name
		end
		commandList[#commandList + 1] = line
	end
	Print("KekwSoundBoard: " .. #commandList .. " líneas de sonidos", 1, 0.82, 0.25)
	PrintLines(commandList)
end

local function SetQuiet()
	SetFlag(IGNORE_SOUNDS, true)
	SetFlag(IGNORE_EMOTES, false)
	ns.StopAll()
	Print("Kekw: modo silencio (sin sonidos)")
end

local function SetIgnore()
	SetFlag(IGNORE_SOUNDS, true)
	SetFlag(IGNORE_EMOTES, true)
	ns.StopAll()
	Print("Kekw: ignorando sonidos y mensajes")
end

local function SetUnignore()
	SetFlag(IGNORE_SOUNDS, false)
	SetFlag(IGNORE_EMOTES, false)
	Print("Kekw: reproduciendo todo")
end

local function Toggle()
	if Has(IGNORE_EMOTES) then
		SetUnignore()
	elseif Has(IGNORE_SOUNDS) then
		SetIgnore()
	else
		SetQuiet()
	end
end

local commands = {
	[""] = function() PrintLines(ns.credits); PrintLines(ns.about) end,
	help = function() PrintLines(ns.about); PrintLines(ns.help) end,
	list = List,
	ui = function() ns.ToggleSoundBrowser() end,
	options = function() ns.ShowOptions() end,
	play = PlayLocal,
	stop = function() ns.StopAll() end,
	stopall = function() ns.StopMineForEveryone() end,
	random = function()
		local keys = {}
		for key, entry in pairs(ns.data) do
			if not entry.nsfw or Has(PLAY_NSFW) then keys[#keys + 1] = key end
		end
		ns.SayRandom(keys)
	end,
	quiet = SetQuiet,
	ignore = SetIgnore,
	unignore = SetUnignore,
	toggle = Toggle,
	pvp = function()
		SetFlag(IGNORE_ENEMY, not Has(IGNORE_ENEMY))
		Print(Has(IGNORE_ENEMY) and "Kekw: ignorando a la otra facción" or "Kekw: escuchando a ambas facciones")
	end,
	nsfw = function() SetFlag(PLAY_NSFW, true); Print("Kekw: sonidos NSFW activados") end,
	sfw = function() SetFlag(PLAY_NSFW, false); Print("Kekw: sonidos NSFW desactivados") end,
	raidignore = function()
		SetFlag(IGNORE_RAID, not Has(IGNORE_RAID))
		Print(Has(IGNORE_RAID) and "Kekw: sin sonidos dentro de bandas" or "Kekw: sonidos también en bandas")
	end,
	global = function()
		ToggleGlobal(type(Kekw_globalIgnoreMode) ~= "number")
		Print(type(Kekw_globalIgnoreMode) == "number" and "Kekw: opciones globales (todos tus personajes)" or "Kekw: opciones solo para este personaje")
	end,
	status = ShowStatus,
	version = function() ns.ShowVersion() end,
	debug = function() ns.debug = not ns.debug; Print("Kekw debug: " .. (ns.debug and "sí" or "no")) end,
}

SLASH_KEKW1 = "/kekw"
SlashCmdList["KEKW"] = function(msg)
	local cmd, rest = string.match(msg or "", "^%s*(%S*)%s*(.-)%s*$")
	cmd = string.lower(cmd or "")
	local handler = commands[cmd]
	if handler then
		handler(rest ~= "" and rest or nil)
	else
		SayPhrase(cmd)
	end
end

---
--- Eventos
---

local events = CreateFrame("Frame")
events:RegisterEvent("ADDON_LOADED")
events:RegisterEvent("PLAYER_LOGIN")
events:RegisterEvent("PLAYER_ENTERING_WORLD")
events:RegisterEvent("CHAT_MSG_SAY")
events:RegisterEvent("PLAYER_DEAD")
events:SetScript("OnEvent", function(self, event, arg1, arg2)
	if event == "CHAT_MSG_SAY" then
		OnSay(arg1, arg2)
	elseif event == "PLAYER_DEAD" then
		if Kekw_settings.deathLaugh then ns.PlayDeathLaugh() end
	elseif event == "ADDON_LOADED" then
		if arg1 ~= addonName then return end
		self:UnregisterEvent("ADDON_LOADED")
		if type(Kekw_ignoreMode) ~= "number" then Kekw_ignoreMode = 0 end
		if type(Kekw_globalIgnoreMode) ~= "number" then Kekw_globalIgnoreMode = false end
		if type(Kekw_favorites) ~= "table" then Kekw_favorites = {} end
		if type(Kekw_recent) ~= "table" then Kekw_recent = {} end
		if type(Kekw_settings) ~= "table" then Kekw_settings = {} end
		for name, value in pairs(DEFAULT_SETTINGS) do
			if Kekw_settings[name] == nil then Kekw_settings[name] = value end
		end
		ChatFrameUtil.AddMessageEventFilter("CHAT_MSG_SAY", SayFilter)
	elseif event == "PLAYER_LOGIN" then
		RegisterSoundCommands()
		BuildPhrases()
		Print("KekwSoundBoard cargado. Escribe /kekw para ver la ayuda.", 0, 1, 0)
		ShowStatus()
	elseif event == "PLAYER_ENTERING_WORLD" then
		-- Si la facción no estaba lista al iniciar sesión, se indexan ahora sus frases.
		if BuildPhrases() then
			self:UnregisterEvent("PLAYER_ENTERING_WORLD")
		end
	end
end)

-- Para el compartimento de addons (botón junto al minimapa) y los atajos de teclado.
function KekwSoundBoard_OnAddonCompartmentClick(_, button)
	if button == "RightButton" then
		ns.ShowOptions()
	else
		ns.ToggleSoundBrowser()
	end
end

BINDING_HEADER_KEKWSB = "KekwSoundBoard"
BINDING_NAME_KEKWSB_TOGGLE = "Abrir o cerrar la ventana"
BINDING_NAME_KEKWSB_STOP = "Parar sonidos (solo tú)"
BINDING_NAME_KEKWSB_STOPALL = "Parar mis sonidos para todos"
BINDING_NAME_KEKWSB_RANDOM = "Decir un sonido aleatorio"
