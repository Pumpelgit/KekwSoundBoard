-- KekwSoundBoard: aviso de versión nueva.
-- Los addons no pueden conectarse a internet, así que (como DBM o WeakAuras)
-- cada cliente anuncia su versión por mensajes de addon a la hermandad y al
-- grupo. Si alguien tiene una versión más nueva, sale una ventana (una vez por
-- sesión) con el enlace del instalador.
local addonName, ns = ...

local PREFIX = "KEKWSB"
local INSTALLER_URL = "https://github.com/Pumpelgit/KekwSoundBoard/releases/latest/download/KekwInstaller.bat"
local REPLY_COOLDOWN = 60   -- segundos entre respuestas al mismo jugador
local GROUP_COOLDOWN = 30   -- segundos entre anuncios al grupo

local myVersionText = (C_AddOns and C_AddOns.GetAddOnMetadata or GetAddOnMetadata)(addonName, "Version") or "?"
local newestText             -- versión más nueva vista en otro jugador
local newestFrom
local popupShown = false
local pendingPopup = false
local lastReply = {}
local lastGroupSend = 0
local lastGroupKind

-- "v2.3.0" -> { 2, 3, 0 }
local function Parse(text)
	if type(text) ~= "string" then return nil end
	local parts = {}
	for number in string.gmatch(text, "%d+") do
		parts[#parts + 1] = tonumber(number)
	end
	if #parts == 0 then return nil end
	return parts
end

-- 1 si a > b, -1 si a < b, 0 si son iguales.
local function Compare(a, b)
	for i = 1, math.max(#a, #b) do
		local x, y = a[i] or 0, b[i] or 0
		if x ~= y then return x > y and 1 or -1 end
	end
	return 0
end

local myVersion = Parse(myVersionText)

local function Send(channel, target)
	if not myVersion then return end
	if C_ChatInfo.InChatMessagingLockdown and C_ChatInfo.InChatMessagingLockdown() then return end
	pcall(C_ChatInfo.SendAddonMessage, PREFIX, "V:" .. myVersionText, channel, target)
end

local function GroupChannel()
	if IsInGroup(LE_PARTY_CATEGORY_INSTANCE) then return "INSTANCE_CHAT" end
	if IsInRaid() then return "RAID" end
	if IsInGroup() then return "PARTY" end
end

local function AnnounceGroup(force)
	local channel = GroupChannel()
	if not channel then
		lastGroupKind = nil
		return
	end
	-- Solo al entrar en un grupo nuevo (o al iniciar sesión), no en cada cambio.
	if not force and channel == lastGroupKind then return end
	if GetTime() - lastGroupSend < GROUP_COOLDOWN and channel == lastGroupKind then return end
	lastGroupKind = channel
	lastGroupSend = GetTime()
	Send(channel)
end

local function AnnounceGuild()
	if IsInGuild() then Send("GUILD") end
end

---
--- Ventana
---

local POPUP_TEXT = "|cff33ff99KekwSoundBoard|r\n\n"
		.. "Hay una versión nueva: %s (tienes %s).\nCierra el juego y abre el instalador para actualizar:\n\n"
		.. "A new version is available: %s (you have %s).\nClose the game and run the installer to update:"

StaticPopupDialogs["KEKWSB_UPDATE"] = {
	text = POPUP_TEXT,
	button1 = OKAY or "OK",
	hasEditBox = true,
	editBoxWidth = 350,
	OnShow = function(self)
		local editBox = self.GetEditBox and self:GetEditBox() or self.editBox
		if editBox then
			editBox:SetText(INSTALLER_URL)
			editBox:SetFocus()
			editBox:HighlightText()
		end
	end,
	EditBoxOnTextChanged = function(editBox)
		-- El enlace no se puede borrar por error: siempre vuelve.
		if editBox:GetText() ~= INSTALLER_URL then
			editBox:SetText(INSTALLER_URL)
			editBox:HighlightText()
		end
	end,
	EditBoxOnEnterPressed = function()
		StaticPopup_Hide("KEKWSB_UPDATE")
	end,
	EditBoxOnEscapePressed = function()
		StaticPopup_Hide("KEKWSB_UPDATE")
	end,
	timeout = 0,
	whileDead = true,
	hideOnEscape = true,
	preferredIndex = 3,
}

local function ShowPopup()
	if popupShown or not newestText then return end
	if InCombatLockdown() then
		pendingPopup = true
		return
	end
	pendingPopup = false
	popupShown = true
	StaticPopupDialogs["KEKWSB_UPDATE"].text = string.format(POPUP_TEXT, newestText, myVersionText, newestText, myVersionText)
	StaticPopup_Show("KEKWSB_UPDATE")
	ns.Print("|cff33ff99KekwSoundBoard|r: hay una versión nueva (" .. newestText .. "). Instalador / installer: " .. INSTALLER_URL, 1, 0.82, 0.25)
end

---
--- Mensajes recibidos
---

local function OnAddonMessage(prefix, text, channel, sender)
	if issecretvalue and (issecretvalue(prefix) or issecretvalue(text) or issecretvalue(sender)) then return end
	if prefix ~= PREFIX or type(text) ~= "string" then return end
	if Ambiguate(sender, "none") == UnitName("player") then return end

	local theirText = string.match(text, "^V:(.+)$")
	local theirs = Parse(theirText)
	if not theirs or not myVersion then return end

	local cmp = Compare(theirs, myVersion)
	if cmp > 0 then
		if not newestText or Compare(theirs, Parse(newestText)) > 0 then
			newestText, newestFrom = theirText, Ambiguate(sender, "short")
		end
		ShowPopup()
	elseif cmp < 0 and channel ~= "WHISPER" then
		-- Tiene una versión vieja: se le contesta en privado para que se entere.
		local now = GetTime()
		if not lastReply[sender] or now - lastReply[sender] > REPLY_COOLDOWN then
			lastReply[sender] = now
			Send("WHISPER", sender)
		end
	end
end

function ns.ShowVersion()
	ns.Print("KekwSoundBoard " .. myVersionText, 1, 0.82, 0.25)
	if newestText then
		ns.Print("Versión más nueva vista: " .. newestText .. " (" .. tostring(newestFrom) .. "). Instalador: " .. INSTALLER_URL, 1, 0.82, 0.25)
		popupShown = false
		ShowPopup()
	else
		ns.Print("No has visto a nadie con una versión más nueva.", 1, 0.82, 0.25)
	end
end

---
--- Eventos
---

local frame = CreateFrame("Frame")
frame:RegisterEvent("PLAYER_LOGIN")
frame:RegisterEvent("GROUP_ROSTER_UPDATE")
frame:RegisterEvent("CHAT_MSG_ADDON")
frame:RegisterEvent("PLAYER_REGEN_ENABLED")
frame:SetScript("OnEvent", function(_, event, ...)
	if event == "CHAT_MSG_ADDON" then
		OnAddonMessage(...)
	elseif event == "PLAYER_LOGIN" then
		C_ChatInfo.RegisterAddonMessagePrefix(PREFIX)
		-- Se espera un poco: al entrar, la hermandad y el grupo aún no están listos.
		C_Timer.After(15, function()
			AnnounceGuild()
			AnnounceGroup(true)
		end)
	elseif event == "GROUP_ROSTER_UPDATE" then
		C_Timer.After(3, function() AnnounceGroup(false) end)
	elseif event == "PLAYER_REGEN_ENABLED" then
		if pendingPopup then ShowPopup() end
	end
end)
