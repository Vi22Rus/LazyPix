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
    Button={Update=function() end, shown="Published Spell", lane="st",
        icon={GetTexture=function() return "published-texture" end}},
    GetSpellIcon=function() error("must not request another texture") end,
}
_G.C_Spell.GetSpellInfo=function(name)
    if name=="Published Spell" then return {spellID=606} end
end
proto.Scan()
assert(status("P06")=="registered","P06 anonymous source not discovered")
assert(auto.SetPreferred("P06"))
local icon6, sid6, _, _, binding6=auto.Read()
assert(icon6=="published-texture" and sid6==606 and binding6=="SHIFT-3",
    "P06 must forward published icon and its own key")
assert(peekCalls==0,"P06 must never evaluate the source sequence")
_G.SomeIndependentSequence.Button.lane="aoe"
local _, _, _, _, aoeKey=auto.Read()
assert(aoeKey=="CTRL-4","P06 must follow the displayed lane")
_G.SomeIndependentSequence.char.enabled=false
local n6, connected6=auto.ConnectionSummary()
assert(status("P06")=="registered" and n6>=0 and connected6==true,
    "auto should fall back when sequencer is disabled")
_G.SomeIndependentSequence=nil
-- P06 late registration: when the producer builds its icon after PLAYER_LOGIN,
-- the deferred candidate check must find it without a second global scan.
local lateHost={
    Engine={Peek=function() error("must not invoke") end,lanes={st={}}},
    char={enabled=true,mainKey="F9"},
    Button={Update=function() end,shown="Published Spell"},
    GetSpellIcon=function() error("must not invoke") end,
}
_G.LatePublishedHost=lateHost
proto.Scan()
assert(status("P06")=="not-found" or status("P06")=="lost",
    "P06 should await published icon")
lateHost.Button.icon={GetTexture=function() return "late-icon" end}
proto.RefreshLate()
assert(status("P06")=="registered","P06 delayed icon never registered")
assert(auto.SetPreferred("P06"))
local lateTex, _, _, _, lateKey = auto.Read()
assert(lateTex=="late-icon" and lateKey=="F9","P06 late source not readable")
_G.LatePublishedHost=nil
print("protocol_recovery_test: PASS")
