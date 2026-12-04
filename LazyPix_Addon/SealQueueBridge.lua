-- LP-0050: anonymous adapter for a published seal-twist action queue.
-- Forever-only visual protocol. No producer addon/frame names, no evaluator calls.
-- A separate TBC-client adapter is needed for the distinct TBC implementation.
local Auto=_G.LazyPixAutoConnect
local Bridge={}
_G.LazyPixSealQueueBridge=Bridge
local owner,anchor,icons=nil,nil,nil
local registered=false
local scanElapsed=0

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
    local ok,values=pcall(function() return {f:GetChildren()} end)
    return ok and values or {}
end
local function shown(f)
    if not f then return false end
    if method(f,"IsVisible") then return call(f,"IsVisible")==true end
    return call(f,"IsShown")==true
end
local function spell(id)
    return public(id) and type(id)=="number" and id>0 and id or nil
end
local function queueOwner(f)
    local queue=field(f,"lastQueue")
    if type(queue)~="table" or type(field(f,"lastHead"))~="string" or
       type(field(f,"shownExorcism"))~="boolean" then return false end
    -- First row may be absent while the producer has nothing to recommend.
    local first=field(queue,1)
    if first==nil then return true end
    return type(first)=="table" and
        spell(field(first,"spellId"))~=nil and
        type(field(first,"key"))=="string"
end
local function iconRows(f)
    if not method(f,"GetChildren") then return nil end
    local found={}
    for _,child in ipairs(children(f)) do
        if method(child,"IsShown") and method(field(child,"tex"),"GetTexture")
            and method(field(child,"time"),"GetText")
            and method(field(child,"tag"),"GetText")
            and method(field(child,"count"),"GetText")
            and method(field(child,"glow"),"IsShown") then
            found[#found+1]=child
        end
    end
    -- Forever presenter allocates precisely six slots, even if fewer
    -- are configured/visible. Reject partial UI and other rotation windows.
    if #found==6 then return found end
end
local function visualMatch(f,id)
    local texture=field(f,"tex")
    if not texture or not method(texture,"GetTexture") then return false end
    local drawn=call(texture,"GetTexture")
    local textureFn=_G.C_Spell and _G.C_Spell.GetSpellTexture or _G.GetSpellTexture
    if type(textureFn)~="function" then return true end
    local ok,known=pcall(textureFn,id)
    -- If either texture is secret/unknown, defer to the structural proof.
    if not ok or not public(known) or not public(drawn)
        or known==nil or drawn==nil then return true end
    return known==drawn
end
function Bridge.Scan()
    local parent=_G.UIParent
    if not method(parent,"GetChildren") then return end
    local frames=children(parent)
    local foundOwner,foundAnchor,foundIcons=nil,nil,nil
    local owners,anchors=0,0
    for _,f in ipairs(frames) do
        if queueOwner(f) then
            owners=owners+1
            foundOwner=f
        end
        local rows=iconRows(f)
        if rows then
            anchors=anchors+1
            foundAnchor,foundIcons=f,rows
        end
    end
    -- Refuse ambiguous structural matches. Never silently attach to one
    -- of several queues merely because its name happens to match.
    if owners~=1 or anchors~=1 then
        owner,anchor,icons=nil,nil,nil
        return
    end
    owner,anchor,icons=foundOwner,foundAnchor,foundIcons
    if not registered and Auto then
        local ok=Auto.RegisterProvider("P08",{
            priority=11, -- below existing visible P07, above P01-P05
            ready=function()
                local _,id=Bridge.Read()
                return id~=nil
            end,
            read=function() return Bridge.Read() end,
        })
        registered=ok==true
    end
end
local function tintStatus(tex)
    -- The producer explicitly desaturates waiting/HIT/stack cues and
    -- uses grey (waiting) or blue (no mana) vertex color. A red tint
    -- on the selected icon also maps to dimming if one is rendered.
    local desaturated=call(tex,"GetDesaturated")
    if desaturated==true then return true end
    local amount=call(tex,"GetDesaturation")
    if type(amount)=="number" and amount>0.01 then return true end
    local r,g,b=call(tex,"GetVertexColor")
    if type(r)=="number" and type(g)=="number" and type(b)=="number" then
        if r<0.95 or g<0.95 or b<0.95 then return true end
        return false
    end
    if desaturated==false then return false end
end
local function visibleWaiting(first)
    -- First slot glow is shown only when the producer considers it
    -- actionable; waiting seal-swap cues hide the glow.
    local glow=field(first,"glow")
    if method(glow,"IsShown") then
        local value=call(glow,"IsShown")
        if value==false then return true end
    end
    return false
end
function Bridge.Read()
    if not owner or not anchor or not icons or not shown(anchor) then return nil end
    local f=icons[1]
    if not f or not shown(f) then return nil end
    local queue=field(owner,"lastQueue")
    local nextItem=type(queue)=="table" and field(queue,1) or nil
    local id=nextItem and spell(field(nextItem,"spellId"))
    if not id then return nil end
    if not visualMatch(f,id) then return nil end
    local tex=field(f,"tex")
    local art=call(tex,"GetTexture")
    -- Never claim a ready recommendation if its icon has not rendered.
    -- A protected texture is passed through untouched, without comparing it.
    if public(art) and art==nil then return nil end
    local dim=tintStatus(tex)
    if dim==nil then dim=visibleWaiting(f) end
    if dim==false and visibleWaiting(f) then dim=true end
    -- This Forever module publishes no key text on its icon; LazyPix
    -- resolves the actual hotkey from existing action-bar mappings by ID.
    return art,id,dim,nil,nil
end
local watcher=type(CreateFrame)=="function" and CreateFrame("Frame") or nil
if watcher then
    watcher:RegisterEvent("PLAYER_LOGIN")
    watcher:RegisterEvent("ADDON_LOADED")
    watcher:SetScript("OnEvent",function(_,event)
        if event=="PLAYER_LOGIN" then Bridge.Scan() else scanElapsed=3 end
    end)
    watcher:SetScript("OnUpdate",function(_,dt)
        scanElapsed=scanElapsed+dt
        if scanElapsed>=3 then scanElapsed=0 Bridge.Scan() end
    end)
end
return Bridge
