-- LazyPix: anonymous visual cue bridge. Reads only UI frames already
-- rendered by another addon, not its private evaluator or namespace.
-- Supports a full slot bar, a compact 1+3 window, and a halo of icons.
local Auto=_G.LazyPixAutoConnect
local Bridge={}
_G.LazyPixVisualCueBridge=Bridge
local source={hud=nil,mini=nil,halo=nil}
local slots,ring={},{}
local registered=false
local elapsed=0
local function public(v)
    return not (type(issecretvalue)=="function" and issecretvalue(v))
end
local function field(t,k)
    if not public(t) or (type(t)~="table" and type(t)~="userdata") then return nil end
    local ok,v=pcall(function() return t[k] end)
    if ok and public(v) then return v end
end
local function method(t,k) return type(field(t,k))=="function" end
local function call(t,k,...)
    local f=field(t,k)
    if type(f)~="function" then return nil end
    local ok,a,b,c=pcall(f,t,...)
    if ok and public(a) and public(b) and public(c) then return a,b,c end
end
local function children(f)
    if not method(f,"GetChildren") then return {} end
    local ok,a=pcall(function() return {f:GetChildren()} end)
    return ok and a or {}
end
local function regions(f)
    if not method(f,"GetRegions") then return {} end
    local ok,a=pcall(function() return {f:GetRegions()} end)
    return ok and a or {}
end
local function artRegion(frame)
    local tex=field(frame,"tex")
    if method(tex,"GetTexture") then return tex end
    for _,r in ipairs(regions(frame)) do
        if method(r,"GetTexture") and call(r,"GetDrawLayer")=="ARTWORK" then
            return r
        end
    end
end
local function icon(frame)
    local tex=artRegion(frame)
    if tex then
        local get=field(tex,"GetTexture")
        if type(get)=="function" then
            local ok,art=pcall(get,tex)
            -- Protected textures may be passed unchanged to SetTexture.
            if ok then return art end
        end
    end
end
local function idOf(frame)
    local id=field(frame,"spellID") or field(frame,"id")
    if public(id) and type(id)=="number" and id>0 then return id end
end
local function publishedKey(frame)
    local fs=field(frame,"keyFS")
    local key=call(fs,"GetText")
    if type(key)=="string" and public(key) and #key<=90 and key~="" then
        return key
    end
end
local function shown(frame)
    local v=call(frame,"IsShown")
    return v==true
end
local function visible(frame)
    if method(frame,"IsVisible") then return call(frame,"IsVisible")==true end
    return shown(frame)
end
-- Mirror the source's *rendered* CooldownFrame, never calculate a
-- different GCD or spell cooldown. GetCooldownTimes uses milliseconds.
-- Secret combat timings are deliberately not examined.
local function cooldownObject(frame)
    local cd=field(frame,"cd")
    if method(cd,"GetCooldownTimes") then return cd end
    -- In the full HUD the cooldown is an unnamed direct child of each
    -- icon frame, not a .cd field. Locate it by public widget method.
    for _,child in ipairs(children(frame)) do
        if method(child,"GetCooldownTimes") then return child end
    end
end
local function waitingLabel(frame)
    local label=field(frame,"wait")
    if label and shown(label) then return true end
    for _,region in ipairs(regions(frame)) do
        local text=call(region,"GetText")
        if type(text)=="string" and text:find("WAIT",1,true)
            and shown(region) then return true end
    end
    return false
end
-- Forever keeps the public isActive/isOnGCD status readable even when
-- its startTime/duration and the widget's GetCooldownTimes are secret.
-- This is the same public spell status used by the source UI to decide
-- whether a spell is cooling down; do not inspect protected seconds.
local function activeSpellCooldown(frame)
    local id=idOf(frame)
    local get=_G.C_Spell and _G.C_Spell.GetSpellCooldown
    if not id or type(get)~="function" then return nil end
    local ok,info=pcall(get,id)
    if not ok or not public(info) or type(info)~="table" then return nil end
    local active=field(info,"isActive")
    if type(active)~="boolean" then return nil end
    if not active then return false end
    -- The source populates its swipe with ignoreGCD=true. Avoid dimming
    -- for a GCD-only animation when the public flag says so.
    local onGCD=field(info,"isOnGCD")
    if onGCD==true then return nil end
    return true
end
local function activeCountdown(frame)
    local cd=cooldownObject(frame)
    if cd then
        local start,duration=call(cd,"GetCooldownTimes")
        if type(start)=="number" and type(duration)=="number" and
            start>0 and duration>0 and
            type(_G.GetTime)=="function" then
            local ok,now=pcall(_G.GetTime)
            if ok and public(now) and type(now)=="number" then
                return start+duration>now*1000
            end
        end
    end
    -- WAIT belongs to the source's cue (as opposed to the cooldown
    -- swipe). It has precedence even when that spell's own CD is clear.
    if waitingLabel(frame) then return true end
    local active=activeSpellCooldown(frame)
    if active~=nil then return active end
    return false
end
local function slotsFor(frame)
    local out={}
    if not method(frame,"GetFrameLevel") then return nil end
    for _,f in ipairs(children(frame)) do
        if method(f,"GetBackdropBorderColor") and method(f,"GetFrameLevel") and
           method(f,"IsShown") and artRegion(f) and not field(f,"tex") then
            out[#out+1]=f
        end
    end
    -- Published producer creates 44 icon slot frames before any cue is ready.
    if #out>=30 and #out<=60 then return out end
end
local function compact(frame)
    local nextSlots=field(frame,"next")
    return method(frame,"IsShown") and method(frame,"GetFrameLevel") and
        method(field(frame,"tex"),"GetTexture") and field(frame,"cd") and
        field(frame,"wait") and type(nextSlots)=="table" and
        #nextSlots==3
end
local function haloIcons(frame)
    if not method(frame,"GetFrameLevel") then return nil end
    local found={}
    for _,f in ipairs(children(frame)) do
        if method(f,"GetFrameLevel") and method(f,"GetBackdropBorderColor") and
           method(field(f,"tex"),"GetTexture") and field(f,"cd") then
            found[#found+1]=f
        end
    end
    -- At least main + four ready icons, plus ring icons when in that layout.
    if #found>=5 and #found<=120 then return found end
end
function Bridge.Scan()
    local parent=_G.UIParent
    if not method(parent,"GetChildren") then return end
    local newHud,newMini,newHalo,newSlots,newRing
    for _,f in ipairs(children(parent)) do
        if not newMini and compact(f) then newMini=f end
        if not newHud then
            local arr=slotsFor(f)
            if arr then newHud,newSlots=f,arr end
        end
        if not newHalo then
            local arr=haloIcons(f)
            if arr then newHalo,newRing=f,arr end
        end
    end
    -- All variants represent a single visual producer. Never register one
    -- provider per window or treat two layouts as ambiguous sources.
    if newHud then source.hud,slots=newHud,newSlots end
    if newMini then source.mini=newMini end
    if newHalo then source.halo,ring=newHalo,newRing end
    if registered or not Auto then return end
    if source.hud or source.mini or source.halo then
        local ok=Auto.RegisterProvider("P07",{
            priority=12,
            ready=function()
                local _,spell=Bridge.Read()
                -- Do not compare a protected texture to nil in combat.
                return spell~=nil
            end,
            read=function() return Bridge.Read() end,
        })
        registered=ok==true
    end
end
local function miniRead()
    local f=source.mini
    if not f or not visible(f) then return end
    local id=idOf(f)
    if id then
        return icon(f),id,nil,activeCountdown(f),publishedKey(f)
    end
end
local function haloRead()
    local root=source.halo
    if not root or not visible(root) then return end
    local base=call(root,"GetFrameLevel")
    if type(base)~="number" then return end
    local best,bestScore=nil,0
    for _,f in ipairs(ring) do
        if shown(f) and idOf(f) then
            local level=call(f,"GetFrameLevel")
            local score=0
            -- Main icon in single layout, ring highlighted +6 in ring layouts.
            if type(level)=="number" and level==base+6 then score=90 end
            -- Main icon has size 44; ring icons are 26/32 and can scale.
            local size=call(f,"GetWidth")
            if type(size)=="number" and size>=43 and size<=46 then score=100 end
            if score>bestScore then best,bestScore=f,score end
        end
    end
    if best then return icon(best),idOf(best),nil,activeCountdown(best),publishedKey(best) end
end
-- Full HUD GREEN can highlight both the cue and the "up next" spell.
-- The rendered HUD caption is the authoritative discriminator when it
-- includes the published spell name. Never invoke the producer's evaluator.
local function displayedSpellName(id)
    local f=_G.C_Spell and _G.C_Spell.GetSpellName or _G.GetSpellInfo
    if type(f)~="function" then return nil end
    local ok,name=pcall(f,id)
    if ok and public(name) and type(name)=="string" and name~="" then
        return name:upper()
    end
end
local function captionNames(root)
    local text={}
    for _,r in ipairs(regions(root)) do
        local t=call(r,"GetText")
        if type(t)=="string" and t~="" then text[#text+1]=t:upper() end
    end
    return text
end
local function cueInCaption(captions,id)
    local name=displayedSpellName(id)
    if not name then return false end
    for _,text in ipairs(captions) do
        if text:find(name,1,true) then return true end
    end
    return false
end
local function hudRead()
    local root=source.hud
    if not root then return end
    local base=call(root,"GetFrameLevel")
    if type(base)~="number" then return end
    local best,score=nil,0
    local captions=captionNames(root)
    for _,f in ipairs(slots) do
        local id=idOf(f)
        if id and shown(f) then
            local level=call(f,"GetFrameLevel")
            local rank=0
            if type(level)=="number" and level==base+8 then
                rank=100 -- currently highlighted cast-now
            elseif type(level)=="number" and level==base+3 then
                -- WAIT is a visible published label, distinct from "up next".
                for _,r in ipairs(regions(f)) do
                    local t=call(r,"GetText")
                    if type(t)=="string" and t:find("WAIT",1,true) and shown(r) then
                        rank=80
                        break
                    end
                end
                -- A selected GREEN cue and an upcoming GREEN cue can both be
                -- present. Prefer the already-known cue rather than guessing.
                if rank==0 and cueInCaption(captions,id) then rank=50 end
                if rank==0 and Bridge.lastID==id then rank=30 end
            end
            if rank>score then best,score=f,rank end
        end
    end
    if best then
        local cd=activeCountdown(best)
        -- The source may publish GET READY: <spell> 1.5s while its
        -- CooldownFrame has no public timing in combat. Use that already
        -- rendered countdown, but only for the selected spell.
        if not cd and cueInCaption(captions,idOf(best)) then
            for _,label in ipairs(captions) do
                if label:find("GET READY:",1,true) then
                    local seconds=tonumber(label:match("(%d+%.?%d*)S"))
                    if seconds and seconds>0 then cd=true break end
                end
            end
        end
        return icon(best),idOf(best),nil,cd,publishedKey(best)
    end
end
function Bridge.Read()
    -- The compact window is authoritative when shown. An empty visible
    -- mini must not leak a stale recommendation from the hidden HUD.
    if source.mini and visible(source.mini) then
        local art,id,dim,cd,key=miniRead()
        if id then Bridge.lastID=id end
        return art,id,dim,cd,key
    end
    local art,id,dim,cd,key=haloRead()
    if id then Bridge.lastID=id return art,id,dim,cd,key end
    -- This bar continues to publish slot changes even when hidden for the
    -- action-bar glow or halo-only layouts.
    art,id,dim,cd,key=hudRead()
    if id then Bridge.lastID=id end
    return art,id,dim,cd,key
end
-- Scan at login and after late creation of compact/halo UI. The expensive
-- operation is confined to direct UIParent children every 3 s, not each read.
local scanner=CreateFrame and CreateFrame("Frame") or nil
if scanner then
    scanner:RegisterEvent("PLAYER_LOGIN")
    scanner:RegisterEvent("ADDON_LOADED")
    scanner:SetScript("OnEvent",function(_,event)
        if event=="PLAYER_LOGIN" then Bridge.Scan() else elapsed=3 end
    end)
    scanner:SetScript("OnUpdate",function(_,dt)
        elapsed=elapsed+dt
        if elapsed>=3 then elapsed=0 Bridge.Scan() end
    end)
end
return Bridge
