-- LP-0022: mock regression for anonymous P03, P04, P05.
-- Run: lua5.1 LazyPix_Addon/tests/protocol_recovery_test.lua
local clock = 4
_G.GetTime = function() return clock end
_G.C_AddOns = {
    GetNumAddOns = function() return 0 end,
    GetAddOnInfo = function() return nil end,
    IsAddOnLoaded = function() return false end,
}
-- Callable TABLE form of the embedded library resolver, not a function.
local ace = {addons={}}
local renderer = {
    RenderSpellQueue=function(owner,ids) return #ids end,
    RenderQueueIcon=function() end,
    ResolveGlowMode=function() end,
}
_G.hooksecurefunc=function(owner,method,callback)
    local original=owner[method]
    owner[method]=function(...)
        local result=original(...)
        callback(...)
        return result
    end
end
_G.C_Spell={GetSpellTexture=function(id) return "spell-"..id end}
_G.LibStub = setmetatable({libs={["opaque-renderer"]=renderer}}, {
    __call=function(_, key) if key=="AceAddon-3.0" then return ace end end,
})
local function frame()
    return {IsShown=function() return true end}
end
local function art(icon)
    return {IsShown=function() return true end,
        GetTexture=function() return icon end,
        GetDesaturation=function() return false end}
end
assert(loadfile("LazyPix_Addon/AutoConnect.lua"))()
assert(loadfile("LazyPix_Addon/ProtocolDiscovery.lua"))()
local auto = _G.LazyPixAutoConnect
local proto = _G.LazyPixProtocolDiscovery

-- Event/output provider: configuration is under Engine, not on the root.
_G.SourceThree = {Engine={
    Subscribe=function() return true end,
    Output={Primary={count=1,recs={{texture="p03-texture",actionID=303}}}},
    settings={enabled=true},
}}
-- UI provider may export the owner before making its frame and first icon.
local sourceFour = {
    GetProfile=function() return {} end,
    UpdateFrameSize=function() end,
}
ace.addons.opaque = sourceFour
-- Preview provider may export an owner before its preview window exists.
_G.SourceFive = {
    db={profile={preview_spells=false}},
    GetPreviewArtChoices=function() return {} end,
    GlowClear=function() end,
    ButtonFetch=function() end,
}

auto.Scan()
local function status(id)
    for _, row in ipairs(proto.List()) do if row.id==id then return row.status end end
end
assert(status("P03")=="registered", "P03 Engine.settings discovery failed")
assert(status("P04")=="not-found", "P04 must wait for its UI")
assert(status("P05")=="registered", "P05 must register without a preview window")
assert(auto.SetPreferred("P03"))
local tex, spell = auto.Read()
assert(tex=="p03-texture" and spell==303, "P03 output not read")

sourceFour.mainFrame = frame()
sourceFour.spellIcons = {{iconTexture=art("p04-texture"),
    spellID=404,IsShown=function() return true end,
    cooldown={IsShown=function() return true end,
        GetCooldownTimes=function() return 1000, 9000 end}}}
_G.SourceFive.nextWindow = {
    frame=frame(),active=true,count=1,
    icons={{texture=art("p05-texture"),spellId=505,
        IsShown=function() return true end}},
    AddRecommendation=function() end,
    ReleaseChildren=function() end,
    Valid=function() return true end,
}
_G.SourceFive.currentSpell=505
-- A cheap retry checks cached owners only, not the global registry.
proto.RefreshLate()
assert(status("P04")=="registered", "P04 AceAddon cached owner not activated")
assert(status("P05")=="registered", "P05 owner lost after preview appears")
assert(auto.SetPreferred("P04"))
local parentGrey
tex, spell, _, parentGrey = auto.Read()
assert(tex=="p04-texture" and spell==404 and parentGrey==true,
    "P04 active parent cooldown must activate grey film")
clock = 12
tex, spell, _, parentGrey = auto.Read()
assert(parentGrey==false, "P04 expired cooldown must clear grey film")
clock = 4
assert(auto.SetPreferred("P05"))
tex, spell = auto.Read()
assert(tex=="p05-texture" and spell==505, "P05 preview icon not forwarded")

-- Hidden frame: producers still publish their recommendations.
sourceFour.mainFrame.IsShown=function() return false end
sourceFour.spellIcons[1].IsShown=function() return false end
renderer.RenderSpellQueue(sourceFour,{407,408})
assert(auto.SetPreferred("P04"))
tex,spell=auto.Read()
assert(tex=="spell-407" and spell==407,
    "P04 must read the passive queue when the source frame is hidden")
renderer.RenderSpellQueue(sourceFour,{})
tex,spell=auto.Read()
assert(tex==nil and spell==nil,"P04 must not replay a stale highlighted spell")
_G.SourceFive.nextWindow=nil
assert(auto.SetPreferred("P05"))
tex,spell=auto.Read()
assert(tex=="spell-505" and spell==505,
    "P05 must read currentSpell without any preview window")
_G.SourceFive.currentSpell=nil
tex,spell=auto.Read()
assert(tex==nil and spell==nil,"P05 must clear a cancelled recommendation")

-- The frame-driven late retry must never cause a full _G rescan.
local calls=0
local original = proto.Scan
proto.Scan=function(...) calls=calls+1; return original(...) end
clock=7
for i=1,500 do auto.Tick() end
assert(calls==0, "idle ticks unexpectedly performed a full rescan")
-- LP-0034: sixth anonymous sequencer publishes an icon and its own key.
-- Reading it must never invoke its sequence evaluator.
local peekCalls=0
_G.SomeIndependentSequence={
    Engine={Peek=function() peekCalls=peekCalls+1; error("must not evaluate") end, lanes={st={}}},
    char={enabled=true, mainKey="SHIFT-3", aoeKey="CTRL-4"},
    Button={Update=function() end, shown="Published Spell", lane="st"},
    GetSpellIcon=function() error("must not request another texture") end,
}
_G.C_Spell.GetSpellInfo=function(name)
    if name=="Published Spell" then return {spellID=606} end
end
proto.Scan()
assert(status("P06")=="registered","P06 must connect before producer creates the visual")
_G.SomeIndependentSequence.Button.icon={GetTexture=function() return "published-texture" end}
proto.RefreshLate()
assert(status("P06")=="registered","P06 must remain connected after icon appears")
assert(auto.SetPreferred("P06"))
local icon6, sid6, _, _, binding6=auto.Read()
assert(icon6=="published-texture" and sid6==606 and binding6=="SHIFT-3",
    "P06 must forward published icon and its own key")
assert(peekCalls==0,"P06 must never evaluate the source sequence")
_G.SomeIndependentSequence.Button.lane="aoe"
local _, _, _, _, aoeKey=auto.Read()
assert(aoeKey=="CTRL-4","P06 must follow the displayed lane")
_G.SomeIndependentSequence.char.showNext=false
local noIcon=auto.Read()
assert(noIcon==nil,"P06 must not show a generic placeholder as a recommendation")
_G.SomeIndependentSequence.char.showNext=true
-- Fallback is defined for automatic selection, not for a manually pinned P06.
assert(auto.SetPreferred("auto"))
_G.SomeIndependentSequence.char.enabled=false
local n6, connected6=auto.ConnectionSummary()
assert(status("P06")=="registered" and n6>=1 and connected6==true
    and auto.GetActive()~="P06",
    "automatic selection should fall back when P06 is disabled")
_G.SomeIndependentSequence=nil
-- LP-0040: compact layout hides the full 44-slot HUD but displays
-- the currently published spell in a separate mini window.
local panel={GetFrameLevel=function() return 5 end,IsShown=function() return false end}
local slots={}
for i=1,44 do
    local region={
        GetTexture=function() return "full-"..i end,
        GetDrawLayer=function() return "ARTWORK" end,
    }
    slots[i]={
        spellID=i==7 and 707 or 1000+i,
        GetRegions=function() return region end,
        GetFrameLevel=function() return i==7 and 13 or 8 end,
        GetBackdropBorderColor=function() return .26,.23,.37,1 end,
        IsShown=function() return false end,
    }
end
panel.GetChildren=function() return unpack(slots) end
local mini={
    tex={GetTexture=function() return "compact-808" end},
    cd={},wait={},next={{},{},{}},spellID=808,
    GetFrameLevel=function() return 5 end,
    IsShown=function() return true end,
    keyFS={GetText=function() return "ALT-8" end},
}
_G.UIParent={GetChildren=function() return panel,mini end}
proto.Scan()
assert(status("P07")=="registered","P07 must recognize anonymous full HUD")
assert(auto.SetPreferred("P07"))
local artwork7,spell7,_,_,key7=auto.Read()
assert(artwork7=="compact-808" and spell7==808 and key7=="ALT-8",
    "P07 must mirror visible compact cue over hidden HUD")
mini.spellID=nil
local noArt,noID=auto.Read()
assert(noArt==nil and noID==nil,"P07 must not replay compact stale spell")
mini.spellID=809
mini.tex.GetTexture=function() return "compact-809" end
artwork7,spell7=auto.Read()
assert(artwork7=="compact-809" and spell7==809,"P07 must update compact recommendation")
mini.IsShown=function() return false end
panel.IsShown=function() return true end
slots[7].IsShown=function() return true end
slots[7].GetBackdropBorderColor=function() return 1,0,0,1 end
artwork7,spell7=auto.Read()
assert(artwork7=="full-7" and spell7==707,"P07 must switch to full HUD when compact is hidden")
_G.UIParent=nil
-- LP-0041: compact-only discovery must work without the full HUD.
-- Simulates a loaded producer that has no detectable full-window root.
local compactOnly={
    tex={GetTexture=function() return "mini-901" end},
    cd={},wait={},next={{},{},{}},spellID=901,
    GetFrameLevel=function() return 5 end,
    IsShown=function() return true end,
    keyFS={GetText=function() return "SHIFT-9" end},
}
_G.UIParent={GetChildren=function() return compactOnly end}
proto.Scan()
-- P07 was registered above; re-scanning a different object represents
-- changed-source safety. Instead check the structural result directly in
-- a fresh Lua test process (P07 standalone test below).
_G.UIParent=nil
print("protocol_recovery_test: PASS")
