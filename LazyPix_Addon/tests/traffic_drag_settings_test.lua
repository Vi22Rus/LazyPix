-- LP-0051: regression after merge of unified settings into the Auto Connect addon.
-- Run from repository root with Lua 5.1.
local function read(path)
    local f=assert(io.open(path,"rb"))
    local s=f:read("*a")
    f:close()
    return s
end
local health=read("LazyPix_Addon/HealthWidget.lua")
local setup=read("LazyPix_Addon/Setup.lua")
assert(health:find('circle:RegisterForDrag("LeftButton")',1,true))
assert(health:find('circle:SetScript("OnDragStart", startRootDrag)',1,true))
assert(health:find('circle:SetScript("OnDragStop", stopRootDrag)',1,true))
assert(health:find('itemButton:SetScript("OnDragStart", startRootDrag)',1,true))
assert(not health:find('LazyPixHealthSettings',1,true),"second settings frame must not exist")
assert(health:find("AddSettingsControls = addSettingsControls",1,true))
assert(health:find('if button == "RightButton" and IsShiftKeyDown() then return end',1,true))
assert(setup:find('LazyPixUnifiedSettings',1,true))
assert(setup:find('elseif msg == "settings" then',1,true))
assert(setup:find('if addonDB.hideOnMount == nil then addonDB.hideOnMount = false end',1,true))
assert(setup:find('SetDimmed(inheritedDimmed == true)',1,true))
assert(setup:find('No synthetic GCD/rim',1,true))
assert(setup:find('hasRecommendation = true',1,true))
assert(setup:find('RefreshMountVisibility()',1,true))
assert(setup:find('LazyPixHealthWidget.AddSettingsControls(panel)',1,true))
local segment=assert(health:match("(local rootDragging = false.-)local function build%("))
local shifted,combat=true,false
_G.IsShiftKeyDown=function() return shifted end
_G.InCombatLockdown=function() return combat end
local root={started=0,stopped=0}
function root:StartMoving() self.started=self.started+1 end
function root:StopMovingOrSizing() self.stopped=self.stopped+1 end
function root:GetCenter() return 500,370 end
function root:ClearAllPoints() self.cleared=true end
function root:SetPoint(...) self.anchor={...} end
local parent={GetCenter=function() return 320,240 end}
local db={}
local factory=assert(loadstring([[
    local root,db,UIParent=...
]]..segment..[[
    return startRootDrag,stopRootDrag
]]))
local start,stop=factory(root,db,parent)
shifted=false
start()
assert(root.started==0,"unmodified drag must not move")
shifted=true
start()
assert(root.started==1,"Shift-drag moves even with no consumable")
shifted=false
stop()
assert(root.stopped==1 and db.position.x==180 and db.position.y==130,
    "position must persist relative to UIParent")
assert(root.anchor[1]=="CENTER" and root.cleared)
stop()
assert(root.stopped==1)
combat=true
shifted=true
start()
assert(root.started==1,"drag forbidden in combat")
print("traffic_drag_settings_test: PASS")
