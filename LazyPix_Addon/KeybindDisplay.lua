-- LazyPix: keyboard labels for recommendations already published by a provider.
-- Never evaluate a rotation or infer bindings from a texture.
local Keybind = {}
_G.LazyPixKeybindDisplay = Keybind

local dirty, bySpell, byName = true, {}, {}
local bars = {
    {name="ActionButton", binding="ACTIONBUTTON"},
    {name="MultiBarBottomLeftButton", binding="MULTIACTIONBAR4BUTTON"},
    {name="MultiBarBottomRightButton", binding="MULTIACTIONBAR2BUTTON"},
    {name="MultiBarRightButton", binding="MULTIACTIONBAR1BUTTON"},
    {name="MultiBarLeftButton", binding="MULTIACTIONBAR3BUTTON"},
    {name="MultiBar5Button", binding="MULTIACTIONBAR5BUTTON"},
    {name="MultiBar6Button", binding="MULTIACTIONBAR6BUTTON"},
    {name="MultiBar7Button", binding="MULTIACTIONBAR7BUTTON"},
}
local function public(v)
    return not (type(issecretvalue) == "function" and issecretvalue(v))
end
local function safeCall(fn,...)
    if type(fn) ~= "function" then return nil end
    local ok, a, b = pcall(fn,...)
    if ok and public(a) and public(b) then return a,b end
end
local function field(obj,key)
    if not public(obj) or (type(obj)~="table" and type(obj)~="userdata") then return nil end
    local ok,value=pcall(function() return obj[key] end)
    if ok and public(value) then return value end
end
local function keyLabel(raw)
    if type(raw) ~= "string" or not public(raw) or #raw > 90 or raw=="" then return nil end
    local text=raw:gsub("SHIFT%-","Shift+"):gsub("CTRL%-","Ctrl+"):gsub("ALT%-","Alt+")
    text=text:gsub("META%-","Meta+")
    return text
end
local function actionInfo(slot)
    -- Modern WoW API first; preserve compatibility with clients exposing
    -- only the legacy global GetActionInfo.
    local modern = _G.C_ActionBar and _G.C_ActionBar.GetActionInfo
    if type(modern) == "function" then
        local kind, id = safeCall(modern, slot)
        if kind ~= nil then return kind, id end
    end
    return safeCall(_G.GetActionInfo, slot)
end
local function spellName(id)
    if not public(id) or type(id) ~= "number" or id <= 0 then return nil end
    local modern = _G.C_Spell and _G.C_Spell.GetSpellName
    local name = safeCall(modern, id)
    if not name then name = safeCall(_G.GetSpellInfo, id) end
    if public(name) and type(name) == "string" and name ~= "" then return name end
end
local function macroSpell(macroID)
    if not public(macroID) or type(macroID) ~= "number" or macroID <= 0 then return nil end
    local modern = _G.C_Macro and _G.C_Macro.GetMacroSpell
    local id = safeCall(modern, macroID)
    if id == nil then id = safeCall(_G.GetMacroSpell, macroID) end
    if public(id) and type(id) == "number" and id > 0 then return id end
end
local function buttonActionSlot(button)
    -- Effective action slot follows paging, stances, and temporary bars.
    -- Do NOT assume the page from the fixed button number.
    local v=field(button,"action")
    if type(v) ~= "number" then
        local getter=field(button,"GetAttribute")
        if type(getter)=="function" then v=safeCall(getter,button,"action") end
    end
    if not public(v) or type(v)~="number" or v < 1 or v > 240 then return nil end
    return v
end
local function bindingFor(button, bindingCommand)
    local getter=_G.GetBindingKey
    local key=safeCall(getter,bindingCommand)
    -- Some action-bar addons publish the displayed hotkey on the button.
    -- Use it only if no binding command resolves; never infer a spell name.
    if not key then
        local hotkey=field(button,"HotKey") or field(button,"hotkey")
        local getText=field(hotkey,"GetText")
        if type(getText)=="function" then
            local displayed=safeCall(getText,hotkey)
            if type(displayed)=="string" and displayed~="" and displayed~="RANGE_INDICATOR" then
                key=displayed
            end
        end
    end
    if not key then
        local name=field(button,"GetName")
        if type(name)=="function" then
            local buttonName=safeCall(name,button)
            if type(buttonName)=="string" then
                key=safeCall(getter,"CLICK "..buttonName..":LeftButton")
            end
        end
    end
    return keyLabel(key)
end
-- The visual provider may publish SpellID even when its own showKeys
-- option is off. Resolve existing action-slot bindings without reading
-- another rotation engine. This covers 180 game slots and common actionbar
-- binding commands, including slots without a standard Blizzard button.
local slotBindings={
    {1,12,"ACTIONBUTTON"},
    {61,72,"MULTIACTIONBAR1BUTTON"},
    {49,60,"MULTIACTIONBAR2BUTTON"},
    {25,36,"MULTIACTIONBAR3BUTTON"},
    {37,48,"MULTIACTIONBAR4BUTTON"},
    {145,156,"MULTIACTIONBAR5BUTTON"},
    {157,168,"MULTIACTIONBAR6BUTTON"},
    {169,180,"MULTIACTIONBAR7BUTTON"},
}
-- A paged button can advertise a different effective action slot.
-- Never attach that button's key to its original static slot.
local slotButtons={
    {1,12,"ActionButton"},
    {61,72,"MultiBarBottomLeftButton"},
    {49,60,"MultiBarBottomRightButton"},
    {25,36,"MultiBarRightButton"},
    {37,48,"MultiBarLeftButton"},
    {145,156,"MultiBar5Button"},
    {157,168,"MultiBar6Button"},
    {169,180,"MultiBar7Button"},
}
local function fixedButtonMatches(slot)
    for _,range in ipairs(slotButtons) do
        if slot>=range[1] and slot<=range[2] then
            local btn=field(_G,range[3]..(slot-range[1]+1))
            if btn then return buttonActionSlot(btn)==slot end
            break
        end
    end
    return true
end
local function actionKey(slot)
    if not fixedButtonMatches(slot) then return nil end
    local getter=_G.GetBindingKey
    if type(getter)~="function" then return nil end
    for _,b in ipairs(slotBindings) do
        if slot>=b[1] and slot<=b[2] then
            local key=safeCall(getter,b[3]..(slot-b[1]+1))
            if key then return keyLabel(key) end
        end
    end
    for _,cmd in ipairs({
        "CLICK BT4Button"..slot..":Keybind",
        "CLICK BT4Button"..slot..":LeftButton",
        "CLICK DominosActionButton"..slot..":HOTKEY",
        "CLICK DominosActionButton"..slot..":LeftButton",
    }) do
        local key=safeCall(getter,cmd)
        if key then return keyLabel(key) end
    end
    local btn=field(_G,"BT4Button"..slot) or field(_G,"DominosActionButton"..slot)
    if btn then return bindingFor(btn,"") end
end
function Keybind.Invalidate()
    dirty=true
end
function Keybind.Refresh()
    -- Primary pass: 96 known buttons. Secondary pass: 180 public action
    -- slots, only on UI/keybinding events. No _G traversal per frame.
    local found, names={},{}
    for _, bar in ipairs(bars) do
        for i=1,12 do
            local button=field(_G,bar.name..i)
            if button then
                local action=buttonActionSlot(button)
                local actionType, actionID
                if action then
                    actionType, actionID = actionInfo(action)
                end
                local resolved
                if actionType=="spell" then
                    resolved=actionID
                elseif actionType=="macro" then
                    -- Only macros exposing an unambiguous spell through WoW API.
                    resolved=macroSpell(actionID)
                end
                if public(resolved) and type(resolved)=="number" and resolved>0 then
                    local key=bindingFor(button,bar.binding..i)
                    if key then
                        if not found[resolved] then found[resolved]=key end
                        local name=spellName(resolved)
                        if name and not names[name] then names[name]=key end
                    end
                end
            end
        end
    end
    -- Supplement only missing bindings. The original standard-button
    -- scan retains precedence, preserving previously confirmed behaviour.
    for slot=1,180 do
        local kind,actionID=actionInfo(slot)
        local id=kind=="spell" and actionID or
            (kind=="macro" and macroSpell(actionID) or nil)
        if public(id) and type(id)=="number" and id>0 and not found[id] then
            local key=actionKey(slot)
            if key then
                found[id]=key
                local name=spellName(id)
                if name and not names[name] then names[name]=key end
            end
        end
    end
    bySpell,byName=found,names
    dirty=false
end
function Keybind.Lookup(spellID, allowEquivalent)
    if not public(spellID) or type(spellID)~="number" or spellID <= 0 then return nil end
    if dirty then Keybind.Refresh() end
    local exact=bySpell[spellID]
    if exact or not allowEquivalent then return exact end
    -- Opt-in for providers that publish a different rank/override SpellID.
    -- Never guess from textures or evaluate source rotation logic.
    local name=spellName(spellID)
    return name and byName[name] or nil
end
function Keybind.OnEvent(event)
    if event=="UPDATE_BINDINGS" or event=="ACTIONBAR_SLOT_CHANGED" or
       event=="ACTIONBAR_PAGE_CHANGED" or event=="UPDATE_BONUS_ACTIONBAR" or
       event=="UPDATE_OVERRIDE_ACTIONBAR" or event=="UPDATE_VEHICLE_ACTIONBAR" or
       event=="PLAYER_ENTERING_WORLD" or event=="SPELLS_CHANGED" then
        Keybind.Invalidate()
    end
end
return Keybind
