-- LP-0048: execute the exact production traffic-mode functions from the
-- HealthWidget source in isolation, without constructing its WoW frames.
local f=assert(io.open("LazyPix_Addon/HealthWidget.lua","rb"))
local source=f:read("*a")
f:close()
assert(source:find('circle:RegisterForClicks("LeftButtonUp", "RightButtonUp")',1,true),
    "traffic light must trigger once on button release")
assert(not source:find('circle:RegisterForClicks("LeftButtonUp", "RightButtonUp",',1,true),
    "down and up handlers would generate duplicate chat output")
assert(not source:find('circle click ->',1,true),
    "obsolete debug click message must not be shown")
assert(source:find('setTrafficMode("green")',1,true) and
       source:find('setTrafficMode("orange")',1,true),
    "both click handlers must use localized message function")
local segment=assert(source:match(
    "(local function trafficModeMessage%b()%s*.-)local function ensureDB%b%(%s*%)"),
    "traffic localization functions missing")
local oldLocale,oldChat,oldTime=GetLocale,DEFAULT_CHAT_FRAME,GetTime
local locale,output="ruRU",{}
_G.GetLocale=function() return locale end
_G.GetTime=function() return 100 end
_G.DEFAULT_CHAT_FRAME={AddMessage=function(_,value) output[#output+1]=value end}
local chunk=assert(loadstring([[
    local db={trafficMode="green"}
    local forceManualUntil=0
]]..segment..[[
    return setTrafficMode,function() return db.trafficMode,forceManualUntil end
]]))
local setMode,state=chunk()
setMode("green")
assert(#output==1 and output[1]=="|cff22e34dКаст на ходу выкл.|r",
    "green RU message must appear once in green")
assert(select(1,state())=="green" and select(2,state())==102)
setMode("orange")
assert(#output==2 and output[2]=="|cffffa020Каст на ходу вкл.|r",
    "orange RU message must appear once in orange")
assert(select(1,state())=="orange")
locale="enUS"
setMode("green")
assert(#output==3 and output[3]=="|cff22e34dCast while moving OFF.|r",
    "green EN localization incorrect")
setMode("orange")
assert(#output==4 and output[4]=="|cffffa020Cast while moving ON.|r",
    "orange EN localization incorrect")
setMode("unknown")
assert(#output==4 and select(1,state())=="orange",
    "unrecognized mode must not print")
_G.GetLocale,_G.DEFAULT_CHAT_FRAME,_G.GetTime=oldLocale,oldChat,oldTime
print("traffic_messages_test: PASS")
