-- LP-0042: isolated regression test. Run with:
-- lua5.1 LazyPix_Addon/tests/p07_compact_test.lua
-- Only the rendered compact window exists; no exported source name or full HUD.
_G.GetTime=function() return 5 end
_G.C_AddOns={
    GetNumAddOns=function() return 0 end,
    GetAddOnInfo=function() return nil end,
    IsAddOnLoaded=function() return false end,
}
local compact={
    tex={GetTexture=function() return "mini-901" end},
    cd={},wait={},next={{},{},{}},spellID=901,
    GetFrameLevel=function() return 5 end,
    IsShown=function() return true end,
    keyFS={GetText=function() return "SHIFT-9" end},
}
_G.UIParent={GetChildren=function() return compact end}
assert(loadfile("LazyPix_Addon/AutoConnect.lua"))()
assert(loadfile("LazyPix_Addon/ProtocolDiscovery.lua"))()
local auto=assert(_G.LazyPixAutoConnect)
local proto=assert(_G.LazyPixProtocolDiscovery)
auto.Scan()
local statuses={}
for _,row in ipairs(proto.List()) do statuses[row.id]=row.status end
assert(statuses.P07=="registered","P07 compact-only source must register")
assert(auto.GetActive()=="P07","P07 must be selected automatically")
local art,id,_,_,key=auto.Read()
assert(art=="mini-901" and id==901 and key=="SHIFT-9",
    "P07 must forward compact icon, spell ID and key")
compact.spellID=902
compact.tex.GetTexture=function() return "mini-902" end
art,id=auto.Read()
assert(art=="mini-902" and id==902,"P07 must update its published cue")
compact.spellID=nil
art,id=auto.Read()
assert(art==nil and id==nil,"P07 must clear an unpublished cue")
print("p07_compact_test: PASS")
