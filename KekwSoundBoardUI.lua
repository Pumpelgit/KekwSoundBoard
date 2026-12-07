-- KekwSoundBoard: ventana de sonidos, opciones y botón del minimapa.
local _, ns = ...

local WIDTH, HEIGHT = 600, 580
local ROW_HEIGHT = 28
local LIST_WIDTH = 520

local TAB_ALL, TAB_FAVORITES, TAB_RECENT, TAB_OPTIONS = 1, 2, 3, 4
local TAB_LABELS = { "Todos", "Favoritos", "Recientes", "Opciones" }

local browser          -- la ventana
local currentTab = TAB_ALL
local visibleKeys = {}
local RefreshList, RefreshOptions, RefreshNowPlaying
local UpdateMinimapVisibility

local function SortKeys(a, b)
	return string.lower(a) < string.lower(b)
end

local function Lower(text)
	return string.lower(tostring(text or ""))
end

---
--- Piezas pequeñas
---

local function SetFlatBackground(frame, r, g, b, a)
	local texture = frame:CreateTexture(nil, "BACKGROUND")
	texture:SetAllPoints()
	texture:SetColorTexture(r, g, b, a)
	return texture
end

local function AddTooltip(frame, title, ...)
	local lines = { ... }
	frame:SetScript("OnEnter", function(self)
		GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
		GameTooltip:SetText(type(title) == "function" and title(self) or title)
		for _, line in ipairs(lines) do
			GameTooltip:AddLine(line, 1, 1, 1, true)
		end
		GameTooltip:Show()
	end)
	frame:SetScript("OnLeave", function() GameTooltip:Hide() end)
end

local function CreateButton(parent, width, text, onClick)
	local button = CreateFrame("Button", nil, parent, "UIPanelButtonTemplate")
	button:SetSize(width, 24)
	button:SetText(text)
	button:SetScript("OnClick", onClick)
	return button
end

---
--- Posición de la ventana
---

local function SavePosition(frame)
	local point, _, relativePoint, x, y = frame:GetPoint(1)
	Kekw_settings.window = { point = point, relativePoint = relativePoint, x = x, y = y }
end

local function RestorePosition(frame)
	local saved = Kekw_settings.window
	frame:ClearAllPoints()
	if type(saved) == "table" and saved.point then
		frame:SetPoint(saved.point, UIParent, saved.relativePoint or saved.point, saved.x or 0, saved.y or 0)
	else
		frame:SetPoint("CENTER")
	end
end

---
--- Filas de la lista
---

local function DescribeEntry(key)
	local entry = ns.data[key]
	local text = entry.text and entry.text ~= "" and entry.text or "|cff888888(solo suena para ti)|r"
	return entry, text
end

local function CreateRow(content, rows, i)
	local row = CreateFrame("Button", nil, content)
	row:SetSize(LIST_WIDTH, ROW_HEIGHT - 2)
	row:RegisterForClicks("LeftButtonUp", "RightButtonUp")
	row.background = SetFlatBackground(row, 0.08, 0.085, 0.11, 0.96)
	if i % 2 == 0 then row.background:SetColorTexture(0.105, 0.11, 0.14, 0.96) end
	local highlight = row:CreateTexture(nil, "HIGHLIGHT")
	highlight:SetAllPoints()
	highlight:SetColorTexture(0.85, 0.68, 0.25, 0.14)

	-- Estrella de favorito
	local favorite = CreateFrame("Button", nil, row)
	favorite:SetSize(24, 24)
	favorite:SetPoint("LEFT", 4, 0)
	favorite.icon = favorite:CreateTexture(nil, "ARTWORK")
	favorite.icon:SetTexture("Interface\\COMMON\\FavoritesIcon")
	favorite.icon:SetSize(18, 18)
	favorite.icon:SetPoint("CENTER")
	favorite:SetScript("OnClick", function()
		local key = row.soundKey
		if not key then return end
		Kekw_favorites[key] = (not Kekw_favorites[key]) or nil
		RefreshList()
	end)
	AddTooltip(favorite, function() return Kekw_favorites[row.soundKey] and "Quitar de favoritos" or "Añadir a favoritos" end)
	row.favorite = favorite

	-- Botón de escuchar solo tú
	local preview = CreateFrame("Button", nil, row)
	preview:SetSize(24, 24)
	preview:SetPoint("RIGHT", -4, 0)
	preview.icon = preview:CreateTexture(nil, "ARTWORK")
	preview.icon:SetTexture("Interface\\Buttons\\UI-SpellbookIcon-NextPage-Up")
	preview.icon:SetSize(24, 24)
	preview.icon:SetPoint("CENTER")
	local previewHighlight = preview:CreateTexture(nil, "HIGHLIGHT")
	previewHighlight:SetTexture("Interface\\Buttons\\ButtonHilight-Square")
	previewHighlight:SetBlendMode("ADD")
	previewHighlight:SetAllPoints()
	preview:SetScript("OnClick", function()
		if row.soundKey then ns.PlayLocal(row.soundKey) end
	end)
	AddTooltip(preview, "Escuchar solo tú", "Nadie más lo oye.")

	-- Etiqueta NSFW
	local tag = row:CreateFontString(nil, "OVERLAY", "GameFontRedSmall")
	tag:SetPoint("RIGHT", preview, "LEFT", -6, 0)
	tag:SetText("NSFW")
	row.tag = tag

	local name = row:CreateFontString(nil, "OVERLAY", "GameFontNormal")
	name:SetPoint("LEFT", favorite, "RIGHT", 6, 0)
	name:SetWidth(120)
	name:SetJustifyH("LEFT")
	name:SetWordWrap(false)
	row.name = name

	local text = row:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
	text:SetPoint("LEFT", name, "RIGHT", 6, 0)
	text:SetPoint("RIGHT", tag, "LEFT", -6, 0)
	text:SetJustifyH("LEFT")
	text:SetWordWrap(false)
	row.text = text

	row:SetScript("OnClick", function(self, button)
		if not self.soundKey then return end
		if button == "RightButton" or IsShiftKeyDown() then
			ns.PlayLocal(self.soundKey)
		else
			ns.SayPhrase(self.soundKey)
		end
	end)
	row:SetScript("OnEnter", function(self)
		if not self.soundKey then return end
		local entry, phrase = DescribeEntry(self.soundKey)
		GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
		GameTooltip:SetText("/" .. self.soundKey)
		GameTooltip:AddLine(phrase, 1, 1, 1, true)
		if entry.msg then
			GameTooltip:AddLine("Los demás ven: " .. UnitName("player") .. entry.msg, 0.75, 0.75, 0.75, true)
		end
		if entry.nsfw then
			GameTooltip:AddLine("NSFW: solo suena a quien lo tenga activado.", 1, 0.3, 0.3, true)
		end
		GameTooltip:AddLine(" ")
		GameTooltip:AddLine("Clic: decirlo en /decir (lo oyen los demás)", 0.4, 1, 0.4)
		GameTooltip:AddLine("Clic derecho o Mayús+clic: escucharlo solo tú", 0.4, 1, 0.4)
		GameTooltip:Show()
	end)
	row:SetScript("OnLeave", function() GameTooltip:Hide() end)

	rows[i] = row
	return row
end

---
--- Ventana
---

local function SelectTab(tab)
	currentTab = tab
	for i, button in ipairs(browser.tabs) do
		if i == tab then
			button:LockHighlight()
			button:GetFontString():SetTextColor(1, 0.82, 0.25)
		else
			button:UnlockHighlight()
			button:GetFontString():SetTextColor(1, 1, 1)
		end
	end
	local options = tab == TAB_OPTIONS
	browser.scroll:SetShown(not options)
	browser.search:SetShown(not options)
	browser.optionsPanel:SetShown(options)
	if options then
		RefreshOptions()
	else
		RefreshList()
	end
end

-- Crea las casillas de ns.options y el botón del canal dentro de parent
-- (la pestaña Opciones y la página de Opciones > AddOns). Devuelve la función que los refresca.
local function AddOptionControls(parent, top)
	local checks = {}
	for i, option in ipairs(ns.options) do
		local check = CreateFrame("CheckButton", nil, parent, "UICheckButtonTemplate")
		check:SetSize(26, 26)
		check:SetPoint("TOPLEFT", 0, top - ((i - 1) * 30))
		local label = check:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
		label:SetPoint("LEFT", check, "RIGHT", 4, 0)
		label:SetText(option.label)
		check:SetScript("OnClick", function(self)
			option.set(self:GetChecked() and true or false)
		end)
		if option.test then
			local test = CreateButton(parent, 70, "Probar", option.test)
			test:SetPoint("LEFT", label, "RIGHT", 10, 0)
		end
		check.option = option
		checks[i] = check
	end

	local channelLabel = parent:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
	channelLabel:SetPoint("TOPLEFT", 4, top - (#ns.options * 30 + 14))
	channelLabel:SetText("Canal de audio:")
	local channel = CreateButton(parent, 120, "", function() ns.NextChannel() end)
	channel:SetPoint("LEFT", channelLabel, "RIGHT", 10, 0)
	AddTooltip(channel, "Canal de audio",
		"Clic para cambiarlo. El volumen de los sonidos sigue a ese canal en Opciones > Sonido,",
		"así puedes bajarlos sin bajar el resto del juego.")

	return function()
		for _, check in ipairs(checks) do
			check:SetChecked(check.option.get() and true or false)
		end
		channel:SetText(ns.GetChannelLabel())
	end
end

local function CreateOptionsPanel(frame)
	local panel = CreateFrame("Frame", nil, frame)
	panel:SetPoint("TOPLEFT", 20, -110)
	panel:SetPoint("BOTTOMRIGHT", -20, 84)
	panel:Hide()

	RefreshOptions = AddOptionControls(panel, 0)

	local keys = panel:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
	keys:SetPoint("BOTTOMLEFT", 4, 0)
	keys:SetPoint("RIGHT", 0, 0)
	keys:SetJustifyH("LEFT")
	keys:SetText("Atajos de teclado: Opciones > Atajos > AddOns > KekwSoundBoard.  Comandos: /kekw help")

	return panel
end

-- Página propia en el menú del juego: Opciones > AddOns > KekwSoundBoard.
local function RegisterBlizzardOptions()
	local panel = CreateFrame("Frame")
	panel.name = "KekwSoundBoard"
	local title = panel:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
	title:SetPoint("TOPLEFT", 16, -16)
	title:SetText("KekwSoundBoard")

	local content = CreateFrame("Frame", nil, panel)
	content:SetPoint("TOPLEFT", 16, -50)
	content:SetPoint("BOTTOMRIGHT", -16, 16)
	local refresh = AddOptionControls(content, 0)

	local open = CreateButton(content, 180, "Abrir la lista de sonidos", function() ns.ToggleSoundBrowser() end)
	open:SetPoint("TOPLEFT", 4, -(#ns.options * 30 + 50))

	panel:SetScript("OnShow", refresh)
	ns.OnChange(function() if panel:IsVisible() then refresh() end end)

	if Settings and Settings.RegisterCanvasLayoutCategory then
		local category = Settings.RegisterCanvasLayoutCategory(panel, panel.name)
		Settings.RegisterAddOnCategory(category)
	elseif InterfaceOptions_AddCategory then
		InterfaceOptions_AddCategory(panel)
	end
end

local function CreateSoundBrowser()
	if browser then return end

	local frame = CreateFrame("Frame", "KekwSoundBoardFrame", UIParent, "BackdropTemplate")
	browser = frame
	frame:SetSize(WIDTH, HEIGHT)
	RestorePosition(frame)
	frame:SetFrameStrata("DIALOG")
	frame:SetToplevel(true)
	frame:SetMovable(true)
	frame:SetClampedToScreen(true)
	frame:EnableMouse(true)
	frame:RegisterForDrag("LeftButton")
	frame:SetScript("OnDragStart", frame.StartMoving)
	frame:SetScript("OnDragStop", function(self)
		self:StopMovingOrSizing()
		SavePosition(self)
	end)
	frame:SetBackdrop({ bgFile = "Interface/Tooltips/UI-Tooltip-Background", edgeFile = "Interface/Tooltips/UI-Tooltip-Border", tile = true, tileSize = 16, edgeSize = 16, insets = { left = 4, right = 4, top = 4, bottom = 4 } })
	frame:SetBackdropColor(0.04, 0.04, 0.06, 0.96)
	frame:SetBackdropBorderColor(0.75, 0.55, 0.15, 1)
	frame:Hide()
	table.insert(UISpecialFrames, "KekwSoundBoardFrame") -- Escape la cierra

	local title = frame:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
	title:SetPoint("TOPLEFT", 16, -13)
	title:SetText("KekwSoundBoard")
	title:SetTextColor(1, 0.82, 0.25)

	local hint = frame:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
	hint:SetPoint("LEFT", title, "RIGHT", 12, -1)
	hint:SetText("Clic: decirlo   ·   Clic derecho: solo tú")

	local close = CreateFrame("Button", nil, frame, "UIPanelCloseButton")
	close:SetPoint("TOPRIGHT", -4, -4)

	-- Pestañas
	frame.tabs = {}
	for i, label in ipairs(TAB_LABELS) do
		local tab = CreateButton(frame, 100, label, function() SelectTab(i) end)
		tab:SetPoint("TOPLEFT", 16 + (i - 1) * 104, -40)
		frame.tabs[i] = tab
	end

	-- Buscador
	local search = CreateFrame("EditBox", "KekwSoundBoardSearch", frame, "SearchBoxTemplate")
	search:SetSize(300, 22)
	search:SetPoint("TOPLEFT", 24, -74)
	search:SetAutoFocus(false)
	search:HookScript("OnTextChanged", function() RefreshList() end)
	search:SetScript("OnEnterPressed", function(self)
		self:ClearFocus()
		if visibleKeys[1] then ns.SayPhrase(visibleKeys[1]) end
	end)
	AddTooltip(search, "Buscar", "Busca por nombre o por frase.", "Intro: decir el primer resultado.")
	frame.search = search

	local count = frame:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
	count:SetPoint("LEFT", search, "RIGHT", 12, 0)

	-- Lista
	local scroll = CreateFrame("ScrollFrame", "KekwSoundBoardScrollFrame", frame, "UIPanelScrollFrameTemplate")
	scroll:SetPoint("TOPLEFT", 16, -104)
	scroll:SetPoint("BOTTOMRIGHT", -36, 84)
	local content = CreateFrame("Frame", nil, scroll)
	content:SetSize(LIST_WIDTH, 10)
	scroll:SetScrollChild(content)
	frame.scroll = scroll

	local empty = content:CreateFontString(nil, "OVERLAY", "GameFontDisable")
	empty:SetPoint("TOP", 0, -40)
	empty:SetWidth(LIST_WIDTH - 40)

	frame.optionsPanel = CreateOptionsPanel(frame)

	-- Barra inferior: lo que suena y los botones de parar
	local bar = CreateFrame("Frame", nil, frame)
	bar:SetPoint("BOTTOMLEFT", 12, 12)
	bar:SetPoint("BOTTOMRIGHT", -12, 12)
	bar:SetHeight(64)
	SetFlatBackground(bar, 0.07, 0.07, 0.09, 0.9)

	local nowPlaying = bar:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
	nowPlaying:SetPoint("TOPLEFT", 10, -9)
	nowPlaying:SetPoint("RIGHT", -10, 0)
	nowPlaying:SetJustifyH("LEFT")
	nowPlaying:SetWordWrap(false)

	local stop = CreateButton(bar, 110, "Parar", function() ns.StopAll() end)
	stop:SetPoint("BOTTOMLEFT", 8, 8)
	AddTooltip(stop, "Parar", "Para todos los sonidos en tu juego.", "A los demás no les afecta.")

	local stopAll = CreateButton(bar, 160, "Parar para todos", function() ns.StopMineForEveryone() end)
	stopAll:SetPoint("LEFT", stop, "RIGHT", 6, 0)
	AddTooltip(stopAll, "Parar para todos",
		"Para TUS sonidos en tu juego y en el de quien te oyó en /decir y tenga esta versión del addon.",
		"No puedes parar los sonidos de otros jugadores.")

	local random = CreateButton(bar, 110, "Aleatorio", function() ns.SayRandom(visibleKeys) end)
	random:SetPoint("BOTTOMRIGHT", -8, 8)
	AddTooltip(random, "Aleatorio", "Dice en /decir un sonido al azar de la lista que estás viendo.")

	RefreshNowPlaying = function()
		local list = ns.GetActive()
		if #list == 0 then
			nowPlaying:SetText("|cff888888No suena nada.|r")
		else
			local parts = {}
			for _, sound in ipairs(list) do
				local who = sound.sender and Ambiguate(sound.sender, "short") or "tú"
				parts[#parts + 1] = "|cffffd040" .. sound.key .. "|r (" .. who .. ")"
			end
			nowPlaying:SetText("Sonando: " .. table.concat(parts, ", "))
		end
		stop:SetEnabled(#list > 0)
		stopAll:SetEnabled(ns.HasOwnActive())
	end

	local rows = {}
	RefreshList = function()
		if currentTab == TAB_OPTIONS then return end
		local query = Lower(search:GetText())
		local source = {}
		if currentTab == TAB_RECENT then
			for _, key in ipairs(Kekw_recent) do
				if ns.data[key] then source[#source + 1] = key end
			end
		else
			for key in pairs(ns.data) do
				if currentTab ~= TAB_FAVORITES or Kekw_favorites[key] then
					source[#source + 1] = key
				end
			end
			table.sort(source, SortKeys)
		end

		visibleKeys = {}
		for _, key in ipairs(source) do
			local entry = ns.data[key]
			if query == "" or string.find(Lower(key) .. " " .. Lower(entry.text) .. " " .. Lower(entry.msg), query, 1, true) then
				visibleKeys[#visibleKeys + 1] = key
			end
		end

		content:SetHeight(math.max(10, #visibleKeys * ROW_HEIGHT))
		for i, key in ipairs(visibleKeys) do
			local row = rows[i] or CreateRow(content, rows, i)
			local entry, phrase = DescribeEntry(key)
			row:ClearAllPoints()
			row:SetPoint("TOPLEFT", content, "TOPLEFT", 0, -((i - 1) * ROW_HEIGHT))
			row.soundKey = key
			row.name:SetText(key)
			row.text:SetText(phrase)
			row.tag:SetShown(entry.nsfw == true)
			if Kekw_favorites[key] then
				row.favorite.icon:SetDesaturated(false)
				row.favorite.icon:SetVertexColor(1, 0.82, 0.2)
			else
				row.favorite.icon:SetDesaturated(true)
				row.favorite.icon:SetVertexColor(0.45, 0.47, 0.52)
			end
			row:Show()
		end
		for i = #visibleKeys + 1, #rows do
			rows[i].soundKey = nil
			rows[i]:Hide()
		end

		if #visibleKeys == 0 then
			if query ~= "" then
				empty:SetText("Nada coincide con \"" .. search:GetText() .. "\".")
			elseif currentTab == TAB_FAVORITES then
				empty:SetText("Aún no tienes favoritos. Pulsa la estrella de un sonido para añadirlo.")
			elseif currentTab == TAB_RECENT then
				empty:SetText("Aquí aparecerán los últimos sonidos que uses.")
			end
			empty:Show()
		else
			empty:Hide()
		end
		count:SetText(#visibleKeys .. " sonidos")
	end

	frame:SetScript("OnShow", function()
		SelectTab(currentTab)
		RefreshNowPlaying()
	end)

	ns.OnChange(function()
		if not frame:IsShown() then return end
		RefreshNowPlaying()
		if currentTab == TAB_OPTIONS then RefreshOptions() else RefreshList() end
	end)
end

function ns.ToggleSoundBrowser()
	CreateSoundBrowser()
	if browser:IsShown() then
		browser:Hide()
	else
		browser:Show()
	end
end

function ns.ShowOptions()
	CreateSoundBrowser()
	currentTab = TAB_OPTIONS
	if browser:IsShown() then
		SelectTab(TAB_OPTIONS)
	else
		browser:Show()
	end
end

---
--- Botón del minimapa
---

local minimapButton

local function UpdateMinimapButtonPosition()
	if not minimapButton then return end
	local angle = math.rad(Kekw_minimapAngle or 220)
	local radius = 80
	minimapButton:ClearAllPoints()
	minimapButton:SetPoint("CENTER", Minimap, "CENTER", math.cos(angle) * radius, math.sin(angle) * radius)
end

local function FollowCursor()
	local x, y = GetCursorPosition()
	local scale = Minimap:GetEffectiveScale()
	local cx, cy = Minimap:GetCenter()
	Kekw_minimapAngle = math.deg(math.atan2(y / scale - cy, x / scale - cx))
	UpdateMinimapButtonPosition()
end

local function CreateMinimapButton()
	if minimapButton then return end
	local button = CreateFrame("Button", "KekwSoundBoardMinimapButton", Minimap)
	minimapButton = button
	button:SetSize(32, 32)
	button:SetFrameStrata("MEDIUM")
	button:SetFrameLevel(Minimap:GetFrameLevel() + 8)
	button:EnableMouse(true)
	button:RegisterForDrag("LeftButton")
	button:RegisterForClicks("LeftButtonUp", "RightButtonUp", "MiddleButtonUp")
	button:SetScript("OnDragStart", function(self) self:SetScript("OnUpdate", FollowCursor) end)
	button:SetScript("OnDragStop", function(self) self:SetScript("OnUpdate", nil) end)
	button:SetScript("OnClick", function(_, click)
		if click == "RightButton" then
			ns.ShowOptions()
		elseif click == "MiddleButton" then
			ns.StopAll()
		else
			ns.ToggleSoundBrowser()
		end
	end)
	button:SetScript("OnEnter", function(self)
		GameTooltip:SetOwner(self, "ANCHOR_LEFT")
		GameTooltip:SetText("KekwSoundBoard")
		GameTooltip:AddLine("Clic: abrir la lista", 1, 1, 1)
		GameTooltip:AddLine("Clic derecho: opciones", 1, 1, 1)
		GameTooltip:AddLine("Clic central: parar sonidos", 1, 1, 1)
		GameTooltip:AddLine("Arrastrar: mover el botón", 1, 1, 1)
		GameTooltip:Show()
	end)
	button:SetScript("OnLeave", function() GameTooltip:Hide() end)
	local icon = button:CreateTexture(nil, "ARTWORK")
	icon:SetTexture("Interface\\AddOns\\KekwSoundBoard\\KekwSoundBoardMinimap.tga")
	icon:SetSize(28, 28)
	icon:SetPoint("CENTER")
	local border = button:CreateTexture(nil, "OVERLAY")
	border:SetTexture("Interface\\Minimap\\MiniMap-TrackingBorder")
	border:SetSize(54, 54)
	border:SetPoint("TOPLEFT")
	UpdateMinimapButtonPosition()
end

UpdateMinimapVisibility = function()
	if not minimapButton then return end
	minimapButton:SetShown(not Kekw_settings.hideMinimap)
end

local launcher = CreateFrame("Frame")
launcher:RegisterEvent("PLAYER_LOGIN")
launcher:SetScript("OnEvent", function(self)
	self:UnregisterEvent("PLAYER_LOGIN")
	Kekw_minimapAngle = Kekw_minimapAngle or 220
	CreateMinimapButton()
	UpdateMinimapVisibility()
	ns.OnChange(UpdateMinimapVisibility)
	RegisterBlizzardOptions()
end)
