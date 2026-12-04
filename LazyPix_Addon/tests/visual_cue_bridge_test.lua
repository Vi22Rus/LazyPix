-- LP-0045: high-fidelity visual source mocks based on ForeCast.lua v1.3.1.
-- No producer name, private namespace, or addon-specific global is exposed.
_G.GetTime=function() return 5 end
_G.C_AddOns={GetNumAddOns=function() return 0 end,
 GetAddOnInfo=function() end,IsAddOnLoaded=function() return false end}
_G.CreateFrame=function()
    return {RegisterEvent=function() end,SetScript=function() end}
end
local function tex(label)
    return {GetTexture=function() return label end,
        GetDrawLayer=function() return "ARTWORK" end}
end
local function frame(level,width,art,id,key)
    local f={
        spellID=id,id=id,tex=tex(art),cd={},
        GetFrameLevel=function() return level end,
        GetWidth=function() return width end,
        GetBackdropBorderColor=function() return 1,0,0,1 end,
        IsShown=function() return true end,
        IsVisible=function() return true end,
    }
    if key then f.keyFS={GetText=function() return key end} end
    return f
end
local full={GetFrameLevel=function() return 4 end,
    IsShown=function() return false end,
    IsVisible=function() return false end}
local slots={}
for i=1,44 do
    local f=frame(i==7 and 12 or 7,32,"full-"..i,i==7 and 707 or 1000+i,i==7 and "F7" or nil)
    -- Full HUD stores texture only in the local slots table and its region.
    local art=f.tex
    f.tex=nil
    f.GetRegions=function() return art end
    slots[i]=f
end
full.GetChildren=function() return unpack(slots) end
local mini=frame(5,52,"compact-808",808,"S-8")
mini.wait={}
mini.next={{},{},{}}
mini.GetFrameLevel=function() return 5 end
local minishown=true
mini.IsVisible=function() return minishown end
local halo={GetFrameLevel=function() return 6 end,IsVisible=function() return true end}
local main=frame(8,44,"main-909",909,"C-9")
local ring={}
for i=1,6 do
    local f=frame(i==3 and 12 or 8,30,"ring-"..i,i==3 and 303 or 900+i,i==3 and "A-3" or nil)
    ring[i]=f
end
local haloChildren={main,ring[1],ring[2],ring[3],ring[4],ring[5],ring[6]}
halo.GetChildren=function() return unpack(haloChildren) end
_G.UIParent={GetChildren=function() return full,mini,halo end}
assert(loadfile("LazyPix_Addon/AutoConnect.lua"))()
assert(loadfile("LazyPix_Addon/ProtocolDiscovery.lua"))()
assert(loadfile("LazyPix_Addon/VisualCueBridge.lua"))()
local auto,bridge=_G.LazyPixAutoConnect,_G.LazyPixVisualCueBridge
assert(auto.RegisterProvider("LEGACY",{priority=9,read=function() return "legacy",111 end}))
auto.Scan()
bridge.Scan()
assert(auto.SetPreferred("auto"))
local art,id,_,_,key=auto.Read()
assert(auto.GetActive()=="P07" and art=="compact-808" and id==808 and key=="S-8",
 "Compact published icon/key must win over other providers")
-- The source's active CooldownFrame gives LazyPix only a dark overlay
-- (fourth return value), not countdown numerals or a duplicated swipe.
mini.cd.GetCooldownTimes=function() return 4000,3000 end
local _,_,_,shade=auto.Read()
assert(shade==true,"Compact active countdown must darken LazyPix icon")
_G.GetTime=function() return 8 end
_,_,_,shade=auto.Read()
assert(shade==false,"Compact icon must brighten when timer expires")
_G.GetTime=function() return 5 end
mini.cd.GetCooldownTimes=function() return 0,0 end
mini.wait.IsShown=function() return true end
_,_,_,shade=auto.Read()
assert(shade==true,"Visible WAIT must dim the icon even without public timer")
mini.wait.IsShown=function() return false end
_G.issecretvalue=function(x) return x=="SECRET" end
mini.cd.GetCooldownTimes=function() return "SECRET","SECRET" end
_,_,_,shade=auto.Read()
assert(shade==false,"Protected timer cannot be inspected or guessed")
-- Real Forever combat: widget times are restricted but isActive is
-- explicitly NeverSecret, so the selected spell must still darken.
_G.C_Spell={
    GetSpellCooldown=function(id)
        if id==808 then
            return {startTime="SECRET",duration="SECRET",
                isActive=true,isOnGCD=false}
        end
    end,
}
_,_,_,shade=auto.Read()
assert(shade==true,
    "NeverSecret isActive must darken Compact when timing fields are secret")
_G.C_Spell.GetSpellCooldown=function(id)
    if id==808 then
        return {startTime="SECRET",duration="SECRET",
            isActive=false,isOnGCD=false}
    end
end
_,_,_,shade=auto.Read()
assert(shade==false,"NeverSecret isActive=false must clear the dark film")
_G.C_Spell.GetSpellCooldown=function(id)
    if id==808 then
        return {startTime="SECRET",duration="SECRET",
            isActive=true,isOnGCD=true}
    end
end
_,_,_,shade=auto.Read()
assert(shade==false,"GCD-only must not substitute for the producer ignoreGCD swipe")
_G.C_Spell=nil
_G.issecretvalue=nil
mini.cd.GetCooldownTimes=function() return 0,0 end
mini.spellID=nil
mini.id=nil
art,id=auto.Read()
assert(art=="legacy" and id==111,"Empty visible Compact must not publish stale cue")
minishown=false
main.IsShown=function() return false end
art,id,_,_,key=auto.Read()
assert(art=="ring-3" and id==303 and key=="A-3",
 "Halo ring layout must publish highlighted icon and key")
-- Halo ring icon has its own cooldown frame.
ring[3].cd.GetCooldownTimes=function() return 4200,2800 end
_,_,_,shade=auto.Read()
assert(shade==true,"Halo ring countdown must darken icon")
ring[3].cd.GetCooldownTimes=function() return 0,0 end
main.IsShown=function() return true end
main.GetFrameLevel=function() return 8 end
art,id,_,_,key=auto.Read()
assert(art=="main-909" and id==909 and key=="C-9",
 "Halo single central icon must publish its cue")
main.cd.GetCooldownTimes=function() return 4200,2800 end
_,_,_,shade=auto.Read()
assert(shade==true,"Halo central cooldown must darken icon")
main.cd.GetCooldownTimes=function() return 0,0 end
halo.IsVisible=function() return false end
art,id,_,_,key=auto.Read()
assert(art=="full-7" and id==707 and key=="F7",
 "Hidden full HUD still publishes current cast cue for action-glow-only mode")
-- Full HUD stores its CooldownFrame as an unnamed child, not .cd.
local fullCooldown={GetCooldownTimes=function() return 4400,3000 end}
slots[7].GetChildren=function() return fullCooldown end
_,_,_,shade=auto.Read()
assert(shade==true,"Hidden full HUD countdown must darken icon")
fullCooldown.GetCooldownTimes=function() return 0,0 end
_,_,_,shade=auto.Read()
assert(shade==false,"Hidden full HUD icon must brighten after countdown")
slots[7].GetFrameLevel=function() return 7 end
local wait={GetText=function() return "WAIT" end,IsShown=function() return true end}
local reg=slots[7].GetRegions
slots[7].GetRegions=function() return reg(),wait end
art,id,_,shade=auto.Read()
assert(art=="full-7" and id==707 and shade==true,
    "Full HUD WAIT must mirror icon and darkening")
-- GREEN may mark current cue and upcoming spell identically. The visible HUD
-- caption selects the actual displayed cue when its name is present.
bridge.lastID=nil
slots[7].GetRegions=reg
_G.C_Spell={GetSpellName=function(id)
    if id==707 then return "Alpha" end
    return "Other"..id
end}
full.GetRegions=function()
    return {GetText=function() return "GET READY: ALPHA 1.5s" end}
end
art,id,_,shade=auto.Read()
assert(art=="full-7" and id==707 and shade==true,
    "GREEN countdown caption must dim the selected icon")
full.GetRegions=function()
    return {GetText=function() return "GET READY: ALPHA 0.0s" end}
end
_,_,_,shade=auto.Read()
assert(shade==false,"Zero-second GREEN countdown must clear dark film")
print("visual_cue_bridge_test: PASS")
