-- LP-0049: production drag/settings helpers with mocked WoW frame methods.
local input=assert(io.open("LazyPix_Addon/HealthWidget.lua","rb"))
local source=input:read("*a")
input:close()
assert(source:find('circle:RegisterForDrag("LeftButton")',1,true),
    "traffic circle must register left-button dragging")
assert(source:find('circle:SetScript("OnDragStart", startRootDrag)',1,true),
    "circle must initiate the shared root drag")
assert(source:find('circle:SetScript("OnDragStop", stopRootDrag)',1,true),
    "circle must save the dragged root position")
assert(source:find('itemButton:SetScript("OnDragStart", startRootDrag)',1,true),
    "existing item frame drag must still work")
assert(source:find('itemButton:HookScript("OnMouseUp"',1,true),
    "item frame must support Shift-right-click settings")
assert(source:find('if button == "LeftButton" and IsShiftKeyDown() then return end',1,true),
    "shift-left circle click must not change traffic mode")
local handlerStart=assert(source:find('circle:SetScript("OnClick"',1,true),
    "circle click handler missing")
local handlerEnd=assert(source:find('    buildSettings()',handlerStart,true),
    "circle click handler must finish before buildSettings")
local circleHandler=source:sub(handlerStart,handlerEnd)
assert(not circleHandler:find('settings:Hide()',1,true) and
       circleHandler:find('openHealthSettings()',1,true),
    "circle Shift-right click must only open settings, never close them")
local segment=assert(source:match(
    "(local rootDragging = false.-)local function build%("),
    "production drag/settings functions missing")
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
local settings={shown=false,opens=0}
function settings:IsShown() return self.shown end
function settings:Show() self.shown=true self.opens=self.opens+1 end
local factory=assert(loadstring([[
    local root,db,settings,UIParent=...
]]..segment..[[
    return startRootDrag,stopRootDrag,openHealthSettings
]]))
local start,stop,open=factory(root,db,settings,parent)
shifted=false
start()
assert(root.started==0,"unmodified drag must not move the window")
shifted=true
start()
assert(root.started==1,"Shift-drag must move root even with empty bag")
-- releasing Shift before mouse-up must still save the finished drag
shifted=false
stop()
assert(root.stopped==1 and db.position.x==180 and db.position.y==130,
    "released drag must persist position relative to UIParent")
assert(root.anchor[1]=="CENTER" and root.cleared,"saved position must be reapplied")
stop()
assert(root.stopped==1,"spurious second stop must do nothing")
open()
open()
assert(settings.shown and settings.opens==1,
    "repeated settings open must not close or re-show the window")
combat=true
shifted=true
start()
assert(root.started==1,"drag must not begin in combat")
settings.shown=false
open()
assert(not settings.shown,"must not open settings in combat")
print("traffic_drag_settings_test: PASS")
