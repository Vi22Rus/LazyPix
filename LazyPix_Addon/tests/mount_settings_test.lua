-- LP-0051: verify mount status with mock WoW APIs (no protected-value assumptions).
local f=assert(io.open("LazyPix_Addon/Setup.lua","rb"))
local source=f:read("*a"); f:close()
local start=assert(source:find("-- Mount/flying detection must not inspect protected",1,true))
local finish=assert(source:find("-- Forward declarations:",start,true))
local segment=source:sub(start,finish-1)
local sourceFn=assert(loadstring([[
    local addonDB, indicator, editor, hasRecommendation = ...
]] .. segment .. [[
    return HideOnMount, RefreshMountVisibility, function(cfg,frame,isEditor,recommendation)
        addonDB,indicator,editor,hasRecommendation=cfg,frame,isEditor,recommendation
    end
]]))
local mounted,flying,taxi=false,false,false
_G.IsMounted=function()return mounted end
_G.IsFlying=function()return flying end
_G.UnitOnTaxi=function(unit)assert(unit=="player");return taxi end
_G.issecretvalue=function(x)return x=="SECRET" end
local hidden,refresh,setState=sourceFn()
local frame={shown=false}
function frame:IsShown()return self.shown end
function frame:Show()self.shown=true end
function frame:Hide()self.shown=false end
local config={hideOnMount=false}
setState(config,frame,false,true)
refresh()
assert(frame.shown,"recommendation must display with option disabled")
mounted=true
refresh()
assert(frame.shown,"mount must not hide without enabled option")
config.hideOnMount=true
refresh()
assert(not frame.shown,"enabled option hides mounted recommendation")
mounted=false
refresh()
assert(frame.shown,"dismount restores visible recommendation")
flying=true;refresh()
assert(not frame.shown,"flying must hide")
flying=false;taxi=true;refresh()
assert(not frame.shown,"taxi must hide")
taxi=false;refresh()
assert(frame.shown,"return from taxi must restore")
setState(config,frame,false,false)
refresh()
assert(not frame.shown,"no recommendation means hidden")
setState(config,frame,true,false)
refresh()
assert(frame.shown,"preview visible when unmounted")
mounted=true;refresh()
assert(not frame.shown,"preview must also respect mount setting")
_G.IsMounted=function()return "SECRET" end
_G.IsFlying=function()return false end
_G.UnitOnTaxi=function()return false end
assert(hidden()==false,"protected mount state must never drive an unsafe branch")
print("mount_settings_test: PASS")
