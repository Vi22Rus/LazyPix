-- LP-0050: actual Forever presentation layout mocked, no source names.
-- Tests the *published* queue + drawn icon only; never calls BuildQueue.
_G.GetTime=function() return 5 end
_G.C_AddOns={GetNumAddOns=function() return 0 end,
 GetAddOnInfo=function() end,IsAddOnLoaded=function() return false end}
_G.CreateFrame=function()
    return {RegisterEvent=function() end,SetScript=function() end}
end
local function subframe()
    return {IsShown=function() return true end,
      GetText=function() return "" end}
end
local visible=true
local root={IsShown=function() return visible end,
    IsVisible=function() return visible end}
local list={}
local queue={}
local owner={lastQueue=queue,lastHead="-",shownExorcism=false}
for i=1,6 do
    local texture={name="tex-"..i,desat=false, r=1,g=1,b=1}
    function texture:GetTexture() return self.name end
    function texture:GetDesaturated() return self.desat end
    function texture:GetVertexColor() return self.r,self.g,self.b,1 end
    local child={
      tex=texture, time=subframe(),tag=subframe(),count=subframe(),
      glow={on=true,IsShown=function(self) return self.on end},
      IsShown=function() return true end,
      IsVisible=function() return true end,
    }
    list[i]=child
end
root.GetChildren=function() return unpack(list) end
_G.UIParent={GetChildren=function() return owner,root end}
_G.C_Spell={GetSpellTexture=function(id) return "tex-1" end}
assert(loadfile("LazyPix_Addon/AutoConnect.lua"))()
assert(loadfile("LazyPix_Addon/ProtocolDiscovery.lua"))()
assert(loadfile("LazyPix_Addon/SealQueueBridge.lua"))()
local auto,bridge=_G.LazyPixAutoConnect,_G.LazyPixSealQueueBridge
assert(auto.RegisterProvider("LEGACY",{
    priority=9,read=function() return "legacy",1234 end
}))
auto.Scan()
bridge.Scan()
assert(auto.SetPreferred("auto"))
local art,id=auto.Read()
assert(art=="legacy" and id==1234 and auto.GetActive()=="LEGACY",
    "empty published queue must not override other sources")
queue[1]={spellId=707,key="SWAP"}
owner.lastHead="SWAP"
local tex,spell,dim,cd,key=auto.Read()
assert(auto.GetActive()=="P08" and tex=="tex-1" and spell==707,
    "published first Forever slot must automatically take over")
assert(dim==false and cd==nil and key==nil,
    "normal first icon is not dimmed; source does not publish hotkey text")
list[1].tex.desat=true
tex,spell,dim=auto.Read()
assert(spell==707 and dim==true,"HIT/echo waiting desaturation must mirror")
list[1].tex.desat=false
list[1].tex.r,list[1].tex.g,list[1].tex.b=0.55,0.55,0.55
_,_,dim=auto.Read()
assert(dim==true,"grey seal wait vertex tint must mirror")
list[1].tex.r,list[1].tex.g,list[1].tex.b=0.45,0.55,1
_,_,dim=auto.Read()
assert(dim==true,"blue no-mana tint must mirror as dark")
list[1].tex.r,list[1].tex.g,list[1].tex.b=0.75,0.15,0.15
_,_,dim=auto.Read()
assert(dim==true,"red out-of-range tint on chosen icon must mirror as dark")
list[1].tex.r,list[1].tex.g,list[1].tex.b=1,1,1
list[1].glow.on=false
_,_,dim=auto.Read()
assert(dim==true,"hidden first-slot glow is a wait signal")
list[1].glow.on=true
_,_,dim=auto.Read()
assert(dim==false,"ready first slot should brighten again")
-- Do not infer a key from source-specific names or raw icon textures.
queue[1].spellId=708
_G.C_Spell.GetSpellTexture=function(id) return "not-the-shown-icon" end
art,id=auto.Read()
assert(art=="legacy" and id==1234,
 "stale queue before a frame update must not leak mismatched icon")
_G.C_Spell.GetSpellTexture=function() return "tex-1" end
queue[1]=nil
art,id=auto.Read()
assert(art=="legacy" and id==1234,
 "empty source queue must yield to other ready providers")
queue[1]={spellId=707,key="SWAP"}
visible=false
art,id=auto.Read()
assert(art=="legacy" and id==1234,
 "hidden source anchor must not publish stale cue")
visible=true
bridge.Scan()
art,id=auto.Read()
assert(art=="tex-1" and id==707,"source recovers automatically")
-- If two structurally identical owners appear, the adapter must refuse.
_G.UIParent.GetChildren=function() return owner,{lastQueue=queue,lastHead="SWAP",shownExorcism=false},root end
bridge.Scan()
art,id=auto.Read()
assert(art=="legacy" and id==1234,
 "ambiguous owners must not silently win")
print("seal_queue_bridge_test: PASS")
