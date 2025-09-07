--V.0.13.0
--->>> EDIT AREA <<<---
local WEBHOOK_SB = "https://discord.com/api/webhooks/1396252665960202370/3KnoSgMFscALefFs4kxaG3ADUBO2BwxmgRhz9Swg24OgH0ZfetsKj7lax9ShxCvIRjv0" -- link webhook
local WEBHOOK_TYPER  = "https://discord.com/api/webhooks/1396253075399770212/bYdCMyKxmCtVJVxvl1LGQYrbcIeT0ORvwf4JFPxpbuugKGSWvahgEokslV5pNrmD3KaO" 
local WEBHOOK_VANISHMOD = "https://discord.com/api/webhooks/1396253075399770212/bYdCMyKxmCtVJVxvl1LGQYrbcIeT0ORvwf4JFPxpbuugKGSWvahgEokslV5pNrmD3KaO"
local USER_TO_PING_TYPER = "&" --id user or a role, if a role use the & if no delete the &
local USER_TO_PING = "1302425186209108080" -- id discord

--------------------------------------

--->>> DON'T TOUCH ANYTHING HERE <<<---
local checkip = false
local GET_ALTS = false
local ONLINE_ACCS = {}
local SEARCH_USER = ""
local SEARCH_ACCS = false
local Configs = {
    Name = nil,
    TyperUserID = nil,
    TyperText = nil
}
local modss = {
    modchats = {},
    bans = {},
    ductTapes = {},
    curses = {},
    sanctioneds = {},
    nukeds = {},
    smashLocks = {},
    spks = {},
    unbankey = {} 
}

local DisplayX = 0
local DisplayY = 0
local total = 0
local pointss = ""
local cal1 = 0
local cal2 = 0
local botlog = {}
local calclog = {}
local antipickup = false
local automodage = false
local KeybindStr = "F7"
local Key = 118
local autoeatchamp = false
local modlogss = false
local quickstorage = false
local antipull = false
local turnads = false
local tradelogs = false
local tradelog = {}
local autorecycle = false
local chatbox = ""
local chatlog = {}
local chatlogs = false
local onspam = false
local autospam = false
local spamreturn = false
local textspam = "Do /sstext to Input Spam Text"
local reasons = {}
local punishlog = {}
local textemoji = false
local autowatermark = false
local watermark = ""
local conpikemoji = ""
local conpikcolor = ""
local autocolor = false
local autoemoji = false
local textcolor = false
local collectlog = {}
local droplog = {}
local vanishmod = true
local showcmd = false
local cbgl = false
local buybgl = false
local buychamp = false
local buydl = false
local vanishlog = {}
local recivlog = {}
local donetlog = {}
local turndonate = true
local boxx = 0
local boxy = 0
local putdonate = false
local shortspin = false
local antifreeze = false
local CommandQueue = {}
local IsProcessing = false
local XSB,YSB = GetLocal().pos.x //32 , GetLocal().pos.y //32
local WORLD_SB = GetWorld().name
local NAME = GetLocal().name
local GEMSB = GetPlayerInfo().gems
local delay = 3
local MULAI_SB = os.time()
local TOTAL_USED_GEMS = 0
local USED_GEMS = 0
local USED_BGEMS = 0
local TOTAL_USED_BGEMS = 0
local SB_PENDING = 0
local sisabgems = 0
local pakebgems = false
local pakegems = false
local COUNT = 0
local COUNTS = 0
local JUMLAH_SB = 0
local STARTSB = false
local SCOPY = true
local LONELY = false
local WDON = false
local logfake = ""
local safesb = false
local sbpending = false
local total_sb = 0
local totaldelay = "5"
local sdbtimer = 0
local timercount = 0
local settimer = false
local sdbcount = 0
local sdbamount = 0
local line1 = ""
local line2 = ""
local line3 = ""
local gassdb = false
local TEXT_SB = ""
local MENITS = 0
local PTIME = 0
local SISA_SB = 0
local reme = false
local qeme = false
local leme = false
local wheellog = {}
local fakelog = {}
local CheatStates = true
local pull = false
local kick = false
local ban = false
local totalworth = 0 
local localblgl = 0
local localbgl = 0

local Config = {
    ItemDetails = {},
    ItemNames = {},
    ItemCounts = {},
    RecentReports = {},
    ALLTexts = {"Nothing here yet..."},
    AllLogs = {},
    UserName = "Unknown User",
    EcoscanItemName = "",
    TotalAmount = "",
    PunishMenu = false,
    CheckReports = true,
    GetNicks = false,
    GetID = false,
    TargetItem = nil,
    SpecificItem = false,
    FindName = false,
    CopySign = false,
    SortAscending = true,
    CheckRecent = false,
    WorldsPerPage = 10,
    PlayersPerPage = 20,
    CurrentWorldsPage = 1,
    CurrentPlayersPage = 1,
    TotalItems = 0,
    ItemsPerPage = 25,
    CurrentPage = 1
}

local function FileRead(FileName)
    local file = io.open(FileName, 'r')
    if not file then return {} end
    local data = {}
    for line in file:lines() do
        table.insert(data, line)
    end
    file:close()
    return data
end

local function FileWrite(FileName, data) 
    local blacklisted = FileRead(FileName)
    for _, id in pairs(blacklisted) do
        if id == data then
            return
        end
    end
    local file = io.open(FileName, 'a')
    file:write(data .. "\n")
    file:close()
end

local function FileModify(FileName, data)
    local file = io.open(FileName, 'w')
    file:write(data .. "\n")
    file:close()
end

local function GetPlayerFromUserID(userid)
	for _,plr in pairs(GetPlayerList()) do
		if tonumber(plr.userid) == tonumber(userid) then
			return plr
		end
	end
end

local function RemoveBlacklistedUserID(UserID)
    local BlacklistedUsers = FileRead("BlacklistedUserIDS.txt")
    local UpdatedList = {}

    for _, id in ipairs(BlacklistedUsers) do
        if id ~= tostring(UserID) then
            table.insert(UpdatedList, id)
        end
    end

    local file = io.open("BlacklistedUserIDS.txt", 'w')
    for _, id in ipairs(UpdatedList) do
        file:write(id .. "\n")
    end
    file:close()
end

local function ClearBlacklistedUserIDs()
    local file = io.open("BlacklistedUserIDS.txt", 'w')
    file:close()
end

local function GetPlayerFromNetID(netid)
	for _,plr in pairs(GetPlayerList()) do
		if tonumber(plr.netid) == tonumber(netid) then
			return plr
		end
	end
end
local BlacklistedUserIDs = FileRead("BlacklistedUserIDS.txt")
local function Wrench(x, y)
    pkt = {}
    pkt.type = 3
    pkt.value = 32
    pkt.px = math.floor(GetLocal().pos.x / 32 + x)
    pkt.py = math.floor(GetLocal().pos.y / 32 + y)
    pkt.x = GetLocal().pos.x
    pkt.y = GetLocal().pos.y
    SendPacketRaw(false, pkt)
    Sleep(40)
end

local function GetDisplayItem()
    Wrench(DisplayX, DisplayY)
    Sleep(90)
    SendPacket(2, "action|dialog_return\ndialog_name|displayblock_edit\nx|" .. DisplayX .. "|\ny|" .. DisplayY .. "|\nbuttonClicked|get_display_item")
end

function addToBuffer(value)
    table.insert(calclog, value)
end

function getLastFive(tbl)
    local result = {}
    local start = math.max(1, #calclog - 4)
    for i = start, #calclog do
        table.insert(result, calclog[i])
    end
    return result
end

local KeyCodes = {
    Lbutton = 1,
    Rbutton = 2,
    Xbutton1 = 5,
    Xbutton2 = 6,
    Cancel = 3,
    Mbutton = 4,
    Back = 8,
    Tab = 9,
    Clear = 12,
    Return = 13,
    Shift = 16,
    Control = 17,
    Menu = 18,
    Pause = 19,
    Capital = 20,
    Escape = 27,
    Space = 32,
    Prior = 33,
    Next = 34,
    End = 35,
    Home = 36,
    Left = 37,
    Up = 38,
    Right = 39,
    Down = 40,
    Select = 41,
    Print = 42,
    Execute = 43,
    Snapshot = 44,
    Insert = 45,
    Delete = 46,
    Help = 47,
    Num0 = 48,
    Num1 = 49,
    Num2 = 50,
    Num3 = 51,
    Num4 = 52,
    Num5 = 53,
    Num6 = 54,
    Num7 = 55,
    Num8 = 56,
    Num9 = 57,
    A = 65,
    B = 66,
    C = 67,
    D = 68,
    E = 69,
    F = 70,
    G = 71,
    H = 72,
    I = 73,
    J = 74,
    K = 75,
    L = 76,
    M = 77,
    N = 78,
    O = 79,
    P = 80,
    Q = 81,
    R = 82,
    S = 83,
    T = 84,
    U = 85,
    V = 86,
    W = 87,
    X = 88,
    Y = 89,
    Z = 90,
    Lwin = 91,
    Rwin = 92,
    Apps = 93,
    Numpad0 = 96,
    Numpad1 = 97,
    Numpad2 = 98,
    Numpad3 = 99,
    Numpad4 = 100,
    Numpad5 = 101,
    Numpad6 = 102,
    Numpad7 = 103,
    Numpad8 = 104,
    Numpad9 = 105,
    Multiply = 106,
    Add = 107,
    Separator = 108,
    Subtract = 109,
    Decimal = 110,
    Divide = 111,
    F1 = 112,
    F2 = 113,
    F3 = 114,
    F4 = 115,
    F5 = 116,
    F6 = 117,
    F7 = 118,
    F8 = 119,
    F9 = 120,
    F10 = 121,
    F11 = 122,
    F12 = 123,
    F13 = 124,
    F14 = 125,
    F15 = 126,
    F16 = 127,
    F17 = 128,
    F18 = 129,
    F19 = 130,
    F20 = 131,
    F21 = 132,
    F22 = 133,
    F23 = 134,
    F24 = 135,
    Numlock = 144,
    Scroll = 145,
    Lshift = 160,
    Lcontrol = 162,
    Lmenu = 164,
    Rshift = 161,
    Rcontrol = 163,
    Rmenu = 165
}

function GenerateRandomString()
    local Length = 24
    local Charset = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
    local RandomString = ""

    for i = 1, Length do
        local randIndex = math.random(1, #Charset)
        RandomString = RandomString .. Charset:sub(randIndex, randIndex)
    end

    return RandomString
end

local function split(inputstr, sep) -- Credits to Asleepdream
    local t = {}
    for str in string.gmatch(inputstr, "([^"..sep.."]+)") do
        table.insert(t, str)
    end
    return t
end

function Ashtext()
    SendPacket(2, "action|input\n|text|`0[ `cAsh `0] `2Dah `cOn `2Ni `b? `4!")
end
Ashtext()

function inv(id)
    for _, item in pairs(GetInventory()) do
        if (item.id == id) then
        return item.amount
        end 
    end
    return 0
end

function say(tulisan)
    SendPacket(2, "action|input\n|text|`0[ `cAsh `0] "..tulisan)
end

local function Use(id, x, y)
    pkt = {}
    pkt.type = 3
    pkt.value = id
    pkt.px = math.floor(GetLocal().pos.x / 32 + x)
    pkt.py = math.floor(GetLocal().pos.y / 32 + y)
    pkt.x = GetLocal().pos.x
    pkt.y = GetLocal().pos.y
    SendPacketRaw(false, pkt)
end

function cLog(str)
    LogToConsole("`0[ `cAsh `0] `0"..str)
end

function Omori
    (china)
    SendVariantList({[0] = "OnTextOverlay", [1] = china })
end


function wrn(text)
    text = text
    china = {}
    china[0] = "OnAddNotification"
    china[1] = "interface/atomic_button.rttex"
    china[2] = text
    china[3] = "audio/hub_open.wav"
    china[4] = 0
    SendVariantList(china)
end

function getDigit(value, digitPlace)
    return tonumber(tostring(value):sub(digitPlace, digitPlace))
end

local function SendWebhook(url, data)
    MakeRequest(url,"POST",{["Content-Type"] = "application/json"},data)
end

local function GetUsernameFromDialog(dialog)
    local cleanedDialog = dialog:gsub("`.", "")

    local username = cleanedDialog:match("add_label_with_icon|big|([^|%(]*)")

    if username then
        username = username:match("^%s*(.-)%s*$")
    end

    return username or "Unknown User"
end

function ANGKA_0(str)
    local cleanedStr = str:gsub("10", "0"):gsub("11", "1")
    return cleanedStr
end

function cty(id,id2,amount)
    for _, inv in pairs(GetInventory()) do
        if inv.id == id then
            if inv.amount < amount then
                SendPacketRaw(false, { type = 10, value = id2})
            end 
        end 
    end 
end

local function onspamm()
    Sleep(450)
    SendPacket(2, "action|input\n|text|/setspam " .. textspam)
end

local function SortItems()
    local function compare(a, b)
        if Config.SortAscending then
            return a[2] < b[2]
        else
            return a[2] > b[2]
        end
    end
    local items = {}
    for i = 1, #Config.ItemNames do
        table.insert(items, {Config.ItemNames[i], Config.ItemCounts[i]})
    end
    table.sort(items, compare)
    
    Config.ItemNames = {}
    Config.ItemCounts = {}
    for _, item in ipairs(items) do
        table.insert(Config.ItemNames, item[1])
        table.insert(Config.ItemCounts, item[2])
    end
end

local function Reports() -- somewhat credits to asleepdreams staff helper reports menu cuz it looked so sexy so i used some stuff :3
    local dialog = [[
add_label_with_icon|big|`oRecent Reports|left|2480|
add_spacer|small|
add_textbox|`9Click On A Report to Warp to The User (`4If They Are Online)`9!|
add_spacer|small|
]]

    local reportTracker = {}
    local hasReports = false

    for _, report in ipairs(Config.RecentReports) do
        local reportKey = report.Name .. "::" .. report.Text
        if reportTracker[reportKey] then
            reportTracker[reportKey].count = reportTracker[reportKey].count + 1
        else
            reportTracker[reportKey] = {report = report, count = 1}
        end
        hasReports = true
    end

    if hasReports then
        for _, data in pairs(reportTracker) do
            local report = data.report
            local countNote = data.count > 1 and " `4(Reported " .. data.count .. " times)" or ""
            dialog = dialog .. [[
add_textbox|]] .. report.Name .. [[`o has reported in `2]] .. report.World .. [[:`5 ]] .. report.Text .. countNote .. [[|
add_button|report_]] .. report.Name .. [[|Warp to User|NOFLAGS|0|
add_spacer|small|
]]
        end
        dialog = dialog .. [[
add_button|clearreports|`4Clear All Reports|NOFLAGS|0|
add_spacer|small|
]]
    else
        dialog = dialog .. [[
add_textbox|`oNo reports yet.|
]]
    end

    dialog = dialog .. [[
add_spacer|small|
end_dialog|hsj|Close|
add_quick_exit||
]]

    CreateDialog(dialog)
end

function CreateDialog(text)
    SendVariantList({[0] = "OnDialogRequest", [1] = text })
end

local function GetItem(id)
    inv = GetInventory()
    if inv[id] ~= nil then
        return inv[id].amount
    end
    return 0
end

local function CleanName(InputName)
    return InputName:gsub("`.", ""):gsub(" %b()", ""):gsub("@", ""):gsub("Dr.", ""):gsub("%[MAX%]", ""):gsub("%[BOOST%]", ""):gsub("%[ELITE%]", ""):gsub("of Legend ", ""):gsub("(%d+)", ""):gsub("^@", ""):gsub("%s*%(%s*%)", ""):gsub("%s*$", "")
end

local function SortItems()
    local function compare(a, b)
        if Config.SortAscending then
            return a[2] < b[2]
        else
            return a[2] > b[2]
        end
    end
    local items = {}
    for i = 1, #Config.ItemNames do
        table.insert(items, {Config.ItemNames[i], Config.ItemCounts[i]})
    end
    table.sort(items, compare)
    
    Config.ItemNames = {}
    Config.ItemCounts = {}
    for _, item in ipairs(items) do
        table.insert(Config.ItemNames, item[1])
        table.insert(Config.ItemCounts, item[2])
    end
end

local function updatebar()
    local dialog = [[
add_label_with_icon|big|`cAsh `bProxy|left|11550|
add_textbox|`bProxy Version `0: `2V.13.0|
add_smalltext|`b/update `0(`9Open This Dialog`0)|
add_spacer|small|
add_label_with_icon|small|`2V.0.13.0|left|834|
add_textbox|`2Update Logs `0=|
add_smalltext|`b- `9Added `#/blacklist`0, `4Blacklist `9Player System`0.|
add_smalltext|`b- `9Added `9Fast Take items in Display Block`0, `9Try It`4!|
add_textbox|`4Bug Fixes `0=|
add_smalltext|`b- `9Forgot to Add Calculator Logs in Logs Menu`0.|
add_smalltext|`b- `9Fixed SC will crash if no number inputed and clicked add in calculator`0.|
add_smalltext|`b- `9If Hotkey Button is pressed, will eat Champ even the hotkey command is off`0.|
add_textbox|`b-|
add_spacer|small|
add_spacer|small|
add_smalltext|`2GO CHECK IT OUT!|
add_spacer|small|
add_button|menuu|`bCommand/Menu Bar||
end_dialog|hsj|Close|
]]
    CreateDialog(dialog)
end
updatebar()

local function telephone()
    local dialog = [[
add_label_with_icon|big|`bTelephone `9Commands`0 :|left|3898
add_spacer|small|
add_smalltext|`b/cv `b- `9Wrench `bTelephone `9to Change `cDL|
add_smalltext|`b/buybgl `b- `9Wrench `bTelephone `9to Buy `eBGL|
add_smalltext|`b/buydl `b- `9Wrench `bTelephone `9to Buy `cDL|
add_smalltext|`b/buychamp `b- `9Wrench `bTelephone `9to Buy `2Champagne|
add_spacer|small|
add_button|Back??|Back||
end_dialog|hsj|Close|
]]
    CreateDialog(dialog)
end
local function wrenchlist()
    local dialog = [[
add_label_with_icon|big|`4Wrench `9Commands`0 :|left|32
add_spacer|small|
add_smalltext|`b/wrp `b- `9Wrench `8Pull|
add_smalltext|`b/wrk `b- `9Wrench `5Kick|
add_smalltext|`b/wrb `b- `9Wrench `4Ban|
add_spacer|small|
add_button|Back??|Back||
end_dialog|hsj|Close|
]]
    CreateDialog(dialog)
end

local function calculator()
    local dialog = [[
add_label_with_icon|big|`bCalculator|left|10568|
add_spacer|small|
add_button|calclog|`9History|
add_spacer|small|
add_text_input|num1|`9Input First Number:||10|
add_text_input|num2|`9Input Second Number:||10|
add_spacer|small|
add_button|add|`9Add (+)|noflags|0|0|
add_button|substract|`9Substract (-)|noflags|0|0|
add_button|multiply|`9Multiply (*)|noflags|0|0|
add_button|divide|`9Divide (/)|noflags|0|0|
add_spacer|small|
add_quick_exit||
add_button|Back??|Back||
end_dialog|hsj|Close|
]]
    CreateDialog(dialog)
end

local function calculator2()
    local dialog = [[
add_label_with_icon|big|`bCalculator|left|10568|
add_spacer|small|
add_text_input|num1|`9Input First Number:||10|
add_text_input|num2|`9Input Second Number:||10|
add_smalltext|`4]]..cal1..[[ `0]]..pointss..[[ `4]]..cal2..[[ `0= `2]]..total..[[|
add_spacer|small|
add_button|add|`9Add (+)|noflags|0|0|
add_button|substract|`9Substract (-)|noflags|0|0|
add_button|multiply|`9Multiply (*)|noflags|0|0|
add_button|divide|`9Divide (/)|noflags|0|0|
add_spacer|small|
add_quick_exit||
add_button|Back??|Back||
end_dialog|hsj|Close|
]]
    CreateDialog(dialog)
end

local function tradelist()
    local dialog = [[
add_label_with_icon|big|`qTrade `9Commands`0 :|left|242
add_spacer|small|
add_smalltext|`b/td `9(`4Amount`9) `b- `9Put Your `cDiamond Locks`9 At Trade`0.|
add_smalltext|`b/tb `9(`4Amount`9) `b- `9Put Your `eBlue Gem Locks`9 At Trade`0.|
add_smalltext|`b/tbl `9(`4Amount`9) `b- `9Put Your `bBlack Gem Locks`9 At Trade`0.|
add_spacer|small|
add_button|Back??|Back||
end_dialog|hsj|Close|
]]
    CreateDialog(dialog)
end
local function donatelist()
    local dialog = [[
add_label_with_icon|big|`eDonate `9Commands`0 :|left|1452
add_spacer|small|
add_smalltext|`b/dmode `b- `9Toggle `2ON`0/`4OFF `eDonate `9Mode Wrench`0.|
add_smalltext|                  `1-`9Wrench to The Selected Box to do|
add_smalltext|                    `4(`b/pd`0, `b/pb`0, `b/pbl`4)`0.|
add_smalltext|`b/pd `9(`4Amount`9) `b- `9Donate `cDiamond Locks`0.|
add_smalltext|`b/pb `9(`4Amount`9) `b- `9Donate `eBlue Gem Locks`0.|
add_smalltext|`b/pbl `9(`4Amount`9) `b- `9Donate `bBlack Gem Locks`0.|
add_smalltext|                            `1-`9Need To Turn `2ON `b/dmode `9for|
add_smalltext|                             `4(`b/pd`0, `b/pb`0, `b/pbl`4)`0.|
add_smalltext|`b/takeall `b- `9Retrieving All Items`0.|
add_smalltext|                `1-`9Need To Turn `2ON `b/dmode`0.|
add_spacer|small|
add_button|Back??|Back||
end_dialog|hsj|Close|
]]
    CreateDialog(dialog)
end
local function sblist()
    local dialog = [[
add_label_with_icon|big|`eSB `9Commands`0 :|left|2480
add_spacer|small|
add_smalltext|`b/sblog `b- `eSB `9LOG)|
add_smalltext|`b/copy `b- `9Copy Text `0(`4Auto Turn ON`0)|
add_smalltext|`b/count `0(`4amount`0) `b- `9Set How Many `eSB|
add_smalltext|`b/1h `b- `9+ 1 Hour SB|
add_smalltext|`b/2h `b- `9+ 2 Hour SB|
add_smalltext|`b/3h `b- `9+ 3 Hour SB|
add_smalltext|`b/csb `0(`4amount`0) `4+ `0(`4amount`0) `eSB ]|
add_smalltext|`b/wdone `0(`4world`0) `b- `9Set Done World after `eSB|
add_spacer|small|
add_smalltext|`b/start `b- `9Start `eSB|
add_smalltext|`b/stop `b- `9Stop `eSB|
add_spacer|small|
add_smalltext|`b/ads `b- `9Add World Name after Your ID|
add_smalltext|`bExample `0: `c@Omori
`c[`0BTK`c]|
add_smalltext|`b/solo `b- `9Hide/Unhide People|
add_smalltext|`b/safe `b- `9Stay in World|
add_spacer|small|
add_label_with_icon|big|`2SDB `9Commands`0 :|left|2480
add_spacer|small|
add_smalltext|`b/sdblog `b- `2SDB `9LOG|
add_smalltext|`b/sdbtime `0(`4amount`0) `b- `9Set extra Delay before `2SDB|
add_smalltext|`bExample `0: `9Normal delay is 5 Mins, so if add extra delay|
add_smalltext|`9Total of 5 Mins + Extra Delay|
add_smalltext|`b/lineall `b- `9Set All 3 `2SDB `9Text Line|
add_smalltext|`b/sdbstart `0(`4amount`0) `b- `9Start SDB|
add_spacer|small|
add_button|Back??|Back||
end_dialog|hsj|Close|
]]
    CreateDialog(dialog)
end
local function gamblinglist()
    local dialog = [[
add_label_with_icon|big|`4Gambling `9Commands`0 :|left|758
add_spacer|small|
add_smalltext|`b/shorter `b- `9Toggle `2ON`0/`4OFF `eShort Wheel `9Text`0|
add_smalltext|`b/reme `b- `9Toggle `2ON`0/`4OFF `eREME `9Mode`0|
add_smalltext|`b/qeme `b- `9Toggle `2ON`0/`4OFF `#QEME `9Mode`0|
add_smalltext|`b/leme `b- `9Toggle `2ON`0/`4OFF `cLEME `9Mode`0|
add_spacer|small|
add_button|Back??|Back||
end_dialog|hsj|Close|
]]
    CreateDialog(dialog)
end
local function commandftr()
    local dialog = [[
add_label_with_icon|big|`tHelpful `9Commands`0 :|left|5770
add_spacer|small||
add_spacer|small|
add_smalltext|`b/blacklist `b- `4Blacklist `9Player System`0.|
add_smalltext|`b/hotkey `b- `2Enable `9Hotkey Button|
add_smalltext|   `2Current Hotkeys =|
add_smalltext|      `9Eat `2Champagne `0= `4F7|     
add_spacer|small|
add_smalltext|`b/calcu (number x/+/-/: number) `b- `9Calculate with cmd`0.|
add_smalltext|`b/calculator `b- `bCalculator `9Menu`0.|
add_spacer|small|
add_smalltext|`b/antipickup `b- `4Anti Pick Up `9Items`0.|
add_smalltext|`b/autorecycle `b- `9Fast Recycle same like Fast Drop`0, `9Choose item and Press Recycle`0.|
add_smalltext|`b/quickstorage `b- `9Fast Withdraw/Deposit Max Amount in `wStorage Box`0.|
add_smalltext|`b/relog `b- `9ReConnect Command`0.|
add_smalltext|`b/exit `b- `2Exit Command`0.|
add_smalltext|`b/res `b- `2Respawnd Command`0.
add_smalltext|`b/rnick `b- `9/nick to a `2R`4a`5n`8d`9o`bm `9Nick`0.|
add_smalltext|`b/rworld `b- `9Join a `2R`4a`5n`8d`9o`bm `9World`0.|
add_spacer|small|
add_smalltext|`b/antifreeze `b- `9Anti `cFreeze`0.|
add_smalltext|`b/antipull `b- `9Anti `bPull`0.|
add_smalltext|`b/automd `b- `9Auto `2Modage `0(`9Anti Balloon,Pie,Clover,Arroz,etc`0)`0.
add_spacer|small|
add_smalltext|`b/showcmd `b- `9Show `bCommand Text`0.|
add_spacer|small|
add_smalltext|`#@Mods `4Only|
add_smalltext|`b/g `b- `9Shortcut for /ghost`0.|
add_smalltext|`b/f `b- `9Shortcut for /vinvis`0.|
add_smalltext|`b/punish `0(`4nick`0) `b- `4Punish `9Menu Dialog`0.|
add_smalltext|`b/viewinv `0(`4nick`0) `b- `9Modifed View Inventory Can use Nick`0/`9UserID`0.|
add_smalltext|`b/mod `b- `9To Check `#Mods `9that Using a Nick`0.|
add_smalltext|`b/reports `b- `9To Check Recent `4Report `9from Player and Warp to them`0.|
add_smalltext|`b/recent `b- `9To Check Recent `2World `9that you Joined and Want to enter again`0.|
add_smalltext|`b/online (name) `b- `9a Very Helpful Command for Mods to Check How Many Accounts Online (BASED ON IPCHECK)`0.|
add_smalltext|`b/onlinerid (name) `b- `9Same as `#/online but (BASED ON RIDCHECK)`0.|
add_smalltext|  `4WARNING /ONLINE AND /ONLINERID MIGHT CAUSE THE GAME CRASH DUE TO BOTHAX UNSTABILITY WITH THE FUNC|
add_spacer|small|
add_smalltext|`b/wede `0(`4amount`0) `b- `9Withdraw from Bank`0.|
add_smalltext|`b/depo `0(`4amount`0) `b- `9Deposit to Bank`0.|
add_smalltext|`b/black `b- `9Make `bBlack Gem Lock`0.|
add_smalltext|`b/blue `b- `9Make `eBlue Gem Lock`0.|
add_smalltext|`b/bd `b- `9Drop `eBGL`0.|
add_smalltext|`b/dd `b- `9Drop `cDL`0.|
add_smalltext|`b/wd `b- `9Drop `9WL`0.|
add_smalltext|`b/bdl `b- `9Drop `bBLACK|
add_spacer|small|
add_spacer|small|
add_button|Back??|Back||
end_dialog|hsj|Close|
]]
    CreateDialog(dialog)
end
local function spamftr()
    local dialog = [[
add_label_with_icon|big|`bSpam `9Commands`0 :|left|1420
add_spacer|small|
add_smalltext|`b/sstext `b- `9Set `bSpam `9Text`0.|
add_smalltext|`b/spam `b- `9Toggle `2ON `4The Auto `bSpam`0.|
add_smalltext|`b/stopspam `b- `9Toggle `4OFF `9The Auto `bSpam`0.|
add_spacer|small|
add_smalltext|`b-`bAuto Set Spam Text If `4Disconnected `bor Entering a Different World`0.|
add_spacer|small|
add_button|Back??|Back||
end_dialog|hsj|Close|
]]
    CreateDialog(dialog)
end
local function menubar()
    local dialog = [[
add_label_with_icon|big|`cAsh `bProxy|left|2480|
add_textbox|		
add_textbox|`9GrowID `0: ]] .. GetLocal().name ..[[|
add_textbox|`9Date `0: `2]] .. os.date("!%a, %b/%d/%Y") .. [[|
add_textbox|`9Time `0: `2]] .. os.date("%I:%M %p") .. [[|
add_spacer|small|				
add_smalltext|`b/menu `0(`9Show This Dialog`0)|
add_spacer|small|
add_label|big|`4All Feature `0:|
add_spacer|small|
text_scaling_string|jjjjjjjjjjjjjjjjjjjjjjjjjj|
add_button_with_icon|commandftr|`9Commands|staticYellowFrame|5770||
add_button_with_icon|wrenchlist|`aWrench `9Mode|staticYellowFrame|32||
add_button_with_icon|donatelist|`eDonating `9Mode|staticYellowFrame|1452||
add_button_with_icon|tradelist|`pTrading `9Mode|staticYellowFrame|242||
add_button_with_icon|gamblinglist|`eGambling `9Mode|staticYellowFrame|758||
add_button_with_icon|spamlist|`9Auto `bSpam|staticYellowFrame|1420||
add_button_with_icon|telephone|`bTelephone|staticYellowFrame|3898||
add_button_with_icon|sblist|`eSB `9& `2SDB `9Cmds|staticYellowFrame|2480|
add_button_with_icon|alllogs|`9All `bLogs `9List|staticYellowFrame|1436|||
add_button_with_icon|texcolor|`bEmoji `0& `cColor `9List|staticYellowFrame|558|||
add_button_with_icon|modlogss|`#Mod `bLogs|staticYellowFrame|1436|||
add_button_with_icon|calculator|`bCalculator|staticYellowFrame|10568|||
text_scaling_string|jjjjjjjjjjjjjjjjjjjjjjjjjj|
add_spacer|small|
add_button_with_icon||END_LIST|noflags|0||
add_spacer|small|
end_dialog|cmdend|Cancel|
]]
    CreateDialog(dialog)
end

local function logslogs()
    local dialog = [[
add_label_with_icon|big|`9All `bLogs`0 :|left|1436
add_spacer|small|
add_textbox|`#/log `9as the `eCMD `9to This Menu|
add_spacer|small|
add_button|rsetlog|`4Reset `9All `bLogs||
add_textbox|`#/resetlog `9as the `eCMD|
add_spacer|small|
add_spacer|small|
add_button|calclog|`bCalculator `bLogs||
add_smalltext|`#/calclog `9as the `eCMD|
add_button|botlog|`4Botting `bLogs||
add_smalltext|`#/botlog `9as the `eCMD|
add_button|logtrade|`bTrade `bLogs||
add_smalltext|`#/tradelog `9as the `eCMD|
add_button|logchat|`eWorld Chat `bLogs||
add_smalltext|`#/chatlog `9as the `eCMD|
add_button|logcollect|`aCollect `bLogs||
add_smalltext|`#/collectlog `9as the `eCMD|
add_button|logdrop|`cDrop `bLogs||
add_smalltext|`#/droplog `9as the `eCMD|
add_button|logreciv|`bReceives `bLogs||
add_smalltext|`#/reclog `9as the `eCMD|
add_button|logdonet|`eDonate `bLogs||
add_smalltext|`#/donatelog `9as the `eCMD|
add_button|logfake|`4Fake `0Spin `bLogs||
add_smalltext|`#/fakelog `9as the `eCMD|
add_button|logwheel|`9All `2Spin `bLogs||
add_smalltext|`#/wheellog `9as the `eCMD|
add_button|logvanish|`4Vanished `#@Mod `bLogs||
add_smalltext|`#/vanishlog `9as the `eCMD|
add_button|logpunish|`4Punish `bLogs||
add_smalltext|`#/punishlog `9as the `eCMD|
add_button|logsb|`eSB `bLogs||
add_smalltext|`#/sblog `9as the `eCMD|
add_button|logsdb|`2SDB `bLogs||
add_smalltext|`#/sdblog `9as the `eCMD|
add_spacer|small|
add_button|Back??|Back||
end_dialog|hsj|Close|
]]
    CreateDialog(dialog)
end

local function modlogs()
    local dialog = [[
add_label_with_icon|big|`#Mod `bLogs`0 :|left|1436
add_spacer|small|
]]
    
    if modlogss then
        dialog = dialog .. "\nadd_button|enablemodlogs|`4Disable||\nadd_smalltext|`0[`#Mod `bLogs `0: `2ON`0]|\nadd_spacer|small|"
    else
        dialog = dialog .. "\nadd_button|enablemodlogs|`2Enable||\nadd_smalltext|`0[`#Mod `bLogs `0: `4OFF`0]|\nadd_spacer|small|"
    end

    dialog = dialog .. [[
add_textbox|`#/modlog `9as the `eCMD `9to This Menu|
add_spacer|small|
add_button|resetmodlogs|`4Reset `9All `bLogs||
add_spacer|small|
add_spacer|small|
add_button|banlogs|`4Ban `bLogs||
add_smalltext|`#/banlog `9as the `eCMD|
add_button|curselogs|`bCurse `bLogs||
add_smalltext|`#/curselog `9as the `eCMD|
add_button|ducttapelogs|`bDuct Tape `bLogs||
add_smalltext|`#/tapelog `9as the `eCMD|
add_button|smashlocklogs|`4Smash Lock `bLogs||
add_smalltext|`#/smashlog `9as the `eCMD|
add_button|spklogs|`5SPK `bLogs||
add_smalltext|`#/spklog `9as the `eCMD|
add_button|nukedlogs|`4Nuked `bLogs||
add_smalltext|`#/nukedlog `9as the `eCMD|
add_button|sanctionedlogs|`bSanctioned `bLogs||
add_smalltext|`#/sanclog `9as the `eCMD|
add_button|unbankeylogs|`4Unban Key `bLogs||
add_smalltext|`#/unbankeylog `9as the `eCMD|
add_button|modchatlogs|`5Modchat `bLogs||
add_smalltext|`#/modchatlog `9as the `eCMD|
add_spacer|small|
add_button|Back??|Back||
end_dialog|hsj|Close|
]]
    CreateDialog(dialog)
end

local function texmoji()
    local dialog = [[
add_label_with_icon|big|`9All `eEmoji `9Commands`0 :|left|6276
add_spacer|small|
add_button|resetemoji1|`4Back `9To `4No `bEmoji|
add_spacer|small|
add_textbox|`#/textmoji`0, `9For This Menu|
add_textbox|`#/noemoji`0, `9Reset to `4No `bEmoji|
add_spacer|small|
add_textbox|`#/setemoji`0 + `0(`4code`0),`9Example :|
add_textbox|`#/setemoji (moyai),`9Code = `0(moyai`0)|
add_spacer|small|
add_label|big|`4Codes `0:|
add_spacer|small|
add_textbox|`0(`9wl`0),(`9yes`0),(`9no`0),(`9love`0),(`9oops`0),|
add_textbox|`0(`9shy`0),(`9wink`0),(`9tongue`0),(`9agree`0),(`9sleep`0),|
add_textbox|`0(`9punch`0),(`9music`0),(`9build`0),(`9megaphone`0),(`9sigh`0),|
add_textbox|`0(`9mad`0),(`9wow`0),(`9dance`0),(`9see-no-evil`0),(`9bheart`0),|
add_textbox|`0(`9heart`0),(`9grow`0),(`9gems`0),(`9kiss`0),(`9gtoken`0),|
add_textbox|`0(`9lol`0),(`9smile`0),(`9cool`0),(`9cry`0),(`9vend`0),|
add_textbox|`0(`9bunny`0),(`9cactus`0),(`9pine`0),(`9peace`0),(`9terror`0),|
add_textbox|`0(`9troll`0),(`9evil`0),(`9fireworks`0),(`9football`0),(`9alien`0),|
add_textbox|`0(`9party`0),(`9pizza`0),(`9clap`0),(`9song`0),(`9ghost`0),|
add_textbox|`0(`9nuke`0),(`9halo`0),(`9turkey`0),(`9gift`0),(`9cake`0),|
add_textbox|`0(`9heartarrow`0),(`9lucky`0),(`9shamrock`0),(`9grin`0),(`9ill`0),|
add_textbox|`0(`9eyes`0),(`9weary`0),(`9moyai`0),(`9plead`0).|
add_spacer|small|
add_button|Back2|Back||
end_dialog|hsj|Close|
]]
    CreateDialog(dialog)
end

local function colorcmd()
    local dialog = [[
add_label_with_icon|big|`9All `cColor `9Commands`0 :|left|1156
add_spacer|small|
add_button|resetcolr1|`4Back `9To `0Default `cColor||
add_spacer|small|
add_textbox|`#/colorcmd`0, `9For This Menu|
add_textbox|`#/nocolor`0, `4Reset `cColor `9Text|
add_spacer|small|
add_textbox|`#/color`0(`4code`0),`9Example :|
add_textbox|`#/color`ee,`9Code = `ee`0(`eBlue`0)|
add_spacer|small|
add_label|big|`4Codes `0:|
add_spacer|small|
add_textbox|`b-`44 `b- `4Red|
add_textbox|`b-`@@ `b- `2Bright Red|
add_textbox|`b-`&& `b- `&Very Pale Pink|
add_textbox|`b-`pp `b- `pPink|
add_textbox|`b-`55 `b- `5Pinky Purple|
add_textbox|`b-`ww `b- `wWhite|
add_textbox|`b-`qq `b- `qDark Blue|
add_textbox|`b-`ee `b- `eBlue|
add_textbox|`b-`cc `b- `cCyan|
add_textbox|`b-`11 `b- `1Light Cyan|
add_textbox|`b-`!! `b- `!Bright Cyan|
add_textbox|`b-`88 `b- `8Orange|
add_textbox|`b-`oo `b- `oDreamSicle|
add_textbox|`b-`22 `b- `2Green|
add_textbox|`b-`^^ `b- `^Light Green|
add_textbox|`b-`rr `b- `rPale Green|
add_textbox|`b-`tt `b- `tMedium Green|
add_textbox|`b-`99 `b- `0Yellow|
add_textbox|`b-`$$ `b- `$Pale Yellow|
add_textbox|`b-`## `b- `#Bright Purple|
add_textbox|`b-`66 `b- `6Brown|
add_textbox|`b-`bb `b- `bBlack|
add_textbox|`b-`aa `b- `aDark Gray|
add_textbox|`b-`ss `b- `sMedium Gray|
add_spacer|small|
add_button|Back2|Back||
end_dialog|hsj|Close|
]]
    CreateDialog(dialog)
end

local function texcolor()
    local dialog = [[
add_label_with_icon|big|`9All Text `cColor`0 :|left|1156
add_spacer|small|
add_textbox|`1-`#/colorlist `9For This Color Bar`0.|
add_textbox|`1-`#/watermark `0(`4text`0) `9Add Watermark Before Text`0.|
add_textbox|`1-`#/nowatermark `0(`4text`0) `9No Watermark Before Text`0.|
add_textbox|`1-`#/randomemoji `9Toggle `2ON`0/`4OFF `9Random `bEmoji `9Text`0.|
add_textbox|`1-`#/randomcolor `9Toggle `2ON`0/`4OFF `9Random `cColor `9Text`0.|
add_textbox|`1-`#/emojicolor `9Toggle `2ON`0/`4OFF `9Random `bEmoji `9and `cColor `9Text`0.|
add_textbox|`1-`#/colorlist `9For This Color Bar`0.|
add_textbox|        `0(`4ALL CAN COMBINED`0).|
add_textbox|`#/nocolor`0, `4Reset `cColor `9Text|
add_textbox|`#/noemoji`0, `9Reset to `4No `bEmoji|
add_textbox|`#/noeffect`0, `4Remove `9All `bText `9Effect`0.|
add_spacer|small|
add_button|colorcmd|`cColour `2Fast `9Command||
add_button|texemoji|`bEmoji `9Text `9Command||
add_spacer|small|
add_button|randomemoji|`9Random `bEmoji||
add_button|randomcolor|`9Random `cColor||
add_button|randomboth|`9Random `bEmoji `0& `cColor||
add_spacer|small|
add_button|noeffect|`4Remove `9All `bText `9Effect||
add_button|noemojicolor|`4Remove Random `bEmoji `0& `cColor||
add_button|resetcolor|`4Back `9To `0Default `cColor||
add_button|resetemoji1|`4Back `9To `4No `bEmoji|
add_spacer|small|
text_scaling_string|jjjjjjjjjjjjjjjjjjjjjjjjjj|
add_button_with_icon|redcolor|`4Red|staticframe|558|||
add_button_with_icon|brightred|`@Bright Red|staticframe|2496|||
add_button_with_icon|verypalepink|`&Very Pale Pink|staticframe|2496|||
add_button_with_icon|pink|`pPink|staticframe|2496|||
add_button_with_icon|pinkypurple|`5Pinky Purple|staticframe|570||
add_button_with_icon|white|`wWhite|staticframe|1156||||
add_button_with_icon|darkblue|`qDark Blue|staticframe|4944|||
add_button_with_icon|blue|`eBlue|staticframe|568|||
add_button_with_icon|cyan|`cCyan|staticframe|2506|||
add_button_with_icon|lightcyan|`1Light Cyan|staticframe|2504|||
add_button_with_icon|brightcyan|`!Bright Cyan|staticframe|2504|||
add_button_with_icon|orange|`8Orange|staticframe|560|||
add_button_with_icon|dreamsicle|`oDreamSicle|staticframe|2498|||
add_button_with_icon|green|`2Green|staticframe|564|||
add_button_with_icon|lightgreen|`^Light Green|staticframe|2498|||
add_button_with_icon|palegreen|`rPale Green|staticframe|4942|||
add_button_with_icon|mediumgreen|`tMedium Green|staticframe|564|||
add_button_with_icon|yellow|`9Yellow|staticframe|562|||
add_button_with_icon|paleyellow|`$Pale Tellow|staticframe|2500|||
add_button_with_icon|brightpurple|`#Bright Purple|staticframe|570|||
add_button_with_icon|brown|`6Brown|staticframe|1744|||
add_button_with_icon|black|`bBlack|staticframe|1158|||
add_button_with_icon|darkgrey|`aDark Grey|staticframe|8238|||
add_button_with_icon|mediumgray|`sMedium Grey|staticframe|556|||
text_scaling_string|jjjjjjjjjjjjjjjjjjjjjjjjjj|
add_button_with_icon||END_LIST|noflags|0||
add_button|Back??|Back||
end_dialog|hsj|Close|
]]
    CreateDialog(dialog)
end

local function logcollect()
    local dialog = [[
add_label_with_icon|big|`aCollect `bLogs`0 :|left|1436
add_spacer|small|
add_button|Reset1|`4Reset Logs||
add_spacer|small|
]]

    for i, v in ipairs(collectlog) do
        dialog = dialog .. "\nadd_smalltext|" .. v .. "|"
    end

    dialog = dialog .. [[   
add_spacer|small|
add_spacer|small|
add_button|Back1|Back||
end_dialog|hsj|Close|
]]
    CreateDialog(dialog)
end

local function blacklist()
    local dialog = [[
add_label_with_icon|big|`bBlacklist`0 :|left|1436
add_spacer|small|
add_text_input|putid|`9ID:||10|
add_spacer|small|
add_button|blascklist|`4Blacklist|
add_button|whistelist|`9Whitelist|
add_spacer|small|
add_button|clearblacklist|`9Clear Blacklist|
add_spacer|small|
]]
    local BlacklistedUserIDs = FileRead("BlacklistedUserIDS.txt")
    if BlacklistedUserIDs and #BlacklistedUserIDs > 0 then
        for _, id in ipairs(BlacklistedUserIDs) do
            dialog = dialog .. "\nadd_textbox|`b" .. id .. "|\nadd_button|whistelist".. id .."|`wWhitelist|"
        end
    else
        dialog = dialog .. "\nadd_smalltext|`4No blacklisted UserIDs found.|"
    end

    dialog = dialog .. [[   
add_spacer|small|
end_dialog|hsj|Close|
]]
    CreateDialog(dialog)
end

local function logcalc()
    local dialog = [[
add_label_with_icon|big|`bCalculator `bLogs`0 :|left|1436
add_spacer|small|
add_button|Resetcalc|`4Reset Logs||
add_spacer|small|
]]

    for i, v in ipairs(calclog) do
        dialog = dialog .. "\nadd_smalltext|" .. v .. "|"
    end

    dialog = dialog .. [[   
add_spacer|small|
add_spacer|small|
add_button|calculator|`bCalculator||
add_button|Back1|Back||
end_dialog|hsj|Close|
]]
    CreateDialog(dialog)
end

local function logbot()
    local dialog = [[
add_label_with_icon|big|`4Botting `bLogs`0 :|left|1436
add_spacer|small|
add_smalltext|`b/botlog `0(`9Open This Dialog`0)|
add_button|Resetbot|`4Reset Logs||
add_spacer|small|
]]

    for i, v in ipairs(botlog) do
        dialog = dialog .. v
    end

    dialog = dialog .. [[
add_spacer|small|
add_spacer|small|
add_button|Back1|Back||
end_dialog|hsj|Close|
]]
    CreateDialog(dialog)
end

local function logbans()
    local dialog = [[
add_label_with_icon|big|`4Ban `bLogs`0 :|left|1436
add_spacer|small|
add_smalltext|`b/banlog `0(`9Open This Dialog`0)|
add_button|Resetban|`4Reset Logs||
add_spacer|small|
]]

    for i, v in ipairs(modss.bans) do
        dialog = dialog .. "\nadd_smalltext|" .. v .. "|"
    end

    dialog = dialog .. [[
add_spacer|small|
add_spacer|small|
add_button|Backmod|Back||
end_dialog|hsj|Close|
]]
    CreateDialog(dialog)
end

local function logcurse()
    local dialog = [[
add_label_with_icon|big|`bCurse `bLogs`0 :|left|1436
add_spacer|small|
add_smalltext|`b/curselog `0(`9Open This Dialog`0)|
add_button|Resetcurse|`4Reset Logs||
add_spacer|small|
]]

    for i, v in ipairs(modss.curses) do
        dialog = dialog .. "\nadd_smalltext|" .. v .. "|"
    end

    dialog = dialog .. [[
add_spacer|small|
add_spacer|small|
add_button|Backmod|Back||
end_dialog|hsj|Close|
]]
    CreateDialog(dialog)
end

local function logunbankey()
    local dialog = [[
add_label_with_icon|big|`0Unban Key `bLogs`0 :|left|1436
add_spacer|small|
add_smalltext|`b/unbankeylog `0(`9Open This Dialog`0)|
add_button|Resetunbankey|`4Reset Logs||
add_spacer|small|
]]

    for i, v in ipairs(modss.unbankey) do
        dialog = dialog .. "\nadd_smalltext|" .. v .. "|"
    end

    dialog = dialog .. [[
add_spacer|small|
add_spacer|small|
add_button|Backmod|Back||
end_dialog|hsj|Close|
]]
    CreateDialog(dialog)
end

local function logmodchat()
    local dialog = [[
add_label_with_icon|big|`5Modchat `bLogs`0 :|left|1436
add_spacer|small|
add_smalltext|`b/modchatlog `0(`9Open This Dialog`0)|
add_button|Resetmodchat|`4Reset Logs||
add_spacer|small|
]]

    for i, v in ipairs(modss.modchats) do
        dialog = dialog .. "\nadd_smalltext|" .. v .. "|"
    end

    dialog = dialog .. [[
add_spacer|small|
add_spacer|small|
add_button|Backmod|Back||
end_dialog|hsj|Close|
]]
    CreateDialog(dialog)
end

local function logducttape()
    local dialog = [[
add_label_with_icon|big|`bDuct Tape `bLogs`0 :|left|1436
add_spacer|small|
add_smalltext|`b/ducttapelog `0(`9Open This Dialog`0)|
add_button|Resetducttape|`4Reset Logs||
add_spacer|small|
]]

    for i, v in ipairs(modss.ductTapes) do
        dialog = dialog .. "\nadd_smalltext|" .. v .. "|"
    end

    dialog = dialog .. [[
add_spacer|small|
add_spacer|small|
add_button|Backmod|Back||
end_dialog|hsj|Close|
]]
    CreateDialog(dialog)
end

local function logspk()
    local dialog = [[
add_label_with_icon|big|`4SPK `bLogs`0 :|left|1436
add_spacer|small|
add_smalltext|`b/spklog `0(`9Open This Dialog`0)|
add_button|Resetspk|`4Reset Logs||
add_spacer|small|
]]

    for i, v in ipairs(modss.spks) do
        dialog = dialog .. "\nadd_smalltext|" .. v .. "|"
    end

    dialog = dialog .. [[
add_spacer|small|
add_spacer|small|
add_button|Backmod|Back||
end_dialog|hsj|Close|
]]
    CreateDialog(dialog)
end

local function lognuked()
    local dialog = [[
add_label_with_icon|big|`4Nuked `bLogs`0 :|left|1436
add_spacer|small|
add_smalltext|`b/nukedlog `0(`9Open This Dialog`0)|
add_button|Resetnuked|`4Reset Logs||
add_spacer|small|
]]

    for i, v in ipairs(modss.nukeds) do
        dialog = dialog .. "\nadd_smalltext|" .. v .. "|"
    end

    dialog = dialog .. [[
add_spacer|small|
add_spacer|small|
add_button|Backmod|Back||
end_dialog|hsj|Close|
]]
    CreateDialog(dialog)
end

local function logsmashlock()
    local dialog = [[
add_label_with_icon|big|`bSmash Lock `bLogs`0 :|left|1436
add_spacer|small|
add_smalltext|`b/smashlog `0(`9Open This Dialog`0)|
add_button|Resetsmashlock|`4Reset Logs||
add_spacer|small|
]]

    for i, v in ipairs(modss.smashLocks) do
        dialog = dialog .. "\nadd_smalltext|" .. v .. "|"
    end

    dialog = dialog .. [[
add_spacer|small|
add_spacer|small|
add_button|Backmod|Back||
end_dialog|hsj|Close|
]]
    CreateDialog(dialog)
end

local function logsanc()
    local dialog = [[
add_label_with_icon|big|`bSanctioned `bLogs`0 :|left|1436
add_spacer|small|
add_smalltext|`b/sanclog `0(`9Open This Dialog`0)|
add_button|Resetsanc|`4Reset Logs||
add_spacer|small|
]]

    for i, v in ipairs(modss.sanctioneds) do
        dialog = dialog .. "\nadd_smalltext|" .. v .. "|"
    end

    dialog = dialog .. [[
add_spacer|small|
add_spacer|small|
add_button|Backmod|Back||
end_dialog|hsj|Close|
]]
    CreateDialog(dialog)
end

local function logdrop()
    local dialog = [[
add_label_with_icon|big|`cDrop `bLogs`0 :|left|1436
add_spacer|small|
add_button|Reset2|`4Reset Logs||
add_spacer|small|
]]

    for i, v in ipairs(droplog) do
        dialog = dialog .. "\nadd_smalltext|" .. v .. "|"
    end

    dialog = dialog .. [[
add_spacer|small|
add_spacer|small|
add_button|Back1|Back||
end_dialog|hsj|Close|
]]
    CreateDialog(dialog)
end

local function logreciv()
    local dialog = [[
add_label_with_icon|big|`bReceives `bLogs`0 :|left|1436
add_spacer|small|
add_button|Reset9|`4Reset Logs||
add_spacer|small|
]]

    for i, v in ipairs(recivlog) do
        dialog = dialog .. "\nadd_smalltext|" .. v .. "|"
    end

    dialog = dialog .. [[
add_spacer|small|
add_spacer|small|
add_button|Back1|Back||
end_dialog|hsj|Close|
]]
    CreateDialog(dialog)
end

local function logchat()
    local dialog = [[
add_label_with_icon|big|`9World `eChat `bLogs`0 :|left|1436
add_spacer|small|
add_button|Resetchat|`4Reset Logs||
add_textbox|`#/turnchat `9to `2Enable`0/`4Disable`0.|
add_spacer|small|
]]
    
    if chatlogs then
        dialog = dialog .. "\nadd_button|enablechat|`4Disable||\nadd_smalltext|`0[`#World Chat Logs `0: `2ON`0]|\nadd_spacer|small|"
    else
        dialog = dialog .. "\nadd_button|enablechat|`2Enable||\nadd_smalltext|`0[`#World Chat Logs `0: `4OFF`0]|\nadd_spacer|small|"
    end

    for i, v in ipairs(chatlog) do
        dialog = dialog .. "\nadd_smalltext|" .. v .. "|"
    end

    dialog = dialog .. [[
add_spacer|small|
add_spacer|small|
add_button|Back1|Back||
end_dialog|hsj|Close|
]]
    CreateDialog(dialog)
end

local function logtrade()
    local dialog = [[
add_label_with_icon|big|`bTrade `bLogs`0 :|left|1436
add_spacer|small|
add_button|Resettradelog|`4Reset Logs||
add_textbox|`#/turntrade `9to `2Enable`0/`4Disable`0.|
add_spacer|small|
]]
    
    if tradelogs then
        dialog = dialog .. "\nadd_button|enabletrade|`4Disable||\nadd_smalltext|`0[`bTrade Logs `0: `2ON`0]|\nadd_spacer|small|"
    else
        dialog = dialog .. "\nadd_button|enabletrade|`2Enable||\nadd_smalltext|`0[`bTrade Logs `0: `4OFF`0]|\nadd_spacer|small|"
    end

    for i, v in ipairs(tradelog) do
        dialog = dialog .. "\nadd_smalltext|" .. v .. "|"
    end

    dialog = dialog .. [[
add_spacer|small|
add_spacer|small|
add_button|Back1|Back||
end_dialog|hsj|Close|
]]
    CreateDialog(dialog)
end

local function logdonet()
    local dialog = [[
add_label_with_icon|big|`9World `eDonate `bLogs`0 :|left|1436
add_spacer|small|
add_button|Reset4|`4Reset Logs||
add_textbox|`eDonation`b Logs`0.|
add_spacer|small|
]]
    
    if turndonate then
        dialog = dialog .. "\nadd_smalltext|`0[`#World Donate Logs `0: `2ON`0]|\nadd_spacer|small|"
    else
        dialog = dialog .. "\nadd_smalltext|`0[`#World Donate Logs `0: `4OFF`0]|\nadd_spacer|small|"
    end

    for i, v in ipairs(donetlog) do
        dialog = dialog .. "\nadd_smalltext|" .. v .. "|"
    end

    dialog = dialog .. [[
add_spacer|small|
add_spacer|small|
add_button|Back1|Back||
end_dialog|hsj|Close|
]]
    CreateDialog(dialog)
end

local avatarURL = "https://cdn.discordapp.com/attachments/1278340790921199639/1314051975339442246/IMG_3299.jpg?ex=6753af44&is=67525dc4&hm=74318919e4337213fbbf2abb01b498a5522cadf84416c39b717f1bd20a84bebb&"  -- Replace with the URL of your avatar image
local usernamewebhok = "China's Vanished Mod Logs"  -- Replace with your desired username
local usernamewebhok1 = "China's Typer Logs"  -- Replace with your desired username


local function logvanish()
    local dialog = [[
add_label_with_icon|big|`4Vanished `#@Mod `bLogs`0 :|left|1436
add_spacer|small|
add_button|Reset7|`4Reset Logs||
add_spacer|small|
]]

    if vanishmod then
        dialog = dialog .. "\nadd_smalltext|`0[`#Vanish Mod Logs `0: `2ON`0]|\nadd_spacer|small|"
    else
        dialog = dialog .. "\nadd_smalltext|`0[`#Vanish Mod Logs `0: `4OFF`0]|\nadd_spacer|small|"
    end

    for i, v in ipairs(vanishlog) do
        dialog = dialog .. "\nadd_smalltext|" .. v .. "|"
    end

    dialog = dialog .. [[
add_spacer|small|
add_spacer|small|
add_button|Back1|Back||
end_dialog|hsj|Close|
]]
    CreateDialog(dialog)
end

local function Inventory(searchResult)
    local dialog = [[
add_label_with_icon|big|`9]] .. Config.UserName .. [['s Inventory|left|9412|
add_spacer|small|
add_button|sort_high_to_low|Highest to Lowest|NOFLAGS|0|
add_button|sort_low_to_high|Lowest to Highest|NOFLAGS|0|
add_spacer|small|
add_textbox|Blue Gem Locks in Bank : `9]]..bankk..[[`0.|
add_textbox|Blue Gem Locks in Backpack : `9]]..localbgl..[[`0.|
add_textbox|Black Gem Locks in Backpack : `9]]..localblgl..[[`0.|
add_textbox|Total BGL Networth : `9]]..totalworth..[[`0.|
add_button|sendbgl|Send to Chat|
add_button|sendblgl1|Send Details to Chat|
add_spacer|small|
add_text_input|InventoryTargetItem|||32|
add_spacer|small|
add_button|inventory_locate|Search|NOFLAGS|0|
add_spacer|small|
]]
    if searchResult then
        dialog = dialog .. string.format("add_textbox|Search Result: %s|\nadd_spacer|small|\n", searchResult)
    end

    dialog = dialog .. string.format("add_textbox|Page (%d of %d)|\nadd_spacer|small|\nadd_textbox|`9Inventory:|\n", Config.CurrentPage, math.ceil(#Config.ItemNames / Config.ItemsPerPage))

    local startIndex = (Config.CurrentPage - 1) * Config.ItemsPerPage + 1
    local endIndex = math.min(startIndex + Config.ItemsPerPage - 1, #Config.ItemNames)

    for i = startIndex, endIndex do
        dialog = dialog .. string.format("add_textbox|%s -`9 %d|\n", Config.ItemNames[i], Config.ItemCounts[i])
    end

    dialog = dialog .. [[
add_spacer|small|
add_textbox|Total Items: ]] .. Config.TotalItems .. [[|
add_spacer|small|
]]

    if Config.CurrentPage > 1 then
        dialog = dialog .. [[
add_button|prev|Previous Page|NOFLAGS|0|
]]
    else
        dialog = dialog .. [[
add_textbox|`4No Previous Page|
]]
    end

    if endIndex < #Config.ItemNames then
        dialog = dialog .. [[
add_button|next|Next Page|NOFLAGS|0|
]]
    else
        dialog = dialog .. [[
add_textbox|`4No Next Page|
]]
    end

    dialog = dialog .. [[
add_spacer|small|
add_spacer|small|
end_dialog|hsj|Close|
add_quick_exit||
]]

    CreateDialog(dialog)
end

local function logpunish()
    local dialog = [[
add_label_with_icon|big|`4Punish `bLogs`0 :|left|1436
add_spacer|small|
add_button|puunishreset|`4Reset Logs||
add_spacer|small|
]]

    for i, v in ipairs(punishlog) do
        local reasonb = reasons[i]
        dialog = dialog .. "\nadd_smalltext|" .. v .. "|\nadd_smalltext|                   `9Reason `0= `b".. reasonb .."|"
    end

    dialog = dialog .. [[
add_spacer|small|
add_spacer|small|
add_button|Back1|Back||
end_dialog|hsj|Close|
]]
    CreateDialog(dialog)
end

local function logwheel()
    local dialog = [[
add_label_with_icon|big|`2All `9Spin `bLogs`0 :|left|1436
add_spacer|small|
add_button|Reset6|`4Reset Logs||
add_spacer|small|
]]

    for i, v in ipairs(wheellog) do
        dialog = dialog .. "\nadd_smalltext|" .. v .. "|"
    end

    dialog = dialog .. [[
add_spacer|small|
add_spacer|small|
add_button|Back1|Back||
end_dialog|hsj|Close|
]]
    CreateDialog(dialog)
end

local function logfake()
    local dialog = [[
add_label_with_icon|big|`4Fake `9Spin `bLogs`0 :|left|1436
add_spacer|small|
add_button|Reset5|`4Reset Logs||
add_spacer|small|
]]

    for i, v in ipairs(fakelog) do
        dialog = dialog .. "\nadd_smalltext|" .. v .. "|"
    end

    dialog = dialog .. [[
add_spacer|small|
add_spacer|small|
add_button|Back1|Back||
end_dialog|hsj|Close|
]]
    CreateDialog(dialog)
end

local function InputDetector(Keys)
    if IsKeySelecting then
        for KeyName, KeyCode in pairs(KeyCodes) do
            if KeyCode == Keys then
                KeybindStr = KeyName
                Key = KeyCode
                break
            end
        end
        IsKeySelecting = false
    elseif Keys == Key then
        if autoeatchamp then
            Use(-630, 0, 0)
        end
    end
end
AddHook("OnInput", "Input Detector", InputDetector)

local function RawPacket(pkt)
    if pkt.type == 11 and antipickup then
        return true
    end
end
AddHook("onsendpacketraw", "Raw Packet Catcher", RawPacket)


local function Blocker(pkt)
	if pkt.type == 20 then
		if pkt.y < 20 and GetLocal() ~= nil and pkt.netid == GetLocal().netid then
			if antifreeze then
				return true
			end
		end
	end

    if pkt.type == 14 and pkt.padding4 ~= 0 and pkt.netid == -1 and GetLocal() ~= nil and pkt.snetid == GetLocal().netid then
        table.insert(droplog, "`0[`#" .. os.date("%X") .. "`0] `9You dropped `4" .. math.floor(pkt.padding4) .. " `b" .. GetItemInfo(pkt.value).name .. " `9in `2" .. GetWorld().name)
    end
end
AddHook("onprocesstankupdatepacket", "Pick-up / Freeze Blocker", Blocker)
AddHook("onvariant","var",function(var)
    if var[0]:find("OnDialogRequest") then
        if var[1]:find("Blue Gem Locks in the Bank:") then
            totalworth = 0 
            local totalwort = 0
            Config.UserName = GetUsernameFromDialog(var[1])
            
            bankk  = var[1]:match("Blue Gem Locks in the Bank: `$(%d+)")
            totalworth = totalworth + bankk
            Config.ItemNames = {}
            Config.ItemCounts = {}

            if var[1]:find("add_button_with_icon||`$Blue Gem Lock``|staticframe|%d+|(%d+)") then
                localbgl = var[1]:match("add_button_with_icon||`$Blue Gem Lock``|staticframe|%d+|(%d+)")
                totalworth = totalworth + localbgl
            else
                localbgl = 0
            end

            if var[1]:find("add_button_with_icon||`$Black Gem Lock``|staticframe|%d+|(%d+)") then
                localblgl = var[1]:match("add_button_with_icon||`$Black Gem Lock``|staticframe|%d+|(%d+)")
                totalwort = localblgl * 100
                totalworth = totalworth + totalwort
            else
                localblgl = 0
            end

            for itemName, itemCount in var[1]:gmatch("add_button_with_icon||%`$([^`]*)``|staticframe|%d+|(%d+)") do
                if itemName ~= "Wrench" and itemName ~= "Fist" then
                    table.insert(Config.ItemNames, itemName)
                    table.insert(Config.ItemCounts, tonumber(itemCount))
                end
            end
    
            Config.TotalItems = #Config.ItemNames
    
            Config.CurrentPage = 1
            Inventory()
            return true
        end

        if var[1]:find("end_dialog|profileinfo") and var[1]:find("Fake auto%-ban") then
            local UserID = var[1]:match("%- #(%d+)")
            local NewDialoga = var[1]:gsub("\nadd_spacer|small|\nadd_label|small|Account notes", "\nadd_spacer|small|\nadd_label_with_icon_button|small|`o<-- Punish|left|278|punish"..UserID.."|\nadd_label|small|Account notes")
            
            CreateDialog(NewDialoga)
            return true
        end

        if var[1]:find("end_dialog|popup") and var[1]:find("Add as friend") then
            local playerra = var[1]:gsub("`.", ""):lower()
            local playerba = playerra:gsub("dr.", "")
            local UserIDd = CleanName(var[1]:match("add_label_with_icon|big|(%g+)"))
            local NewDialog = var[1]:gsub("\nadd_spacer|small|\nadd_button|trade|`wTrade``|0|0|", "\nadd_spacer|small|\nadd_button|b" .. tostring(GetPlayerFromNetID(var[1]:match("netID|(%d+)")).userid) .. "|`bBlacklist & Ban``|0|0|\nadd_button|pungish"..UserIDd.."|`4Punish|0|0|\nadd_button|secban"..UserIDd.."|`bSecure Ban|0|0|\nadd_button|secsanc"..UserIDd.."|`tSecure Sanc|0|0|\nadd_button|trade|`wTrade``|0|0|")
            
            CreateDialog(NewDialog)
            return true
        end

        if var[1]:find("end_dialog|social") and var[1]:find("`wSocial Portal````") then
            local NewDialogg = var[1]:gsub("\nadd_button|friendlist|`wShow Friends``|noflags|0|0|", "\nadd_spacer|small|\nadd_button|socialmenu|`2Command List``|noflags|0|0|\nadd_button|socialupdate|`2Update List``|noflags|0|0|\nadd_button|socialrecent|`bRecent Worlds``|noflags|0|0|\nadd_button|friendlist|`wShow Friends``|noflags|0|0|")
            
            CreateDialog(NewDialogg)
            return true
        end
    end

    if var[0]:find("OnConsoleMessage") then
        if var[1]:find("DateLastLogin:") then
            if Config.PunishMenu then
                Config.PunishMenu = false
                local Nick = var[1]:match("Name: (%g+)"):gsub(",", "")
                if not Nick then
                    Nick = ""
                end
                local status
                if var[1]:find("Online now in ") then
                    status = "`2ON `0:"
                else
                    status = "`4OFF `0:"
                end
                local Usernamea = var[1]:match("Logon: (%g+)")
                local userida = var[1]:match(Usernamea.." %(#(%d+)")
                local hours = var[1]:match("Hrs: (%g+)")
                local worldaa = var[1]:match("Online now in (%g+)")
                local dialog = [[
add_label|small|`0Editing ]]..Usernamea..[[ (Nick: ]]..Nick..[[`0) - #]]..userida..[[|left|278|
add_spacer|small|
add_label|small|]]..status..[[ `5]]..Usernamea..[[ `0#]]..userida..[[ `oHours: ]]..hours..[[|left|
add_spacer|small|
add_label_with_icon_button|small|`o<-- Profile|left|658|profile]]..userida..[[|
add_spacer|small|
add_textbox|`oPunish Player Option :|
add_text_input|days|`oDays:|0|3|
add_text_input|hours|`oHours:|0|3|
add_text_input|minutes|`oMinutes:|0|3|
add_text_input|reason|`oReason:||60|
add_spacer|small|
text_scaling_string|jjjjjjjjjjjjjjjjjjjjjjjjjj|
add_button_with_icon|pban1]]..Usernamea..[[|`4Ban|staticYellowFrame|732|
add_button_with_icon|pcurse1]]..Usernamea..[[|`bCurse|staticYellowFrame|278|
add_button_with_icon|psanc1]]..Usernamea..[[|`rSanction|staticYellowFrame|9428|
add_button_with_icon|ptape1]]..Usernamea..[[|`7Tape|staticYellowFrame|408|
add_button_with_icon||END_LIST|noflags|0||
text_scaling_string|jjjjjjjjjjjjjjjjjjjjjjjjjj|
end_dialog||Cancel|
add_quick_exit||
            ]]
                if worldaa then
                    dialog = dialog:gsub("left|\n", "left|\nadd_spacer|small|\nadd_button|warpto"..userida.."|`oWarp To User (in `5"..worldaa.."`o)|\n")
                end
                CreateDialog(dialog)
                return true
            end

            if Config.FindName then
                local ID = var[1]:match("Logon:.-%(#(%d+)%)")
            
                if ID then
                    SendPacket(2, "action|dialog_return\ndialog_name|profileinfo\nuserID|"..ID.."|\nbuttonClicked|viewinv")
                    Config.FindName = false
                end
                return true
            end
        end

        if Config.CheckRecent and var[1]:find("Last visited: ") then
            Config.CheckRecent = false
            local Start = var[1]:find("visited: ") + 9
            local End = var[1]:find("mods") - 3
            local recents = var[1]:sub(Start, End)
            recents = (((recents:gsub("`", "")):gsub("#", "")):gsub(" ", "")):gsub("\n", "")
            worldList = split(recents, ",")
            local dialogRecent = [[
add_label_with_icon|big|Recent Worlds``|left|32|
add_spacer|small|
text_scaling_string|9999999999
add_quick_exit||
]]
            for i = 1, #worldList do
                local curWorld = worldList[i]
                dialogRecent = dialogRecent.."add_button|"..curWorld.."|"..curWorld.."``|noflags|0|0|\n"
            end

            dialogRecent = dialogRecent .. "add_spacer|small|\nend_dialog|worldname|Close|\nadd_quick_exit||\n"

            CreateDialog(dialogRecent)
            return true
        end

        if Config.CheckReports and var[1]:find("%[MOD%-REPORT%]") then
            local ReportName, ReportWorld, ReportText = var[1]:match(": (.-) is .*%((.-)%)%: \"(.-)\"")
            
            if ReportName and ReportWorld and ReportText then
                ReportName = ReportName:gsub("%s+", "")
                ReportWorld = ReportWorld:gsub("in ", "")
                
                table.insert(Config.RecentReports, {
                    Name = ReportName,
                    World = ReportWorld,
                    Text = ReportText,
                })
            end
        end

        if Config.GetNicks and var[1]:find("Mods online:") then
            Config.GetNicks = false
            var[1] = var[1]:sub(var[1]:find("Mods online:")+13, -1):gsub("%(as", ""):gsub("%)", ""):gsub(", ", ",")
            textBreak = split(var[1], ",")
            cLog("`#@Mods `9That Are Using Nicknames `0:")
            for i = 1,#textBreak do
                local Username,nick = textBreak[i]:match("(%g+) (.+)")
                if not nick:find(Username) then
                    cLog("`2"..Username.." `oNicknamed as ("..nick.."`o)")
                end
            end
            return true
        end
    end

    if var[0]:find("OnConsoleMessage") and var[1]:find("`oCollected") and var[1]:find("`w(%d+) World Lock") and not (var[1]:find("<") or var[1]:find("CP:_PL:0_OID:_CT:%[W%]_") or var[1]:find("%[MSG%]")) then
        jumlah = var[1]:match("(%d+) World Lock")
        cLog("`9Collected `4"..jumlah.."`9 World Lock`4!")
        Omori
        ("`9Collected `4"..jumlah.."`9 World Lock`4!")
        say("`9Collected `4"..jumlah.."`9 World Lock`4!")
        table.insert(collectlog, "`0[`#" .. os.date("%X") .. "`0] `9You picked up `4"..jumlah.."`9 World Lock `9in `2" .. GetWorld().name)
        return true
    end

    if var[0]:find("OnConsoleMessage") and var[1]:find("`oCollected") and var[1]:find("`w(%d+) Diamond Lock") and not (var[1]:find("<") or var[1]:find("CP:_PL:0_OID:_CT:%[W%]_") or var[1]:find("%[MSG%]")) then
        jumlah = var[1]:match("(%d+) Diamond Lock")
        cLog("`9Collected `4"..jumlah.."`c Diamond Lock`4!")
        Omori
        ("`9Collected `4"..jumlah.."`c Diamond Lock`4!")
        say("`9Collected `4"..jumlah.."`c Diamond Lock`4!")
        table.insert(collectlog, "`0[`#" .. os.date("%X") .. "`0] `9You picked up `4"..jumlah.."`c Diamond Lock `9in `2" .. GetWorld().name)
        return true
    end

    if var[0]:find("OnConsoleMessage") and var[1]:find("`oCollected") and var[1]:find("`w(%d+) Blue Gem Lock") and not (var[1]:find("<") or var[1]:find("CP:_PL:0_OID:_CT:%[W%]_") or var[1]:find("%[MSG%]")) then
        jumlah = var[1]:match("(%d+) Blue Gem Lock")
        cLog("`9Collected `4"..jumlah.."`e Blue Gem Lock`4!")
        Omori
        ("`9Collected `4"..jumlah.."`e Blue Gem Lock`4!")
        say("`9Collected `4"..jumlah.."`e Blue Gem Lock`4!")
        table.insert(collectlog, "`0[`#" .. os.date("%X") .. "`0] `9You picked up `4"..jumlah.."`e Blue Gem Lock `9in `2" .. GetWorld().name)
        return true
    end
        
    if var[0]:find("OnConsoleMessage") and var[1]:find("`oCollected") and var[1]:find("`w(%d+) Black Gem Lock") and not (var[1]:find("<") or var[1]:find("CP:_PL:0_OID:_CT:%[W%]_") or var[1]:find("%[MSG%]")) then
        jumlah = var[1]:match("(%d+) Black Gem Lock")
        cLog("`9Collected `4"..jumlah.."`b Black Gem Lock`4!")
        Omori
        ("`9Collected `4"..jumlah.."`b Black Gem Lock`4!")
        say("`9Collected `4"..jumlah.."`b Black Gem Lock`4!")
        table.insert(collectlog, "`0[`#" .. os.date("%X") .. "`0] `9You picked up `4"..jumlah.."`b Black Gem Lock `9in `2" .. GetWorld().name)
        return true
    end

    if var[0]:find("OnConsoleMessage") then
        local filterText = var[1]:gsub("`.", "")
        if var[1]:find("Collected") and not (var[1]:find("<") or var[1]:find("CP:_PL:0_OID:_CT:%[W%]_") or var[1]:find("%[MSG%]")) then
            local Amount, ItemName = filterText:match("Collected  (%d+) (.+)%.")
            table.insert(collectlog, "`0[`#" .. os.date("%X") .. "`0] `9You picked up `4" .. Amount .. " `b" .. ItemName .. " `9in `2" .. GetWorld().name)
            if showcmd then
                if not var[1]:find("`w(%d+) World Lock") then
                    if not var[1]:find("`w(%d+) Diamond Lock") then
                        if not var[1]:find("`w(%d+) Blue Gem Lock") then
                            if not var[1]:find("`w(%d+) Black Gem Lock") then
                                say("`9Collected `4" .. Amount .. " `b" .. ItemName .. "`4!")
                                cLog("`9Collected `4" .. Amount .. " `b" .. ItemName .. "`4!")
                            end
                        end
                    end
                end
            end
            return true
        end
    end

    if var[0]:find("OnConsoleMessage") and var[1]:find("`4Unknown command.") then
        return true
    end

    if SCOPY then
        if var[0]:find("OnDialogRequest") and var[1]:find("add_text_input") then
            for _, CHINA in ipairs(var) do
                local left, right = CHINA:find("display_text||")
                if left then
                    local textsign = CHINA:find("|", right  + 1)
                    if textsign then
                        local text = CHINA:sub(right + 1, textsign - 1)
                        cLog("`2Success `0Set TEXT SB : ".. text)
                        Omori
                        ("`2Success `0Set TEXT SB : ".. text)
                        TEXT_SB = text
                        return true
                    end
                end
            end
        end
    end

    if var[0]:find("OnConsoleMessage") and var[1]:find("have a pending one") then
        sbpending = true
    end

    if var[0]:find("OnConsoleMessage") and var[1]:find(">> `5Super") then
        if var[1]:find("Used `$(%d+) Gems") then
            USED_GEMS = tonumber(var[1]:match("Used `$(%d+) Gems"))
            TOTAL_USED_GEMS = TOTAL_USED_GEMS + USED_GEMS
            pakegems = true
            pakebgems = false
        elseif var[1]:find("Used `$(%d+) Black Gems") then
            pakebgems = true
            pakegems = false
            USED_BGEMS = tonumber(var[1]:match("Used `$(%d+) Black Gems"))
            TOTAL_USED_BGEMS = TOTAL_USED_BGEMS + USED_BGEMS
            sisabgems = tonumber(var[1]:match("`$(%d+)`` left"))
        end
    end

    if var[0] == "OnSDBroadcast" then
        cLog("`4#BLOCKED SDB")
        return true
    end

    if STARTSB then
        if var[0] == "OnConsoleMessage" and var[1]:find("Where would you like to go?") then
            SendPacket(3,"action|join_request\nname|"..WORLD_SB.."\ninvitedWorld|0")
            return true
        end
    end

    if var[0] == "OnConsoleMessage" and var[1]:find("```w(.+)`` `%$World Locked``") then
        local dcdc = var[1]:match("```w(.+)`` `%$World Locked``")
        if safesb then
            if dcdc ~= WORLD_SB then
                SendPacket(3,"action|join_request\nname|"..WORLD_SB.."\ninvitedWorld|0")
                return true
            end
        end

        if onspam then
            onspamm()
        end
    end

    if STARTSB then
        if var[0] == "OnConsoleMessage" and var[1]:find("World Locked") then
            FindPath(XSB,YSB)
            return true
        end
    end
    return false
end)

local function VarlistHandler(varlist)
    if varlist[0]:find("OnSpawn") then
        local UserID = varlist[1]:match("userID|(%d+)")
        for _,BlacklistUID in pairs(FileRead("BlacklisteduserIDS.txt")) do
            if UserID == BlacklistUID then
                SendPacket(2, "action|dialog_return\ndialog_name|popup\nnetID|"..varlist[1]:match("netID|(%d+)").."|\nbuttonClicked|world_ban")
                Omori
                ("`4Blacklisted User tried to enter the world. Name: "..varlist[1]:match("name|(%g+)"))
                break
            end
        end
    end

    if varlist[0]:find("OnConsoleMessage") and varlist[1]:find("matches") and GET_ALTS then
		GET_ALTS = false
		RunThread(function()
            Sleep(700)
			for nameyuu in varlist[1]:gmatch(" #(%d+) ") do
				SendPacket(2, "action|input\n|text|/info #"..nameyuu)
				Sleep(700)
			end
            if #ONLINE_ACCS > 2 then
                cLog("`#"..SEARCH_USER.." `9has `4"..#ONLINE_ACCS.." `2Online `9Accounts`4! Illegal for non `#@Mods")
                table.insert(botlog, "\nadd_smalltext|`#"..SEARCH_USER.." `9has `4"..#ONLINE_ACCS.." `2Online `9Accounts`4! Illegal for non `#@Mods|")
                if checkip then
                    SendPacket(2, "action|input\n|text|`#"..SEARCH_USER.." `9has `4"..#ONLINE_ACCS.." `2Online `9Accounts`4!")
                    Sleep(800)
                end
            else
                cLog("`#"..SEARCH_USER.." `9has `2"..#ONLINE_ACCS.." `2Online `9Accounts`0.")
                table.insert(botlog, "\nadd_smalltext|`#"..SEARCH_USER.." `9has `2"..#ONLINE_ACCS.." `2Online `9Accounts`0.|")
                if checkip then
                    SendPacket(2, "action|input\n|text|`#"..SEARCH_USER.." `9has `2"..#ONLINE_ACCS.." `2Online `9Accounts`0.")
                    Sleep(800)
                end
            end
			for _, nameyu in pairs(ONLINE_ACCS) do
				cLog("`9"..nameyu)
                table.insert(botlog, "\nadd_smalltext|" .. nameyu .. "|")
                if checkip then
                    SendPacket(2, "action|input\n|text|`9"..nameyu)
                    Sleep(800)
                end
			end
            table.insert(botlog, "\nadd_spacer|small|")
            checkip = false
            SEARCH_ACCS = false
            ONLINE_ACCS = {}
		end)
		return true
	end

    if varlist[0]:find("OnConsoleMessage") and varlist[1]:find("DateLastLogin:") and SEARCH_ACCS then
		if varlist[1]:find("Online now in ") then
			local growidyu = varlist[1]:match("Logon: (%g+)")
            local worldzz = varlist[1]:match("Online now in (%g+)")
			local IPyu = varlist[1]:match("IP: (%S+)")
            if varlist[1]:find("FLAG_MOD") then
                if not checkip then
                    table.insert(ONLINE_ACCS, "`#@"..growidyu.." `9in `2"..worldzz.." `9IP `0: `4"..IPyu)
                else
                    table.insert(ONLINE_ACCS, "`#@"..growidyu.." `9in `2"..worldzz)
                end
            else
                if not checkip then
                    table.insert(ONLINE_ACCS, "`b"..growidyu.." `9in `2"..worldzz.." `9IP `0: `4"..IPyu)
                else
                    table.insert(ONLINE_ACCS, "`b"..growidyu.." `9in `2"..worldzz)
                end
            end
			return true
		end
		return true
	end

    if automodage then
        local keywords = {      
            { "slides down" }, --Blueberry
            { "Ya'll are feelin'" }, --Mint Julep
            { "You have been good." },
            { "You are a saucy person." },
            { "You little devil" }, --Devil Horns
            { "been infected" }, --Zombie
            { "chance of a gem when" }, --Arroz
            { "You're luckier than before" }, --Clover
            { "Your body has turned to ice" }, --Freeze/Freeze Wand
            { "Whoooooo" }, --Baloon
        } --Change/Add more consumable list

        for _, pair in ipairs(keywords) do
        local keyword = pair[1]
            if varlist[0]:find("OnConsoleMessage") and varlist[1]:find(keyword) then
            SendPacket(2, "action|input\n|text|/modage 100")
            end
        end
    end

    if modlogss then
        local keywords = {
            { "Modchat", modss.modchats }, 
            { "used Ban", modss.bans },     
            { "used Duct Tape", modss.ductTapes },
            { "used Curse", modss.curses },
            { "used Sanctioned", modss.sanctioneds },
            { "has been nuked from orbit", modss.nukeds },
            { "smashed a non%-owned Lock", modss.smashLocks },
            { "used /spk on", modss.spks },
            { "Unban Key", modss.unbankey }
        }
        for _, pair in ipairs(keywords) do
            local keyword, tablelog = pair[1], pair[2]      
            if varlist[0]:find("OnConsoleMessage") then
                if varlist[1]:find(keyword) then
                    table.insert(tablelog, "`0[`#"..os.date("%I:%M%p").."`0] `^"..varlist[1])
                end
            end
        end
    end

    if varlist[0] == "OnDialogRequest" then
        if varlist[1]:find("embed_data|hash|") and quickstorage and varlist[1]:find("Storage Box") then
            local ItemAmount = varlist[1]:match("add_label|small|You have `w(%d+)")
            local StorageX, StorageY, Hash = varlist[1]:match("embed_data|x|(%d+)\nembed_data|y|(%d+)\nembed_data|hash|(%d+)")
            SendPacket(2, "action|dialog_return\ndialog_name|storage\nx|" .. StorageX .. "|\ny|" .. StorageY .. "|\nhash|" .. Hash .. "|\nbuttonClicked|withdraw\n\nitem_count|" .. ItemAmount)
            return true
        elseif varlist[1]:find("`wEdit Display Block") then
            DisplayX, DisplayY = varlist[1]:match("embed_data|x|(%d+)\nembed_data|y|(%d+)")
            RunThread(GetDisplayItem)
            return true
        elseif varlist[1]:find("add_button|store_confirm") and quickstorage and varlist[1]:find("Storage Box") then
            local ItemAmounta = varlist[1]:match("add_label|small|You have (%d+)")
            local itemname = varlist[1]:match("embed_data|item|(-?%d+)")
            local StorageXa, StorageYa = varlist[1]:match("embed_data|x|(%d+)\nembed_data|y|(%d+)")
            SendPacket(2, "action|dialog_return\ndialog_name|storage\nitem|"..itemname.."|\nx|" .. StorageXa .. "|\ny|" .. StorageYa .. "|\nbuttonClicked|store_confirm\n\nitem_count|" .. ItemAmounta)
            return true
        end
    end

    if cbgl or buybgl or buychamp or buydl then
        if varlist[0]:find("OnDialogRequest") and varlist[1]:find("Wow, that's fast delivery.") then
            return true

        elseif varlist[0]:find("OnDialogRequest") and varlist[1]:find("Champagne") then
            return true

        elseif varlist[0]:find("OnDialogRequest") and varlist[1]:find("Telephone") then
            x = varlist[1]:match("embed_data|x|(%d+)")
            y = varlist[1]:match("embed_data|y|(%d+)")
            if cbgl then
                SendPacket(2,"action|dialog_return\ndialog_name|telephone\nnum|53785|\nx|"..x.."|\ny|"..y.."|\nbuttonClicked|bglconvert")
                cLog("`9Converted to `21 `eBlue Gem Lock`4!")
                if showtext then
                    SendPacket(2, "action|input\n|text|`0[ `cAsh `0] `9Converted to `21 `eBlue Gem Lock`4!")
                end
            end
            if buybgl then
                SendPacket(2,"action|dialog_return\ndialog_name|telephone\nnum|53785|\nx|"..x.."|\ny|"..y.."|\nbuttonClicked|bglconvert2")
                cLog("`9Bought `21 `eBlue Gem Lock`4!")
                if showtext then
                    SendPacket(2, "action|input\n|text|`0[ `cAsh `0] `9Bought `21 `eBlue Gem Lock`4!")
                end
            end
            if buychamp then
                SendPacket(2,"action|dialog_return\ndialog_name|telephone\nnum|53785|\nx|"..x.."|\ny|"..y.."|\nbuttonClicked|getchamp")
                cLog("`9Bought `21 `2Champagne`4!")
                if showtext then
                    SendPacket(2, "action|input\n|text|`0[ `cAsh `0] `9Bought `21 `2Champagne`4!")
                end
            end
            if buydl then
                SendPacket(2,"action|dialog_return\ndialog_name|telephone\nnum|53785|\nx|"..x.."|\ny|"..y.."|\nbuttonClicked|dlconvert")
                cLog("`9Bought `21 `cDiamond Locks`4!")
                if showtext then
                    SendPacket(2, "action|input\n|text|`0[ `cAsh `0] `9Bought `21 `cDiamond Locks`4!")
                end
            end
            return true
        end
    end

    if autorecycle then
        if varlist[0]:find("OnDialogRequest") and varlist[1]:find("Recycle") then
            local itemamon = tonumber(varlist[1]:match("you have (%d+)"))
            local itemid = varlist[1]:match("embed_data|item_trash|(-?%d+)")
            SendPacket(2, "action|dialog_return\ndialog_name|trash\nitem_trash|"..itemid.."|\nitem_count|"..itemamon.."")
            return true
        end
    end
        
    if vanishmod then
        if varlist[0]:find("OnSpawn") then
            if varlist[1]:find("invis|1") or varlist[1]:find("name|`w`` `b") then
                local userid = varlist[1]:match("userID|(%d+)")
                local user1 = "1"
                if user1 ~= userid then
                    local payload = [[{
                        "username": "]] .. usernamewebhok .. [[",
                        "avatar_url": "]] .. avatarURL .. [[",
                        "content": "",
                        "embeds": [{
                            "title": "Vanished Mod Logs =",
                            "description": "A Random Vanished Mod Joined With UserID : ]] .. userid .. [[",
                            "author": {
                                "name": "China's Vanished Mod Logs", 
                                "icon_url": "https://cdn.discordapp.com/attachments/1278340790921199639/1314051975339442246/IMG_3299.jpg?ex=67525dc4&is=67510c44&hm=f4f17d2ef02b8d99f3055e8e5f855ee6c88d7b6476941ac9c6e8ac6227d50ad2&"
                            }
                        }]
                    }]]
                    SendWebhook(WEBHOOK_VANISHMOD, payload)
                    vanishh = "`0[`#"..os.date("%I:%M%p").."`0] `#@Mod `bUserID `0= `0[`b"..userid.."`0] `9in `2"..GetWorld().name..""
                    table.insert(vanishlog, vanishh)
                end
            end
        end
    end

    if varlist[0]:find("OnConsoleMessage") then
        if tradelogs then
            if varlist[1]:find("traded") and varlist[1]:find("to") then
                local tradeedd = varlist[1]
                table.insert(tradelog, "`0[`#"..os.date("%I:%M%p").."`0] "..tradeedd.." `9in `2"..GetWorld().name.."")
            end
        end
        if chatlogs then
            local FilterText1 = varlist[1]:gsub("``", "") 
            if FilterText1:find("<") and not FilterText1:find("No spam text") and not FilterText1:find("'s Spammer Slave.") and FilterText1:find(">") then
                chatbox = varlist[1]:match("CP:_PL:0_OID:_CT:%[W%]_(.+)$")
                table.insert(chatlog, chatbox)
            end
        end
        if varlist[1]:find("receives") and varlist[1]:find("from") then
            local Text = varlist[1]:gsub("`.", "") 
            local itemidd = Text:match("receives%s+(.-)%s+from")
            local growdidi = Text:match("from%s+(.-),")
            local growdd = Text:match("(.-)%s+receives")
            cLog("`b"..growdd.." `9Received `w"..itemidd .. " `9From `b" .. growdidi)
            receivedd = "`0[`#"..os.date("%I:%M%p").."`0] `b"..growdd.." `9Received `w"..itemidd .. " `9From `b" .. growdidi.."`0, `9in `2"..GetWorld().name..""
            table.insert(recivlog, receivedd)
        end
    end

    if varlist[0] == "OnConsoleMessage" then
        local message = varlist[1]:gsub("`.", "")

        if message:find("!howgay") then
            local playerName = message:match("!howgay%s+(%S+)")
            local randomPercentage = math.random(0, 100)
            if playerName then
                SendPacket(2, "action|input\n|text|`0[ `cAsh `0] `2" .. playerName .. " `9is `#" .. randomPercentage .. "`^% `4Gay!")
            else
                SendPacket(2, "action|input\n|text|`0[ `cAsh `0] `9Usage: !howgay <player_name>")
            end
        elseif message:find("!calcu [-%d%.]+ .+ [-%d%.]+") then
            local playerName = message:match("!calcu [-%d%.]+ .+ [-%d%.]+")
            if playerName then
                cal1, pointss, cal2 = tonumber(message:match("!calcu ([-%d%.]+)")), message:match("!calcu [-%d%.]+ (.+) [-%d%.]+"), tonumber(message:match("!calcu [-%d%.]+ .+ ([-%d%.]+)"))
                if pointss == "+" then
                    total = cal1 + cal2
                elseif pointss == "-" then
                    total = cal1 - cal2
                elseif pointss == "x" or pointss == "*" then
                    total = cal1 * cal2
                elseif pointss == ":" or pointss == "/" then
                    total = cal1 / cal2
                end
                say("`9Calculated `0: `4"..cal1.." `0"..pointss.." `4"..cal2.." `9Result is `2"..total)
                return true
            else
                SendPacket(2, "action|input\n|text|`0[ `cAsh `0] `9Usage: !calculate number x/+/-/: number")
            end
        elseif message:find("474089") and message:find("!respawn") then
            local playerName = message:match("!respawn")
            if playerName then
                SendPacket(2, "action|respawn\n")
            end
        elseif message:find("!online") then
            local playerName = message:match("!online%s+(%S+)")
            if playerName then
                SEARCH_USER = playerName
                checkip = true
                GET_ALTS = true
                SEARCH_ACCS = true
                ONLINE_ACCS = {}
                SendPacket(2, "action|input\n|text|/ipcheck /"..playerName)
                return true
            else
                SendPacket(2, "action|input\n|text|`9Usage: !online <player_name>")
            end
        elseif message:find("474089") and message:find("!exit") then
            local playerName = message:match("!exit")
            if playerName then
                SendPacket(3, "action|quit_to_exit")
            end
        end
    end

    if varlist[0]:find("OnTalkBubble") then
        if varlist[2]:find("places%s+(.-)%s+into") and varlist[2]:find("([%w_]+)%s+places") then
            itemamount = varlist[2]:match("places%s+(.-)%s+into")
            growidid = varlist[2]:match("([%w_]+)%s+places")
            cLog("`"..growidid.." `2Succeed `eDonated `2"..itemamount.."`4!")
            if turndonate then
                donetdonet = "`0[`#"..os.date("%I:%M%p").."`0] `"..growidid.." `2Succeed `eDonated `2"..itemamount.."`4! `9in `2"..GetWorld().name..""
                table.insert(donetlog, donetdonet)
            end
        end
    end

    if autospam then
        if varlist[0]:find("OnDialogRequest") then
            if varlist[1]:find("Total time played") and spamreturn then
                return true
            end
            spamreturn = false
            autospam = false
        end
    end

    if putdonate then
        if type(varlist[0]) == "string" and type(varlist[1]) == "string" then
            if varlist[0]:find("OnDialogRequest") and 
               (varlist[1]:find("Choose an item") or varlist[1]:find("How many to put") or varlist[1]:find("Box")) then
    
                boxx = varlist[1]:match("embed_data|x|(%d+)")
                boxy = varlist[1]:match("embed_data|y|(%d+)")
    
                if boxx and boxy then
                    cLog("`9Successfully Set Position for `eDonate Box")
                end
                return true
            end
        end
    end
    
    if varlist[0]:find("OnConsoleMessage") then
        if varlist[1]:find("spun the") then
            return true
        end
    end
    
    if varlist[0]:find("OnTalkBubble") then
        if varlist[2]:find("spun") and (varlist[2]:match("`4(%d+)") or varlist[2]:match("`2(%d+)") or varlist[2]:match("`b(%d+)")) then
			local FinalText = ""
			local SpinNumber = 0
			local SpinColor = ""
            local FilterText = varlist[2]:gsub("``", "")
            local NetID = tonumber(varlist[1])
            FilterText = FilterText:gsub("`.", "")
			
			if FilterText:find("spun the wheel and got") and not FilterText:find("%[FAKE%]") then
			
				SpinNumber = tonumber(FilterText:match("the wheel and got (%d+)"))
				
				if (SpinNumber > 10 and SpinNumber < 19) or SpinNumber > 28 then
					if SpinNumber%2 == 0 then
						SpinColor = "`4"
					else
						SpinColor = "`b"
					end
				else
					if SpinNumber == 0 then
						SpinColor = "`2"
					elseif SpinNumber%2 == 0 then
						SpinColor = "`b"
					else
						SpinColor = "`4"
					end
				end


                if shortspin then
					FinalText = "`0[`2REAL`0] " .. varlist[2]:sub(4,-1):match("(%g+)") .. " `0spun " .. SpinColor .. SpinNumber .. "`0!"
				else
					FinalText = "`0[`2REAL`0] " .. varlist[2]
				end

				local TextForList = "`0[`2REAL`0] ".. varlist[2]:sub(4,-1):match("(%g+)"):gsub("`.", "") .." spun " .. SpinNumber .."!"
								
                if reme then
					if SpinNumber/10 >= 1 then
						FinalText = FinalText.." `0[`cR`eE`cM`eE`9: `2"..tostring(tonumber(tostring(SpinNumber):sub(1,1)) + SpinNumber%10):sub(-1,-1).."`0]"
					else
						FinalText = FinalText.." `0[`cR`eE`cM`eE`9: `2"..SpinNumber.."`0]"
					end
				end

                if leme then
                    local Results = 0
                    local ResultsText = ""

                    if SpinNumber == 1 or SpinNumber == 10 or SpinNumber == 29 then
                        Results = 1
                        ResultsText = " `c[3X]"
                    elseif SpinNumber == 19 or SpinNumber == 28 or SpinNumber == 0 then
                        Results = 0
                        ResultsText = " `c[4X]"
                    elseif SpinNumber == 9 or SpinNumber == 18 or SpinNumber == 27 or SpinNumber == 36 then
                        Results = 9
                    else
                        local Number1 = math.floor(SpinNumber / 10)
                        local Number2 = SpinNumber % 10
                        Results = string.sub(tostring(Number1 + Number2), -1)
                    end
                    FinalText = FinalText.." `0[`9L`6E`9M`6E`9: `2"..Results..ResultsText.."`0]"
                end
				
				if qeme then
                    if not varlist[2]:find("spun the wheel and got `20") then
					    FinalText = FinalText.." `0[`tQ`rE`tM`rE `0= `2"..(SpinNumber%10).."`0]"
                    else
                        FinalText = FinalText.." `0[`tQ`rE`tM`rE `0= `41`0]"
                    end
				end
            else
				FinalText = "`0[`4FAKE`0] " .. varlist[2]
				local TextForList = "`0[`4FAKE`0] " .. varlist[2]:gsub("`.","")
                for _,player in pairs(GetPlayerList()) do
					if player.netid == NetID then
						Configs.TyperUserID = math.floor(player.userid)
                        Configs.Name = player.name:gsub("@", ""):gsub("`.", ""):gsub("%b()", "")
                        Configs.TyperText = varlist[2]:gsub("`.", "")
                                table.insert(fakelog, "`4"..Configs.Name.." `b"..Configs.TyperUserID.." `9typed `0"..Configs.TyperText.." `9in `2"..GetWorld().name)
                                SendWebhook(WEBHOOK_TYPER, string.format([[{"username": "]] .. usernamewebhok1 .. [[", "avatar_url": "]] .. avatarURL .. [[", "content": "Typer Detected ||<@]]..USER_TO_PING_TYPER..[[>||", "embeds": [{"description": "Typer detected in **]] .. GetWorld().name .. [[** Name : **]] .. Configs.Name .. [[** UserID : **]] .. Configs.TyperUserID .. [[**.\n\nText: ]] .. Configs.TyperText .. [[","footer": { "text": "]] .. os.date("%Y-%m-%d at %I:%M %p") .. [[" },"thumbnail": { "url": "" }}]}]]))
                            cLog(Configs.Name .. " `4just tried to type Wheel Text! check Wheel Logs")
                            Omori
                            (Configs.Name .. " `4just tried to type Wheel Text! check Wheel Logs")
                            say("`9Trying to type? `b"..Configs.Name.."`4Bye!!")
					end
				end
			end

            var = {}
            var[0] = "OnTalkBubble"
            var[1] = varlist[1]
            var[2] = FinalText
            SendVariantList(var)
            table.insert(wheellog, FinalText)
            cLog(FinalText)
            return true
        end
    end
end
AddHook("onvariant", "Dialog Handler", VarlistHandler)

local emoji = {"(wl)","(yes)","(no)","(love)","(oops)","(shy)",
"(wink)","(tongue)","(agree)","(sleep)","(punch)","(music)","(build)","(megaphone)",
"(sigh)","(mad)","(wow)","(dance)","(see-no-evil)","(bheart)","(heart)","(grow)","(gems)",
"(kiss)","(gtoken)","(lol)","(smile)","(cool)","(cry)","(vend)","(bunny)","(cactus)","(pine)",
"(peace)","(terror)","(troll)","(evil)","(fireworks)","(football)","(alien)","(party)","(pizza)",
"(clap)","(song)","(ghost)","(nuke)","(halo)","(turkey)","(gift)","(cake)","(heartarrow)","(lucky)",
"(shamrock)","(grin)","(ill)","(eyes)","(weary)","(moyai)","(plead)"
}
local colors = {"1","2","3","4","5","6","7","8","9","0","w","e","b","#","p","c","a","e","t"}

AddHook("onsendpacket", "Ashb", function(type,str)
    local _, _, cmd = str:find("text|(/%S+)")
    if cmd == ("/g") then
        SendPacket(2, "action|input\n|text|/ghost")
        return true
    end

if str:find("/sblog") or str:find("buttonClicked|logsb") then
SendVariantList({ [0] = "OnDialogRequest", [1] = [[
add_label_with_icon|big|`cAsh `eSB|left|2480|
add_textbox|																														|
add_label_with_icon|small|`eSB `bLOGS|left|394|
add_spacer|small|
add_label_with_icon|small|`eSuper Broadcast|left|11230|
add_smalltext|`bSB Amount : `5]]..JUMLAH_SB..[[`0.|
add_smalltext|`bSB Remain : `4]]..SISA_SB..[[`0.|
add_smalltext|`bSB Total : `2]]..COUNT..[[`0.|
add_smalltext|`bSB `2Succeed : `2]]..total_sb..[[`0.|
add_smalltext|`bSB `4Pending : `4]]..SB_PENDING..[[`0.|
add_spacer|small|
add_smalltext|`9Current World : `1]]..WORLD_SB..[[|
add_smalltext|`9Text `eSB : ]]..TEXT_SB..[[|
add_spacer|small|
add_smalltext|`9Current `2Gems : `4]]..KOMA(GetPlayerInfo().gems)..[[ |
add_smalltext|`9Used `2Gems : `4]]..KOMA(USED_GEMS)..[[ |
add_smalltext|`9Total Used `2Gems : `4]]..KOMA(TOTAL_USED_GEMS)..[[ |
add_spacer|small|
add_smalltext|`9Current `bBGems : `4]]..sisabgems..[[ |
add_smalltext|`9Used `bBGems : `4]]..KOMA(USED_BGEMS)..[[ |
add_smalltext|`9Total Used `bBGems : `4]]..KOMA(TOTAL_USED_BGEMS)..[[ |
add_spacer|small|
add_label_with_icon|small|`0Time|left|7864|
add_smalltext|`bStart `eSB : `b]].. os.date(" %I:%M %p ", MULAI_SB) .. [[|
add_smalltext|`bDuration : `b]].. math.floor(JUMLAH_SB*3)..[[ `9Minutes|
add_smalltext|`bEnd `eSB : `b]].. os.date(" %I:%M %p ", BERESSB) .. [[|
add_smalltext|`bRemain : `b]].. MENITS .. [[ `9Minutes Left!|
add_spacer|small|
add_smalltext|`3]].. math.floor(PTIME%86400/3600) ..[[ `bHours `3]].. math.floor(PTIME%86400%3600/60) ..[[ `bMinutes `3]].. math.floor(PTIME%3600%60) ..[[ `bSeconds`4!|
add_spacer|small|
add_smalltext|`b- `cAsh|
add_smalltext|[ `b]]..os.date("%Y-%m-%d %H:%M:%S")..[[ `0]|
end_dialog|cmdend|Cancel|
]]})
return true
end

if str:find("/sdblog") or str:find("buttonClicked|logsdb") then
SendVariantList({ [0] = "OnDialogRequest", [1] = [[
add_label_with_icon|big|`9Ash `2SDB|left|2480|
add_textbox|																														|
add_label_with_icon|small|`2SDB `bLOGS|left|394|
add_spacer|small|
add_label_with_icon|small|`2Super Duper Broadcast|left|11230|
add_smalltext|`bSDB Amount : `5]]..sdbamount..[[`0.|
add_smalltext|`bSDB Succeed : `4]]..sdbcount..[[`0.|
add_smalltext|`bSDB Timer : `2]]..timercount..[[`0.|
add_smalltext|`bTotal Delay : `2]]..totaldelay..[[`0.|
add_spacer|small|
add_smalltext|`9Current World : `1]]..WORLD_SB..[[|
add_smalltext|`9Text `2SDB :|
add_smalltext|`9line `41 `0: ]]..line1..[[|
add_smalltext|`9line `32 `0: ]]..line2..[[|
add_smalltext|`9line `23 `0: ]]..line3..[[|
add_spacer|small|
add_smalltext|`b- `cAsh|
add_smalltext|[ `b]]..os.date("%Y-%m-%d %H:%M:%S")..[[ `0]|
end_dialog|cmdend|Cancel|
]]})
return true
end

    if cmd == "/menu" or str:find("buttonClicked|menuu") or str:find("buttonClicked|socialmenu") then
        menubar()
    elseif str:find("buttonClicked|blascklist") then
        local BlacklistedUsers = FileRead("BlacklistedUserIDS.txt")
        local UserID = tonumber(str:match("putid|(%d+)"))
        if UserID > 999999 then
            cLog("UserID cannot be greater than 999999.")
            UserID = 0
        else
            for _, id in ipairs(BlacklistedUsers) do
                if id == tostring(UserID) then
                    cLog("UserID already blacklisted!")
                    return 
                end
            end
            local player = GetPlayerFromUserID(UserID)
            if player then
                SendPacket(2, "action|dialog_return\ndialog_name|popup\nnetID|" .. player.netid .. "|\nbuttonClicked|world_ban")
                cLog("`bUser id `0 = `b"..UserID.." `9has Been `4Blacklisted!")
            end
            FileWrite("BlacklistedUserIDS.txt", UserID)
        end
    elseif str:find("buttonClicked|whistelist") then
        local UserID = str:match("buttonClicked|whistelist(%d+)")
        RemoveBlacklistedUserID(UserID)
        cLog("`bUser id `0 = `b"..UserID.." `9has Been `wWhitelisted`0.")
    elseif str:find("clearblacklist") then
        local BlacklistedUsers = FileRead("BlacklistedUserIDS.txt")
        if #BlacklistedUsers == 0 then
            cLog("`9No blacklisted users to clear.")
            return 
        end                 

        cLog("`9Cleared All Blacklisted users!")
        ClearBlacklistedUserIDs()
    elseif str:find("buttonClicked|b(%d+)") then
        local UserID = str:match("buttonClicked|b(%d+)")
        if UserID then
            FileWrite("BlacklistedUserIDS.txt", tostring(UserID))
            SendPacket(2, "action|dialog_return\ndialog_name|popup\nnetID|" .. GetPlayerFromUserID(UserID).netid .. "|\nbuttonClicked|world_ban")
        end
        return true
    elseif str:find("/calcu [-%d%.]+ .+ [-%d%.]+") then
        if tonumber(str:match("/calcu ([-%d%.]+)")) and str:match("/calcu [-%d%.]+ (.+) [-%d%.]+") and tonumber(str:match("/calcu [-%d%.]+ .+ ([-%d%.]+)")) then
            cal1, pointss, cal2 = tonumber(str:match("/calcu ([-%d%.]+)")), str:match("/calcu [-%d%.]+ (.+) [-%d%.]+"), tonumber(str:match("/calcu [-%d%.]+ .+ ([-%d%.]+)"))
            if pointss == "+" then
                total = cal1 + cal2
            elseif pointss == "-" then
                total = cal1 - cal2
            elseif pointss == "x" or pointss == "*" then
                total = cal1 * cal2
            elseif pointss == ":" or pointss == "/" then
                total = cal1 / cal2
            end
            say("`9Calculated `0: `4"..cal1.." `0"..pointss.." `4"..cal2.." `9Result is `2"..total)
            Omori
            ("`9Calculated `0: `4"..cal1.." `0"..pointss.." `4"..cal2.." `9Result is `2"..total)
            cLog("`9Calculated `0: `4"..cal1.." `0"..pointss.." `4"..cal2.." `9Result is `2"..total)
            table.insert(calclog, "`0[`#"..os.date("%I:%M%p").."`0] `9Calculated `0: `4"..cal1.." `0"..pointss.." `4"..cal2.." `9Result is `2"..total)
            return true
        else
            cLog("`9Please Put A Number`4!")
            Omori
            ("`9Please Put A Number`4!")
        end
    elseif str:find("buttonClicked|add") then
        if tonumber(str:match("num1|([-%d%.]+)")) and tonumber(str:match("num2|([-%d%.]+)")) then
            pointss = "+"
            cal1, cal2 = tonumber(str:match("num1|([-%d%.]+)")), tonumber(str:match("num2|([-%d%.]+)"))
            total = cal1 + cal2
            say("`9Calculated `0: `4"..cal1.." `0+ `4"..cal2.." `9Result is `2"..total)
            Omori
            ("`9Calculated `0: `4"..cal1.." `0+ `4"..cal2.." `9Result is `2"..total)
            cLog("`9Calculated `0: `4"..cal1.." `0+ `4"..cal2.." `9Result is `2"..total)
            table.insert(calclog, "`0[`#"..os.date("%I:%M%p").."`0] `9Calculated `0: `4"..cal1.." `0+ `4"..cal2.." `9Result is `2"..total)
            return true
        else
            cLog("`9Please Put A Number`4!")
            Omori
            ("`9Please Put A Number`4!")
        end
    elseif str:find("buttonClicked|substract") then
        if tonumber(str:match("num1|([-%d%.]+)")) and tonumber(str:match("num2|([-%d%.]+)")) then
            pointss = "-"
            cal1, cal2 = tonumber(str:match("num1|([-%d%.]+)")), tonumber(str:match("num2|([-%d%.]+)"))
            total = cal1 - cal2
            say("`9Calculated `0: `4"..cal1.." `0- `4"..cal2.." `9Result is `2"..total)
            Omori
            ("`9Calculated `0: `4"..cal1.." `0- `4"..cal2.." `9Result is `2"..total)
            cLog("`9Calculated `0: `4"..cal1.." `0- `4"..cal2.." `9Result is `2"..total)
            table.insert(calclog, "`0[`#"..os.date("%I:%M%p").."`0] `9Calculated `0: `4"..cal1.." `0- `4"..cal2.." `9Result is `2"..total)
            return true
        else
            cLog("`9Please Put A Number`4!")
            Omori
            ("`9Please Put A Number`4!")
        end
    elseif str:find("buttonClicked|multiply") then
        if tonumber(str:match("num1|([-%d%.]+)")) and tonumber(str:match("num2|([-%d%.]+)")) then
            pointss = "x"
            cal1, cal2 = tonumber(str:match("num1|([-%d%.]+)")), tonumber(str:match("num2|([-%d%.]+)"))
            total = cal1 * cal2
            say("`9Calculated `0: `4"..cal1.." `0* `4"..cal2.." `9Result is `2"..total)
            Omori
            ("`9Calculated `0: `4"..cal1.." `0* `4"..cal2.." `9Result is `2"..total)
            cLog("`9Calculated `0: `4"..cal1.." `0* `4"..cal2.." `9Result is `2"..total)
            table.insert(calclog, "`0[`#"..os.date("%I:%M%p").."`0] `9Calculated `0: `4"..cal1.." `0* `4"..cal2.." `9Result is `2"..total)
            return true
        else
            cLog("`9Please Put A Number`4!")
            Omori
            ("`9Please Put A Number`4!")
        end
    elseif str:find("buttonClicked|divide") then
        if tonumber(str:match("num1|([-%d%.]+)")) and tonumber(str:match("num2|([-%d%.]+)")) then
            pointss = ":"
            cal1, cal2 = tonumber(str:match("num1|([-%d%.]+)")), tonumber(str:match("num2|([-%d%.]+)"))
            total = cal1 / cal2
            say("`9Calculated `0: `4"..cal1.." `0/ `4"..cal2.." `9Result is `2"..total)
            Omori
            ("`9Calculated `0: `4"..cal1.." `0/ `4"..cal2.." `9Result is `2"..total)
            cLog("`9Calculated `0: `4"..cal1.." `0/ `4"..cal2.." `9Result is `2"..total)
            table.insert(calclog, "`0[`#"..os.date("%I:%M%p").."`0] `9Calculated `0: `4"..cal1.." `0/ `4"..cal2.." `9Result is `2"..total)
            return true
        else
            cLog("`9Please Put A Number`4!")
            Omori
            ("`9Please Put A Number`4!")
        end
    elseif cmd == ("/online") then
        param = str:match("/online (%S+)")
        GET_ALTS = true
        SEARCH_ACCS = true
        ONLINE_ACCS = {}
        SEARCH_USER = param
        SendPacket(2, "action|input\n|text|/ipcheck /"..param)
        return true

    elseif cmd == "/onlinerid" then
        param = str:match("/onlinerid (%S+)")
        GET_ALTS = true
        SEARCH_ACCS = true
        ONLINE_ACCS = {}
        SEARCH_USER = param
        SendPacket(2, "action|input\n|text|/ridcheck /"..param)
        return true
    elseif cmd == ("/antipickup") then
        if not antipickup then
            antipickup = true
            cLog("`4Anti Pick Up `9is now `2Enabled`0.")
            Omori
            ("`4Anti Pick Up `9is now `2Enabled`0.")
        else
            antipickup = false
            cLog("`4Anti Pick Up `9is now `4Disabled`0.")
            Omori
            ("`4Anti Pick Up `9is now `4Disabled`0.")
        end
    elseif cmd == ("/hotkey") then
        if not autoeatchamp then
            autoeatchamp = true
            cLog("`9Hotkey Button `9is now `2Enabled`0.")
            Omori
            ("`9Hotkey Button `9is now `2Enabled`0.")
        else
            autoeatchamp = false
            cLog("`9Hotkey Button `9is now `4Disabled`0.")
            Omori
            ("`9Hotkey Button `9is now `4Disabled`0.")
        end
    elseif cmd == ("/automd") then
        if not automodage then
            automodage = true
            cLog("`9Auto `2Modage `9is now `2Enabled`0.")
            Omori
            ("`9Auto `2Modage `9is now `2Enabled`0.")
        else
            automodage = false
            cLog("`9Auto `2Modage `9is now `4Disabled`0.")
            Omori
            ("`9Auto `2Modage `9is now `4Disabled`0.")
        end
    elseif cmd == ("/relog") then
        local var = {}
        var[0] = "OnReconnect"
            
        SendVariantList(var)
        say("`9Recoooooonnectingg`4!")
        return true
    elseif cmd == ("/exit") then
        SendPacket(3, "action|quit_to_exit")
        cLog("`2Succeed `4Exit `9The World")
        return true
    elseif cmd == ("/res") then
        SendPacket(2, "action|respawn")
        say("`9Respawniiiinggg`4!")
        return true
    elseif cmd == ("/rworld") then
        local WorldName = GenerateRandomString()
        SendPacket(2, "action|input\n|text|/warp " .. WorldName)
        cLog("`2Succeed `9Joined to a `2R`4a`5n`8d`9o`bm `9World")
        return true
    elseif cmd == ("/rnick") then
        local Nick = GenerateRandomString()
        SendPacket(2, "action|input\n|text|/nick " .. Nick)
        cLog("`2Succeed `9Changed Nick to a `2R`4a`5n`8d`9o`bm `9Nick")
        return true

    elseif str:find("buttonClicked|report_") then
        local ReporterName = str:match("report_(.+)")
        if ReporterName then
            SendPacket(2, "action|input\n|text|/warpto /" .. ReporterName)
            return true
        end
        return true
    elseif cmd == "/recent" or str:find("buttonClicked|socialrecent") then
        Config.CheckRecent = true
        SendPacket(2, "action|input\n|text|/status")
        return true
    elseif cmd == "/mod" then
        Config.GetNicks = true
        SendPacket(2, "action|input\n|text|/mods")
        return true
    elseif cmd == "/reports" then
        cLog("`9Showing All Recent Reports..")
        Reports()
        return true
    elseif cmd == "/autorecycle" then
        if not autorecycle then
            autorecycle = true
            if showcmd then
                say("`bAuto Recycle `9is now `2Enabled")
            end
            cLog("`bAuto Recycle `9is now `2Enabled`0, `4BE CAREFUL THIS IS A DANGEROUS CMD!")
            Omori
            ("`bAuto Recycle `9is now `2Enabled`0, `4BE CAREFUL THIS IS A DANGEROUS CMD!")
        else
            autorecycle = false
            if showcmd then
                say("`bAuto Recycle `9is now `4Disabled")
            end
            cLog("`bAuto Recycle `9is now `4Disabled")
            Omori
            ("`bAuto Recycle `9is now `4Disabled")
        end
    elseif cmd == "/quickstorage" then
        if not quickstorage then
            quickstorage = true
            if showcmd then
                say("`bQuick `wStorage `9is now `2Enabled")
            end
            cLog("`bQuick `wStorage `9is now `2Enabled`0.")
            Omori
            ("`bQuick `wStorage `9is now `2Enabled`0.")
        else
            quickstorage = false
            if showcmd then
                say("`bQuick `wStorage `9is now `4Disabled")
            end
            cLog("`bQuick `wStorage `9is now `4Disabled")
            Omori
            ("`bQuick `wStorage `9is now `4Disabled")
        end
    elseif cmd == ("/update") or str:find("buttonClicked|socialupdate") then
        updatebar()
    elseif str:find("action|input\n|text|/viewinv") then
        local Name = str:match("action|input\n|text|/viewinv (%S+)")
        if Name and not Name:match("^%d+$") then
            SendPacket(2,"action|input\n|text|/infoex /" .. Name)
            Config.FindName = true
            return true
        end
    elseif str:find("buttonClicked|punish") then
        Config.PunishMenu = true
        SendPacket(2, "action|input\n|text|/infoex #"..str:match("buttonClicked|punish(%d+)"))
        return true
    elseif str:find("buttonClicked|pungish") then
        Config.PunishMenu = true
        SendPacket(2, "action|input\n|text|/infoex /"..str:match("buttonClicked|pungish(%g+)"))
    elseif (str:find("buttonClicked|ptape") or str:find("buttonClicked|psanc") or str:find("buttonClicked|pcurse") or str:find("buttonClicked|pban")) then
        local cmd,name = str:match("buttonClicked|(%a+)1(%g+)")
        local duration = 0
        local cmds = ""
        local days = str:match("days|(%d+)")
        local hrs = str:match("hours|(%d+)")
        local mins = str:match("minutes|(%d+)")
        local reason = str:match("reason|(.+)")
        reason = reason:gsub("^%s*(.-)%s*$", "%1")
            if str:find("buttonClicked|ptape") then
                cmds = "`4Taped"
            elseif str:find("buttonClicked|psanc") then
                cmds = "`4Sanctioned"
            elseif str:find("buttonClicked|pcurse") then
                cmds = "`4Cursed"
            elseif str:find("buttonClicked|pban") then
                cmds = "`4Banned"
            end
            if days then
                duration = duration + days*1440
            end
            if hrs then
                duration = duration + hrs*60
            end
            if mins then
                duration = duration + mins
            end
            if not reason then
                reason = ""
            end
            if str:sub(1,str:find("reason")):find("%-1") then
                duration = "-1"
            end
        SendPacket(2, "action|input\n|text|/"..cmd.." /"..name.." "..duration.." "..reason)
        cLog(""..name.." `9is `4"..cmds.." `9For `2"..duration.." `bMinutes`0, `9Reason `0: `#"..reason)
        table.insert(punishlog, "`0[`#"..os.date("%I:%M%p").."`0] `9You `4"..cmds.." `#"..name.." `9For `2"..duration.." `bMinutes`0.")
        table.insert(reasons, reason)
        local dialog = [[
add_label|small|]]..name..[[ `0Is `4]]..cmds..[[!|left|278|
add_spacer|small|
text_scaling_string|jjjjjjjjjjjjjjjjjjjjjjjjjj|
add_textbox|]]..name..[[ `9is `4]]..cmds..[[ `9For `4]]..duration..[[ `#Minutes`0.|
add_textbox|`9Reason `0= `b]]..reason..[[|
add_spacer|small|
text_scaling_string|jjjjjjjjjjjjjjjjjjjjjjjjjj|
end_dialog||Cancel|
add_quick_exit||
        ]]
        CreateDialog(dialog)
        return true
    elseif str:find("buttonClicked|next") then
        if Config.CurrentPage * Config.ItemsPerPage < #Config.ItemNames then
            Config.CurrentPage = Config.CurrentPage + 1
            Inventory()
        end
    elseif str:find("buttonClicked|prev") then
        if Config.CurrentPage > 1 then
            Config.CurrentPage = Config.CurrentPage - 1
            Inventory()
        end
    elseif str:find("buttonClicked|sort_low_to_high") then
        Config.SortAscending = true
        SortItems()
        Inventory()
    elseif str:find("buttonClicked|sort_high_to_low") then
        Config.SortAscending = false
        SortItems()
        Inventory()
    elseif str:find("buttonClicked|sendbgl") then
        SendPacket(2, "action|input\n|text|`0[ `cAsh `0] `b"..Config.UserName.." `9has `4"..totalworth.." `eBGLS`0.")
    elseif str:find("buttonClicked|sendblgl1") then
        localblgl1 = localblgl * 100
        totalbp = localbgl + localblgl1
        SendPacket(2, "action|input\n|text|`0[ `cAsh `0] `b"..Config.UserName.."`0's `9Bank `0: `4"..bankk.." `eBGLS`0, `9Backpack `0: `4"..totalbp.." `eBGLS`0, `9Total `0: `4"..totalworth.." `eBGLS`0.")
    elseif str:find("buttonClicked|inventory_locate") then
        local InventoryTargetItem = str:match("InventoryTargetItem|(.*)")
        InventoryTargetItem = InventoryTargetItem:match("^%s*(.-)%s*$")
        local searchResult = "No item found"
        for i, itemName in ipairs(Config.ItemNames) do
            itemName = itemName:match("^%s*(.-)%s*$")
            if itemName:lower():find(InventoryTargetItem:lower(), 1, true) then
                searchResult = itemName .. " -`9 " .. Config.ItemCounts[i]
                break
            end
        end
        Inventory(searchResult)
    elseif cmd == ("/reme") then
        if reme == false then
            reme = true
            qeme = false
            leme = false
            cLog("`eREME `9Mode is now `2Enabled`0.")
            say("`eREME `9Mode is now `2Enabled`0.")
        else 
            reme = false
            qeme = false
            leme = false
            cLog("`eREME `9Mode is now `4Disabled`0.")
            say("`eREME `9Mode is now `4Disabled`0.")
        end
        return true
    elseif cmd == ("/qeme") then
        if qeme == false then
            qeme = true
            reme = false
            leme = false
            cLog("`cQEME `9Mode is now `2Enabled`0.")
            say("`cQEME `9Mode is now `2Enabled`0.")
        else 
            reme = false
            qeme = false
            leme = false
            cLog("`cQEME `9Mode is now `4Disabled`0.")
            say("`cQEME `9Mode is now `4Disabled`0.")
        end
        return true
    elseif cmd == ("/dmode") then
        if not putdonate then 
            putdonate = true
            cLog("`eDonation `9Mode is now `2Enabled`0")
        else
            putdonate = false
            boxx = 0
            boxy = 0
            cLog("`eDonation `9Mode is now `4Disabled`0.")
        end
        return true
    elseif str:find("/pb (%d+)") then
        count = str:match("/pb (%d+)")
        if putdonate then
            if tonumber(count) then
                if GetItem(7188) >= tonumber(count) then
                    SendPacket(2, "action|dialog_return\ndialog_name|donate_item|\nx|"..boxx.."|\ny|"..boxy.."|\nitem|7188|\ndoncount|"..count.."|\noptNote|")
                else
                    cLog("`4You dont have the Amount of `eBlue Gem Lock`4!")
                    Omori
                    ("`4You dont have the Amount of `eBlue Gem Lock`4!")
                end 
            else
                cLog("`4You must specify the Amount")
                Omori
                ("`4You must specify the Amount")
            end
        else
            cLog("`4Turn `2ON `e/dmode first")
            Omori
            ("`4You must specify the Amount")
        end
        return true
    elseif str:find("/pd (%d+)") then
        count = str:match("/pd (%d+)")
        if putdonate then
            if tonumber(count) then
                if GetItem(1796) >= tonumber(count) then
                    SendPacket(2, "action|dialog_return\ndialog_name|donate_item|\nx|"..boxx.."|\ny|"..boxy.."|\nitem|1796|\ndoncount|"..count.."|\noptNote|")
                else
                    cLog("`4You dont have the Amount of `cDiamond Locks`4!")
                    Omori
                    ("`4You dont have the Amount of `cDiamond Locks`4!")
                end 
            else
                cLog("`4You must specify the Amount")
                Omori
                ("`4You must specify the Amount")
            end
        else
            cLog("`4Turn `2ON `e/dmode first")
        end
        return true
    elseif str:find("/pbl (%d+)") then
        count = str:match("/pbl (%d+)")
        if putdonate then
            if tonumber(count) then
                if GetItem(11550) >= tonumber(count) then
                    SendPacket(2, "action|dialog_return\ndialog_name|donate_item|\nx|"..boxx.."|\ny|"..boxy.."|\nitem|11550|\ndoncount|"..count.."|\noptNote|")
                else
                    cLog("`4You dont have the Amount of `bBlack Gem Locks`4!")
                    Omori
                    ("`4You dont have the Amount of `bBlack Gem Locks`4!")
                end 
            else
                cLog("`4You must specify the Amount")
                Omori
                ("`4You must specify the Amount")
            end
        else
            cLog("`4Turn `2ON `e/dmode first")
            Omori
            ("`4Turn `2ON `e/dmode first")
        end
        return true
    elseif str:find("/td (%d+)") then
        count = str:match("/td (%d+)")
        if tonumber(count) then
            if GetItem(1796) >= tonumber(count) then
                SendPacket(2, "action|dialog_return\ndialog_name|trade\nitem_trade|1796|\nitem_count|" .. count)
                cLog("`9You've Put `4"..count.." `cDiamond Locks `9to the Trade`4!")
                SendPacket(2, "action|input\n|text|`0[ `cAsh `0] `9You've Put `4"..count.." `cDiamond Locks `9to the Trade`4!")
            else
                cLog("`4You dont have the Amount of `cDiamond Locks`4!")
                Omori
                ("`4You dont have the Amount of `cDiamond Locks`4!")
            end
        else
            cLog("`4You must specify the Amount")
            Omori
            ("`4You must specify the Amount")
        end
        return true
    elseif str:find("/tb (%d+)") then
        count = str:match("/tb (%d+)")
        if tonumber(count) then
            if GetItem(7188) >= tonumber(count) then
                SendPacket(2, "action|dialog_return\ndialog_name|trade\nitem_trade|7188|\nitem_count|" .. count)
                cLog("`9You've Put `4"..count.." `eBlue Gem Locks `9to the Trade`4!")
                SendPacket(2, "action|input\n|text|`0[ `cAsh `0] `9You've Put `4"..count.." `eBlue Gem Locks `9to the Trade`4!")
            else
                cLog("`4You dont have the Amount of `eBlue Gem Lock`4!")
                Omori
                ("`4You dont have the Amount of `eBlue Gem Lock`4!")
            end
        else
            cLog("`4You must specify the Amount")
            Omori
            ("`4You must specify the Amount")
        end
        return true
    elseif str:find("/tbl (%d+)") then
        count = str:match("/tbl (%d+)")
        if tonumber(count) then
            if GetItem(11550) >= tonumber(count) then
                SendPacket(2, "action|dialog_return\ndialog_name|trade\nitem_trade|11550|\nitem_count|" .. count)
                cLog("`9You've Put `4"..count.." `bBlack Gem Locks `9to the Trade`4!")
                SendPacket(2, "action|input\n|text|`0[ `cAsh `0] `9You've Put `4"..count.." `bBlack Gem Locks `9to the Trade`4!")
            else
                cLog("`4You dont have the Amount of `bBlack Gem Locks`4!")
                Omori
                ("`4You dont have the Amount of `bBlack Gem Locks`4!")
            end
        else
            cLog("`4You must specify the Amount")
            Omori
            ("`4You must specify the Amount")
        end
        return true
    elseif cmd == ("/takeall") then
        if putdonate then
            SendPacket(2, "action|dialog_return\ndialog_name|donate_edit|\nx|"..boxx.."|\ny|"..boxy.."|\nbuttonClicked|withdrawall")
            cLog("`2Succeed `9Retrieved All Item in The `eDonation `bBox`4!")
        else
            cLog("`4Turn `2ON `e/dmode first")
        end
        return true
    elseif cmd == ("/leme") then
        if leme == false then
            leme = true
            qeme = false
            reme = false
            cLog("`5LEME `9Mode is now `2Enabled`0.")
            say("`5LEME `9Mode is now `2Enabled`0.")
        else 
            reme = false
            qeme = false
            leme = false
            cLog("`5LEME `9Mode is now `4Disabled`0.")
            say("`5LEME `9Mode is now `4Disabled`0.")
        end
        return true
    elseif cmd == ("/shorter") then
        if not shortspin then
            shortspin = true
            cLog("`9Short Spin `9is now `2Enabled.")
        else
            shortspin = false
            cLog("`9Short Spin `9is now `4Disabled.")
        end
    elseif str:find("/wd (%d+)") then
        count = str:match("/wd (%d+)")
        c = tonumber (count)
        cty(242,1796,c)
        SendPacket(2, "action|dialog_return\ndialog_name|drop\nitem_drop|242|\nitem_count|"..count)
        cLog("`9Dropped `4"..count.."`9 World Lock")
        Omori
        ("`9Dropped `4"..count.." `9World Lock")
        say("`9Dropped `4"..count.." `9World Lock")
        return true
    elseif str:find("/dd (%d+)") then
        count = str:match("/dd (%d+)")
        c = tonumber (count)
        cty(1796,242,c)
        cty(1796,7188,c)
        SendPacket(2, "action|dialog_return\ndialog_name|drop\nitem_drop|1796|\nitem_count|"..count)
        cLog("`9Dropped `4"..count.." `cDiamond Lock")
        Omori
        ("`9Dropped `4"..count.." `cDiamond Lock")
        say("`9Dropped `4"..count.." `cDiamond Lock")
        return true
    elseif str:find("/bd (%d+)") then
        count = str:match("/bd (%d+)")
        if GetItem(7188) >= tonumber(count) then
            SendPacket(2, "action|dialog_return\ndialog_name|drop\nitem_drop|7188|\nitem_count|"..count)
        else
            cLog("`4You dont have the Amount of `eBlue Gem Lock`4!")
        end
        cLog("`9Dropped `4"..count.." `eBlue Gem Lock")
        Omori
        ("`9Dropped `4"..count.." `eBlue Gem Lock")
        say("`9Dropped `4"..count.." `eBlue Gem Lock")
        return true
    elseif str:find("/bdl (%d+)") then
        count = str:match("/bdl (%d+)")
        if GetItem(11550) >= tonumber(count) then
            SendPacket(2, "action|dialog_return\ndialog_name|drop\nitem_drop|11550|\nitem_count|"..count)
        else
            cLog("`4You dont have the Amount of `bBlack Gem Locks`4!")
        end 
        cLog("`9Dropped `4"..count.." `bBlack Gem Lock")
        Omori
        ("`9Dropped `4"..count.." `bBlack Gem Lock")
        say("`9Dropped `4"..count.." `bBlack Gem Lock")
        return true

    elseif str:find("/punish%s(%g+)") then
        param = str:match("/punish%s(%g+)")
        Config.PunishMenu = true
        SendPacket(2, "action|input\n|text|/infoex /"..param)
        cLog("`9Be Wise and Prioritize Justice When `4Punishing `9Players`4!")
        return true
    elseif cmd == ("/copy") then
        SCOPY = true
        cLog("`0WRENCH SIGN TO COPY TEXT")
        Omori
        ("`0WRENCH SIGN TO COPY TEXT")
        return true
    elseif cmd == ("/safe") then
        safesb = true
        cLog("`2Success `0Activated Fitur SAFE SB")
        Omori
        ("`2Success `0Activated Fitur SAFE SB")
        return true
    elseif str:find("/1h") then
        JUMLAH_SB = JUMLAH_SB + 20
        ALLSB = JUMLAH_SB * 3
        BERESSB = PERKIRAANBERESSB(COUNT, MULAI_SB, JUMLAH_SB, delay)
        cLog("`2Success `0+ 1Hours Time SB")
        Omori
        ("`2Success `0+ 1Hours Time SB")
        return true
    elseif cmd == ("/blue") then
        SendPacket(2,"action|dialog_return\ndialog_name|info_box\nbuttonClicked|make_bluegl")
        cLog("`2Succeed `9Converted to `4100 `eBlue Gem Locks`4!")
        SendPacket(2, "action|input\n|text|`0[ `cAsh `0] `2Succeed `9Converted to `4100 `eBlue Gem Locks`4!")
        return true
    elseif cmd == ("/black") then
        SendPacket(2,"action|dialog_return\ndialog_name|info_box\nbuttonClicked|make_bgl")
        cLog("`2Succeed `9Converted to `41 `bBlack Gem Lock`4!")
        SendPacket(2, "action|input\n|text|`0[ `cAsh `0] `2Succeed `9Converted to `41 `bBlack Gem Lock`4!")
        return true
    elseif str:find("/depo (%d+)") then
        count = str:match("/depo (%d+)")
        SendPacket(2,"action|dialog_return\ndialog_name|bank_deposit\nbgl_count|" .. count)
        cLog("`9Deposited `4"..count.." `eBlue Gem Locks`4!")
        SendPacket(2, "action|input\n|text|`0[ `cAsh `0] `9Deposited `4"..count.." `eBlue Gem Locks`4!")
        return true
    elseif str:find("/wede (%d+)") then
        count = str:match("/wede (%d+)")
        SendPacket(2,"action|dialog_return\ndialog_name|bank_withdraw\nbgl_count|" .. count)
        cLog("`9Withdrew `4"..count.." `eBlue Gem Locks`4!")
        SendPacket(2, "action|input\n|text|`0[ `cAsh `0] `9Withdrew `4"..count.." `eBlue Gem Locks`4!")
        return true
    elseif str:find("/2h") then
        JUMLAH_SB = JUMLAH_SB + 40
        ALLSB = JUMLAH_SB * 3
        BERESSB = PERKIRAANBERESSB(COUNT, MULAI_SB, JUMLAH_SB, delay)
        cLog("`2Success `0+ 2Hours Time SB")
        Omori
        ("`2Success `0+ 2Hours Time SB")
        return true
    elseif str:find("/3h") then
        JUMLAH_SB = JUMLAH_SB + 60
        ALLSB = JUMLAH_SB * 3
        BERESSB = PERKIRAANBERESSB(COUNT, MULAI_SB, JUMLAH_SB, delay)
        cLog("`2Success `0+ 3Hours Time SB")
        Omori
        ("`2Success `0+ 3Hours Time SB")
        return true
    elseif str:find("/count (%d+)") then
        SBT = str:match("/count (%d+)")
        JUMLAH_SB = tonumber(SBT)
        ALLSB = JUMLAH_SB * 3
        BERESSB = PERKIRAANBERESSB(COUNT, MULAI_SB, JUMLAH_SB, delay)
        cLog("`2Success `0Set "..SBT.." Count SB")
        Omori
        ("`2Success `0Set "..SBT.." Count SB")
        return true
    elseif str:find("/count (%d+)") then
        SBC = str:match("/count (%d+)")
        JUMLAH_SB = JUMLAH_SB + SBC
        ALLSB = JUMLAH_SB * 3
        BERESSB = PERKIRAANBERESSB(COUNT, MULAI_SB, JUMLAH_SB, delay)
        cLog("`2Success `0Set "..SBC.." Count SB")
        Omori
        ("`2Success `0Set "..SBC.." Count SB")
        return true
    elseif cmd == ("/ads") then
        if not turnads then
            turnads = true
            WORLD_SB = GetWorld().name
            AA = math.random(1,9)
            BB = math.random(1,9)
            SendPacket(2, "action|input\ntext|/nick "..NAMESB.."`"..AA.."[`"..BB..""..WORLD_SB.."`"..AA.."]")
            cLog("`2Succeed `0Set Nick "..NAMESB.."`"..AA.."[`"..BB..""..WORLD_SB.."`"..AA.."]")
            Omori
            ("`2Succeed `0Set Nick "..NAMESB.."`"..AA.."[`"..BB..""..WORLD_SB.."`"..AA.."]")
        else
            turnads = false
            SendPacket(2, "action|input\ntext|/nick")
            cLog("`2Succeed `4Reset `bNick`0, `9Back Original Nick")
            Omori
            ("`2Succeed `4Reset `bNick`0, `9Back Original Nick")
        end
        return true
    elseif str:find("buttonClicked|commandftr") then
        commandftr()
        return true
    elseif str:find("buttonClicked|spamlist") then
        spamftr()
        return true
    elseif str:find("buttonClicked|wrenchlist") then
        wrenchlist()
        return true
    elseif str:find("buttonClicked|Back1") then
        logslogs()
        return true
    elseif str:find("buttonClicked|Back2") then
        texcolor()
        return true
    elseif str:find("buttonClicked|alllogs") or str:find("action|input\n|text|/log") then
        logslogs()
        return true
    elseif str:find("buttonClicked|Resetbot") then
        botlog = {}
        logbot()
        return true
    elseif str:find("buttonClicked|Resetban") then
        modss.bans = {}
        logbans()
        return true
    elseif str:find("buttonClicked|Resetcurse") then
        modss.curses = {}
        logcurse()
        return true
    elseif str:find("buttonClicked|Resetducttape") then
        modss.ductTapes = {}
        logducttape()
        return true
    elseif str:find("buttonClicked|Resetspk") then
        modss.spks = {}
        logspk()
        return true
    elseif str:find("buttonClicked|Resetmodchat") then
        modss.modchats = {}
        logmodchat()
        return true
    elseif str:find("buttonClicked|Resetnuked") then
        modss.nukeds = {}
        lognuked()
        return true
    elseif str:find("buttonClicked|Resetunbankey") then
        modss.unbankey = {}
        logunbankey()
        return true
    elseif str:find("buttonClicked|Resetsanc") then
        modss.sanctioneds = {}
        logsanc()
        return true
    elseif str:find("buttonClicked|Resetsmashlock") then
        modss.smashLocks = {}
        logsmashlock()
        return true
    elseif str:find("buttonClicked|resetmodlogs") then
        modss.modchats = {}
        modss.bans = {}
        modss.ductTapes = {}
        modss.curses = {}
        modss.sanctioneds = {}
        modss.nukeds = {}
        modss.smashLocks = {}
        modss.spks = {}
        modss.unbankey = {}
        modlogs()
    elseif str:find("buttonClicked|enablemodlogs") then
        if not modlogss then
            modlogss = true
            modlogs()
            cLog("`bMod Logs `9is Now `2Enabled`4! WARNING MIGHT CAUSE SOME LAG OR CRASH")
        else
            modlogss = false
            modlogs()
            cLog("`bMod Logs `9is Now `4Disabled`4`0.")
        end
        return true
    elseif str:find("buttonClicked|Backmod") then
        modlogs()
        return true
    elseif str:find("buttonClicked|modlogss") or str:find("action|input\n|text|/modlog") then
        modlogs()
        return true
    elseif str:find("buttonClicked|calculator") or str:find("action|input\n|text|/calculator") then
        calculator()
        return true
    elseif str:find("buttonClicked|calclog") or str:find("action|input\n|text|/calclog") then
        logcalc()
        return true
    elseif str:find("buttonClicked|botlog") or str:find("action|input\n|text|/botlog") then
        logbot()
        return true
    elseif str:find("buttonClicked|blacklists") or str:find("action|input\n|text|/blacklist") then
        blacklist()
        return true
    elseif str:find("buttonClicked|banlogs") or str:find("action|input\n|text|/banlog") then
        logbans()
        return true
    elseif str:find("buttonClicked|curselogs") or str:find("action|input\n|text|/curselog") then
        logcurse()
        return true
    elseif str:find("buttonClicked|ducttapelogs") or str:find("action|input\n|text|/tapelog") then
        logducttape()
        return true
    elseif str:find("buttonClicked|spklogs") or str:find("action|input\n|text|/spklog") then
        logspk()
        return true
    elseif str:find("buttonClicked|modchatlogs") or str:find("action|input\n|text|/modchatlog") then
        logmodchat()
        return true
    elseif str:find("buttonClicked|smashlocklogs") or str:find("action|input\n|text|/smashlog") then
        logsmashlock()
        return true
    elseif str:find("buttonClicked|sanctionedlogs") or str:find("action|input\n|text|/sanclog") then
        logsanc()
        return true
    elseif str:find("buttonClicked|nukedlogs") or str:find("action|input\n|text|/nukedlog") then
        lognuked()
        return true
    elseif str:find("buttonClicked|unbankeylogs") or str:find("action|input\n|text|/unbankeylog") then
        logunbankey()
        return true
    elseif str:find("buttonClicked|texcolor") or str:find("action|input\n|text|/colorlist") then
        texcolor()
        return true
    elseif str:find("buttonClicked|texemoji") or str:find("action|input\n|text|/textemoji") then
        texmoji()
        return true
    elseif str:find("buttonClicked|colorcmd") or str:find("action|input\n|text|/colorcmd") then
        colorcmd()
        return true
    elseif str:find("buttonClicked|logcollect") or str:find("action|input\n|text|/collectlog") then
        logcollect(collectlog)
        return true
    elseif str:find("buttonClicked|logdrop") or str:find("action|input\n|text|/droplog") then
        logdrop(droplog)
        return true
    elseif str:find("buttonClicked|logreciv") or str:find("action|input\n|text|/reclog") then
        logreciv(recivlog)
        return true
    elseif str:find("buttonClicked|logdonet") or str:find("action|input\n|text|/donatelog") then
        logdonet(donetlog)
        return true
    elseif str:find("buttonClicked|logchat") or str:find("action|input\n|text|/chatlog") then
        logchat(chatlog)
        return true
    elseif str:find("buttonClicked|logtrade") or str:find("action|input\n|text|/tradelog") then
        logtrade(tradelog)
        return true
    elseif str:find("buttonClicked|logfake") or str:find("action|input\n|text|/fakelog") then
        logfake(fakelog)
        return true
    elseif str:find("buttonClicked|logwheel") or str:find("action|input\n|text|/wheellog") then
        logwheel(wheellog)
        return true
    elseif str:find("buttonClicked|logpunish") or str:find("action|input\n|text|/punishlog") then
        logpunish(punishlog)
        return true
    elseif str:find("buttonClicked|noeffect") then
        textcolor = false
        textemoji = false
        autoemoji = false
        autocolor = false
        autowatermark = false
        watermark = ""
        conpikcolor = ""
        conpikemoji = ""
        texcolor()
        return true
    elseif str:find("buttonClicked|randomemoji") then
        textemoji = true
        autoemoji = false
        texcolor()
        return true
    elseif str:find("buttonClicked|randomcolor") then
        autocolor = false
        textcolor = true
        texcolor()
        return true
    elseif str:find("buttonClicked|randomboth") then
        autocolor = false
        textcolor = true
        textemoji = true
        autoemoji = false
        texcolor()
        return true
    elseif str:find("buttonClicked|noemojicolor") then
        textcolor = false
        textemoji = false
        autoemoji = false
        autocolor = false
        texcolor()
        return true
    elseif str:find("buttonClicked|rsetlog") then
        vanishlog = {}
        recivlog = {}
        wheellog = {}
        fakelog = {}
        collectlog = {}
        droplog = {}
        donetlog = {}
        chatlog = {}
        punishlog = {}
        reasons = {}
        tradelog = {}
        logslogs()
        return true
    elseif str:find("buttonClicked|Reset1") then
        collectlog = {}
        logcollect(collectlog)
        return true
    elseif str:find("buttonClicked|Resetcalc") then
        calclog = {}
        logcalc(calclog)
        return true
    elseif str:find("buttonClicked|Reset2") then
        droplog = {}
        logdrop(droplog)
        return true
    elseif str:find("buttonClicked|Reset1") then
        collectlog = {}
        logcollect(collectlog)
        return true
    elseif str:find("buttonClicked|puunishreset") then
        punishlog = {}
        reasons = {}
        logpunish(punishlog)
        return true
    elseif str:find("buttonClicked|Reset4") then
        donetlog = {}
        logdonet(donetlog)
        return true
    elseif str:find("buttonClicked|Resetchat") then
        chatlog = {}
        logchat(chatlog)
        return true
    elseif str:find("buttonClicked|Resettradelog") then
        tradelog = {}
        logtrade(chattrade)
        return true
    elseif str:find("buttonClicked|Reset5") then
        fakelog = {}
        logfake(fakelog)
        return true
    elseif str:find("buttonClicked|Reset6") then
        wheellog = {}
        logwheel(wheellog)
        return true
    elseif str:find("buttonClicked|logvanish") or str:find("action|input\n|text|/vanishlog") then
        logvanish(vanishlog)
        return true
    elseif str:find("buttonClicked|Reset7") then
        vanishlog = {}
        logvanish(vanishlog)
        return true
    elseif str:find("buttonClicked|Reset9") then
        recivlog = {}
        logreciv(recivlog)
        return true
    elseif str:find("buttonClicked|resetcolor") then
        autocolor = false
        conpikcolor = ""
        texcolor()
        return true
    elseif str:find("buttonClicked|resetemoji1") then
        autoemoji = false
        conpikemoji = ""
        texmoji()
        return true
    elseif str:find("buttonClicked|resetcolr1") then
        autocolor = false
        conpikcolor = ""
        colorcmd()
        return true
    elseif str:find("action|input\n|text|/nocolor") then
        autocolor = false
        conpikcolor = ""
        cLog("`9Back To `0Default `cColor `9Text")
        return true
    elseif str:find("action|input\n|text|/noemoji") then
        autoemoji = false
        conpikemoji = ""
        cLog("`9Back To `4No `bEmoji `9Text")
        return true
    elseif str:find("buttonClicked|sblist") then
        sblist()
        return true
    elseif str:find("buttonClicked|donatelist") then
        donatelist()
        return true
    elseif str:find("buttonClicked|tradelist") then
        tradelist()
        return true
    elseif str:find("buttonClicked|Back??") then
        menubar()
        return true
    elseif str:find("buttonClicked|gamblinglist") then
        gamblinglist()
        return true
    elseif str:find("buttonClicked|telephone") then
        telephone()
        return true
    elseif str:find("/cv") then
        if not cbgl then
            cbgl = true
            buybgl = false
            buydl = false
            buychamp = false
            cLog("`9Wrench Telephone to Auto Change `cDL`9 is now `2Enabled`0.")
            if showcmd then
                SendPacket(2, "action|input\n|text|`0[ `cAsh `0] `9Auto Wrench to Change `cDL `9to `eBGL `9Is `2Enabled`0.")
            end
        else
            cbgl = false
            cLog("`9Wrench Telephone to Auto Change `cDL`9 is now `4Disabled`0.")
            if showcmd then
                SendPacket(2, "action|input\n|text|`0[ `cAsh `0] `9Auto Wrench to Change `cDL `9to `eBGL `9Is `4Disabled`0.")
            end
        end
        return true
    elseif cmd == ("/buybgl") then
        if not buybgl then
            buybgl = true
            cbgl = false
            buydl = false
            buychamp = false
            cLog("`9Wrench Telephone to Buy `eBlue Gem Lock `9is now `2Enabled`0.")
            if showcmd then
                SendPacket(2, "action|input\n|text|`0[ `cAsh `0] `9Wrench Telephone to Buy `eBGL `9Is `2Enabled`0.")
            end
        else
            buybgl = false
            cLog("`9Wrench Telephone to Buy `eBlue Gem Lock `9is now `4Disabled`0.")
            if showcmd then
                SendPacket(2, "action|input\n|text|`0[ `cAsh `0] `9Wrench Telephone to Buy `eBGL `9Is `4Disabled`0.")
            end
        end
        return true
    elseif cmd == ("/turnchat") or str:find("buttonClicked|enablechat") then
        if not chatlogs then
            chatlogs = true
            cLog("`eWorld Chat `bLogs `9is now `2Enabled`0, `4WARNING! MIGHT CAUSED A LAG`4!!")
            Omori
            ("`eWorld Chat `bLogs `9is now `2Enabled`0, `4WARNING! MIGHT CAUSED A LAG`4!!")
        else
            chatlogs = false
            cLog("`eWorld Chat `bLogs `9is now `4Disabled`0.")
            Omori
            ("`eWorld Chat `bLogs `9is now `4Disabled`0.")
        end
        return true
    elseif cmd == ("/turntrade") or str:find("buttonClicked|enabletrade") then
        if not tradelogs then
            tradelogs = true
            cLog("`bTrade Logs `9is now `2Enabled`0, `4WARNING! MIGHT CAUSED A LAG`4!!")
            Omori
            ("`bTrade Logs `9is now `2Enabled`0, `4WARNING! MIGHT CAUSED A LAG`4!!")
        else
            tradelogs = false
            cLog("`bTrade Logs `9is now `4Disabled`0.")
            Omori
            ("`bTrade Logs `9is now `4Disabled`0.")
        end
        return true
    elseif cmd == ("/buychamp") then
        if not buychamp then
            buychamp = true
            buybgl = false
            cbgl = false
            buydl = false
            cLog("`9Wrench Telephone to Buy `2Champagne `9is now `2Enabled`0.")
            if showcmd then
                SendPacket(2, "action|input\n|text|`0[ `cAsh `0] `9Wrench Telephone to Buy `2Champagne `9is now `2Enabled`0.")
            end
        else
            buychamp = false
            cLog("`9Wrench Telephone to Buy `2Champagne `9is now `4Disabled`0.")
            if showcmd then
                SendPacket(2, "action|input\n|text|`0[ `cAsh `0] `9Wrench Telephone to Buy `2Champagne `9is now `4Disabled`0.")
            end
        end
        return true
    elseif cmd == ("/buydl") then
        if not buydl then
            buydl = true
            buychamp = false
            buybgl = false
            cbgl = false
            cLog("`9Wrench Telephone to Buy `cDiamond lock `9is now `2Enabled`0.")
            if showcmd then
                SendPacket(2, "action|input\n|text|`0[ `cAsh `0] `9Wrench Telephone to Buy `cDL `9is now `2Enabled`0.")
            end
        else
            buydl = false
            cLog("`9Wrench Telephone Buy `cDiamond lock `9is now `4Disabled`0.")
            if showcmd then
                SendPacket(2, "action|input\n|text|`0[ `cAsh `0] `9Wrench Telephone to Buy `cDL `9is now `4Disabled`0.")
            end
        end
        return true
    elseif cmd == ("/showcmd") then
        if not showcmd then
            showcmd = true
            cLog("`9Show Command is now `2Enabled`0.")
            SendPacket(2, "action|input\n|text|`0[ `cAsh `0] `9Show Command is now `2Enabled`0.")
        else
            showcmd = false
            cLog("`9Show Command is now `4Disabled`0.")
            SendPacket(2, "action|input\n|text|`0[ `cAsh `0] `9Show Command is now `4Disabled`0.")
        end
        return true
    elseif cmd == ("/solo") then
        if LONELY == false then
            LONELY = true
            SendPacket(2, "action|dialog_return\ndialog_name|cheats\ncheck_lonely|1\ncheck_Antibounce|1")
            cLog("`2Success `0hide player")
            Omori
            ("`2Success `0hide player")
        else
            LONELY = false
            SendPacket(2, "action|dialog_return\ndialog_name|cheats\ncheck_lonely|0\ncheck_Antibounce|1")
            cLog("`2Success `0unhide player")
            Omori
            ("`2Success `0unhide player")
            return true
        end
    elseif str:find("/wdone (.+)") then
        DONE_WORLD = str:match("/wdone (.+)")
        WDON = true
        cLog("`9Done World SB Has Been Set Into `w: "..DONE_WORLD)
        Omori
        ("`9Done World SB Has Been Set Into `w: "..DONE_WORLD)
        return true
    elseif str:find("/start") then
        STARTSB = true
        cLog("`2STARTING `0SUPERBROADCAST")
        Omori
        ("`2STARTING `0SUPERBROADCAST")
        return true
    elseif cmd == ("/stop") then
        STARTSB = false
        cLog("`4STOPING `0SUPERBROADCAST")
        Omori
        ("`4STOPING `0SUPERBROADCAST")
        return true
    elseif str:find("/lineall (.+)") then
        line1 = str:match("/lineall (.+)")
        line2 = str:match("/lineall (.+)")
        line3 = str:match("/lineall (.+)")
        gassdb = true
        cLog("`4All `2SDB `9Line `9Set to `0= "..line1)
        Omori
        ("`4All `2SDB `9Line `9Set to `0= "..line1)
    elseif str:find("/sdbtime") then
        count = str:match("/sdbtime (%d+)")
        if tonumber(count) then
            timercount = count
            settimer = true
            sdbtimer = timercount * 60000
            totaldelay = 5 + timercount
            cLog("`2SDB `9Timer Set To `#"..timercount.." `bMinutes`0.")
        else
            Omori
            ("`9Delay Set to Normal, `#/sdbtime `0(`4amount`0) `9to Set Extra Delay Again`0.")
            totaldelay = 5
            timercount = 0
            cLog("`9Delay Set to Normal, `#/sdbtime `0(`4amount`0) `9to Set Extra Delay Again`0.")
        end
    elseif str:find("/sdbstart") then
        count = str:match("/sdbstart (%d+)")
        if tonumber(count) then
            if gassdb then
                startsdb = true
                sdbamount = count
                if not settimer then
                    cLog("`#"..count.." `eSDB with `9Normal Delay `9is `2Starting`0.")
                else
                    cLog("`#"..count.." `eSDB with `#"..timercount.." `bMinutes `4Extra Delay `9is `2Starting`0.")
                end
                if settimer then
                    SendPacket(2, "action|input\n|text|`0[ `cAsh `0] `#"..count.." `eSDB with `#"..timercount.." `bMinutes `4Extra Delay `9is `2Starting`0.")
                else
                    SendPacket(2, "action|input\n|text|`0[ `cAsh `0] `#"..count.." `eSDB with `9Normal Delay `9is `2Starting`0.")
                end
            else
                cLog("`9Please `4Set `2SDB `9Line 1`0,`92`0,`93 with `#/line1`0,`#/line2`0,`#/line3`0.")
                Omori
                ("`9Please `4Set `2SDB `9Line 1`0,`92`0,`93 with `#/line1`0,`#/line2`0,`#/line3`0.")
            end
        else
            cLog("`4Please Set an Amount of How Much `eSDB `4To Start!")
            Omori
            ("`4Please Set an Amount of How Much `eSDB `4To Start!")
        end
    elseif cmd == ("/f") then
        SendPacket(2, "action|input\n|text|/vinvis")
        return true
    elseif cmd == ("/wrp") then
        if not pull then
            pull = true
            kick = false
            ban = false
            cLog("`9Wrench Pull `2Activated")
        else
            pull = false
            kick = false
            ban = false
            cLog("`9Wrench Pull `4Nonactivated")
        end
    elseif cmd == ("/antifreeze") then
        if not antifreeze then
            antifreeze = true
            cLog("`9Anti `cFreeze `9is now `2Enabled`0.")
        else
            antifreeze = false
            cLog("`9Anti `cFreeze `9is now `4Disabled`0.")
        end
    elseif cmd == ("/wrk") then
        if not kick then
            pull = false
            kick = true
            ban = false
            cLog("`9Wrench Kick `2Activated")
        else
            pull = false
            kick = false
            ban = false
            cLog("`9Wrench Kick `4Nonactivated")
        end
    elseif cmd == ("/wrb") then
        if not ban then
            pull = false
            kick = false
            ban = true
            cLog("`9Wrench Ban `2Activated")
        else
            pull = false
            kick = false
            ban = false
            cLog("`9Wrench Ban `4Nonactivated")
        end
    elseif str:find("buttonClicked|pungish") then
        Config.PunishMenu = true
        SendPacket(2, "action|input\n|text|/infoex /"..str:match("buttonClicked|pungish(%g+)"))
    elseif str:find("buttonClicked|secban") then
        SendPacket(2, "action|input\n|text|/pban /"..str:match("buttonClicked|secban(%g+)").." 1440 Secure Ban")
    elseif str:find("buttonClicked|secsanc") then
        SendPacket(2, "action|input\n|text|/psanc /"..str:match("buttonClicked|secsanc(%g+)").." 1440 Secure Sanc")
    elseif str:find("action|wrench\n|netid|(%d+)") then 
        id = str:match("action|wrench\n|netid|(%d+)")
        for _, player in pairs(GetPlayerList()) do
            if player.netid == tonumber(id) then
                if pull == true then
                    SendPacket(2,"action|dialog_return\ndialog_name|popup\nnetID|"..id.."|\nbuttonClicked|pull")
                    Omori
                    ("`9Pulled `9"..player.name)
                    SendPacket(2, "action|input\n|text|`0[ `cAsh `0] `9Gass?? "..player.name.."")
                    return true
                elseif kick == true then
                    SendPacket(2,"action|dialog_return\ndialog_name|popup\nnetID|"..id.."|\nbuttonClicked|kick")
                    Omori
                    ("`9Kicked `9"..player.name)
                    return true
                elseif ban == true then
                    SendPacket(2,"action|dialog_return\ndialog_name|popup\nnetID|"..id.."|\nbuttonClicked|world_ban")
                    Omori
                    ("`4World Banned `9"..player.name)
                    return true
                end
            end
        end
    elseif textemoji or textcolor or autowatermark or autoemoji or autocolor then
        if str:find("action|input\n|text|/(.+)") then
        elseif str:find("action|input\n|text|(.+)") then
            text = str:match("action|input\n|text|(.+)")
            randomemo = emoji[math.random(#emoji)]
            randomcolor = colors[math.random(#colors)]
            if textemoji and not textcolor and not autocolor and not autoemoji and not autowatermark then
                SendPacket(2,"action|input\n|text|".. randomemo .." : " .. text)

            elseif textcolor and not textemoji and not autocolor and not autoemoji and not autowatermark then
                SendPacket(2,"action|input\n|text|`".. randomcolor .. text)

            elseif textcolor and textemoji and not autocolor and not autoemoji and not autowatermark then
                SendPacket(2,"action|input\n|text|".. randomemo .." : `".. randomcolor .. text)

            elseif textemoji and autocolor and not textcolor and not autoemoji and not autowatermark then
                SendPacket(2,"action|input\n|text|".. randomemo .." : ".. conpikcolor .. text)

            elseif textcolor and autoemoji and not textemoji and not autowatermark and not autocolor then
                SendPacket(2,"action|input\n|text|".. conpikemoji .." : `".. randomcolor .. text)

            elseif autowatermark and textcolor and autoemoji and not autocolor and not textemoji then
                SendPacket(2,"action|input\n|text|".. watermark .." ".. conpikemoji .." : `".. randomcolor .. text)

            elseif autowatermark and textemoji and autocolor and not autoemoji and not textcolor then
                SendPacket(2,"action|input\n|text|".. watermark .." ".. randomemo .." : ".. conpikcolor .. text)
                
            elseif autowatermark and textcolor and textemoji and not autoemoji and not autocolor then
                SendPacket(2,"action|input\n|text|".. watermark .." ".. randomemo .." : `".. randomcolor .. text)

            elseif autowatermark and textcolor and not autocolor and not textemoji and not autoemoji then
                SendPacket(2,"action|input\n|text|".. watermark .." `".. randomcolor .. text)

            elseif autowatermark and textemoji and not autocolor and not textcolor and not autoemoji then
                SendPacket(2,"action|input\n|text|".. watermark .." ".. randomemo .." : " .. text)

            elseif autowatermark and not autocolor and not autoemoji and not autoemoji and not autocolor then
                SendPacket(2,"action|input\n|text|".. watermark .." ".. text)

            elseif autoemoji and autowatermark and not autocolor and not textemoji and not textcolor then
                SendPacket(2,"action|input\n|text|".. watermark .." ".. conpikemoji .." : " .. text)

            elseif autoemoji and not autowatermark and not autocolor and not textemoji and not textcolor then
                SendPacket(2,"action|input\n|text|".. conpikemoji .." : " .. text)

            elseif autocolor and not autoemoji and not autowatermark and not textemoji and not textcolor then
                SendPacket(2,"action|input\n|text|".. conpikcolor .. text)

            elseif autocolor and autowatermark and not autoemoji and not textemoji and not textcolor then
                SendPacket(2,"action|input\n|text|".. watermark .." ".. conpikcolor .. text)

            elseif autoemoji and autocolor and not autowatermark and not textemoji and not textcolor then
                SendPacket(2,"action|input\n|text|".. conpikemoji .." : " .. conpikcolor .. text)

            elseif autoemoji and autocolor and autowatermark and not textemoji and not textcolor then
                SendPacket(2,"action|input\n|text|".. watermark .." ".. conpikemoji .." : " .. conpikcolor .. text)
            end
            return true
        end
    end
    if str:find("buttonClicked|redcolor") or str:find("action|input\n|text|/color4") then
        autocolor = true
        textcolor = false
        conpikcolor = "`4"
        cLog("`9Set `cColor `cText `9to `0= `4Red`4!")
    elseif str:find("buttonClicked|brightred") or str:find("action|input\n|text|/color@") then
        autocolor = true
        textcolor = false
        conpikcolor = "`@"
        cLog("`9Set `cColor `cText `9to `0= `@Bright Red`4!")
    elseif str:find("buttonClicked|verypalepink") or str:find("action|input\n|text|/color&") then
        autocolor = true
        textcolor = false
        conpikcolor = "`&"
        cLog("`9Set `cColor `cText `9to `0= `&Very Pale Pink`4!")
    elseif str:find("buttonClicked|pink") or str:find("action|input\n|text|/colorp") then
        autocolor = true
        textcolor = false
        conpikcolor = "`p"
        cLog("`9Set `cColor `cText `9to `0= `pPink`4!")
    elseif str:find("buttonClicked|pinkypurple") or str:find("action|input\n|text|/color5") then
        autocolor = true
        textcolor = false
        conpikcolor = "`5"
        cLog("`9Set `cColor `cText `9to `0= `5Pinky Purple`4!")
    elseif str:find("buttonClicked|white") or str:find("action|input\n|text|/colorw") then
        autocolor = true
        conpikcolor = "`w"
        cLog("`9Set `cColor `cText `9to `0= `wWhite`4!")
    elseif str:find("buttonClicked|darkblue") or str:find("action|input\n|text|/colorq") then
        autocolor = true
        textcolor = false
        conpikcolor = "`q"
        cLog("`9Set `cColor `cText `9to `0= `qDark Blue`4!")
    elseif str:find("buttonClicked|blue") or str:find("action|input\n|text|/colore") then
        autocolor = true
        textcolor = false
        conpikcolor = "`e"
        cLog("`9Set `cColor `cText `9to `0= `eBlue`4!")
    elseif str:find("buttonClicked|cyan") or str:find("action|input\n|text|/colorc") then
        autocolor = true
        textcolor = false
        conpikcolor = "`c"
        cLog("`9Set `cColor `cText `9to `0= `cCyan`4!")
    elseif str:find("buttonClicked|lightcyan") or str:find("action|input\n|text|/color1") then
        autocolor = true
        textcolor = false
        conpikcolor = "`1"
        cLog("`9Set `cColor `cText `9to `0= `1Light Cyan`4!")
    elseif str:find("buttonClicked|brightcyan") or str:find("action|input\n|text|/color!") then
        autocolor = true
        textcolor = false
        conpikcolor = "`!"
        cLog("`9Set `cColor `cText `9to `0= `!Bright Cyan`4!")
    elseif str:find("buttonClicked|orange") or str:find("action|input\n|text|/color8") then
        autocolor = true
        textcolor = false
        conpikcolor = "`8"
        cLog("`9Set `cColor `cText `9to `0= `8Orange`4!")
    elseif str:find("buttonClicked|dreamsicle") or str:find("action|input\n|text|/coloro") then
        autocolor = true
        textcolor = false
        conpikcolor = "`o"
        cLog("`9Set `cColor `cText `9to `0= `oDreamsicle`4!")
    elseif str:find("buttonClicked|green") or str:find("action|input\n|text|/color2") then
        autocolor = true
        textcolor = false
        conpikcolor = "`2"
        cLog("`9Set `cColor `cText `9to `0= `2Green!")
        elseif str:find("buttonClicked|lightgreen") or str:find("action|input\n|text|/color^") then
        autocolor = true
        textcolor = false
        conpikcolor = "`^"
        cLog("`9Set `cColor `cText `9to `0= `^Light Green`4!")
    elseif str:find("buttonClicked|palegreen") or str:find("action|input\n|text|/colorr") then
        autocolor = true
        textcolor = false
        conpikcolor = "`r"
        cLog("`9Set `cColor `cText `9to `0= `rPaleGreen`4!")
    elseif str:find("buttonClicked|mediumgreen") or str:find("action|input\n|text|/colort") then
        autocolor = true
        textcolor = false
        conpikcolor = "`t"
        cLog("`9Set `cColor `cText `9to `0= `tMediumGreen`4!")
    elseif str:find("buttonClicked|yellow") or str:find("action|input\n|text|/color9") then
        autocolor = true
        textcolor = false
        conpikcolor = "`9"
        cLog("`9Set `cColor `cText `9to `0= `9Yellow`4!")
    elseif str:find("buttonClicked|paleyellow") or str:find("action|input\n|text|/color$") then
        autocolor = true
        textcolor = false
        conpikcolor = "`$"
        cLog("`9Set `cColor `cText `9to `0= `$Pale Yellow`4!")
    elseif str:find("buttonClicked|brightpurple") or str:find("action|input\n|text|/color#") then
        autocolor = true
        textcolor = false
        conpikcolor = "`#"
        cLog("`9Set `cColor `cText `9to `0= `#Bright Purple`4!")
    elseif str:find("buttonClicked|brown") or str:find("action|input\n|text|/color6") then
        autocolor = true
        textcolor = false
        conpikcolor = "`6"
        cLog("`9Set `cColor `cText `9to `0= `6Brown`4!")
    elseif str:find("buttonClicked|black") or str:find("action|input\n|text|/colorb") then
        autocolor = true
        textcolor = false
        conpikcolor = "`b"
        cLog("`9Set `cColor `cText `9to `0= `bBlack`4!")
    elseif str:find("buttonClicked|darkgrey") or str:find("action|input\n|text|/colora") then
        autocolor = true
        textcolor = false
        conpikcolor = "`a"
        cLog("`9Set `cColor `cText `9to `0= `aDark Grey`4!")
    elseif str:find("buttonClicked|mediumgray") or str:find("action|input\n|text|/colors") then
        autocolor = true
        textcolor = false
        conpikcolor = "`s"
        cLog("`9Set `cColor `cText `9to `0= `sMedium Grey`4!")
    elseif str:find("action|input\n|text|/setemoji (.+)") then
        conpikemoji = str:match("/setemoji (.+)")
        textemoji = false
        autoemoji = true
        cLog("`9Set `bEmoji `cText `9to `0= "..conpikemoji.."`4!")
    elseif str:find("action|input\n|text|/watermark (.+)") then
        watermark = str:match("/watermark (.+)")
        autowatermark = true
        cLog("`#Watermark `cText `9Set to `0= "..watermark.."`4!")
    elseif str:find("action|input\n|text|/nowatermark") then
        if str:match("action|input\n|text|/nowatermark") then
            watermark = ""
            autowatermark = false
            cLog("`#Watermark `cText `9Set to `0= `4NONE`4!")
        end
    elseif str:find("/resetlog") then
        wedeblog = {}
        depoblog = {}
        vanishlog = {}
        recivlog = {}
        wheellog = {}
        fakelog = {}
        collectlog = {}
        droplog = {}
        donatelog = {}
        donetlog = {}
        chatlog = {}
        punishlog = {}
        reasons = {}
        tradelog = {}
        logslogs()
        cLog("`9All `bLogs `9is Now Reset`0.")
            if showcmd then
                SendPacket(2, "action|input\n|text|`0[ `cAsh `0] `9All `bLogs `9is Now Reset`0.")
            end
    elseif str:find("/randomemoji") then
        if not textemoji then
            textemoji = true
            autoemoji = false
            cLog("`9Random Text `bEmoji `9is now `2Enabled`0.")
            if showcmd then
                SendPacket(2, "action|input\n|text|`0[ `cAsh `0] `9Random Text `bEmoji `9is now `2Enabled`0.")
            end
        else
            textemoji = false
            cLog("`9Random Text `bEmoji `9is now `4Disabled`0.")
            if showcmd then
                SendPacket(2, "action|input\n|text|`0[ `cAsh `0] `9Random Text `bEmoji `9is now `4Disabled`0.")
            end
        end
    
    elseif str:find("/randomcolor") then
        if not textcolor then
            textcolor = true
            autocolor = false
            cLog("`9Random Text `cColour `9is now `2Enabled`0.")
            if showcmd then
                SendPacket(2, "action|input\n|text|`0[ `cAsh `0] `9Random Text `cColour `9is now `2Enabled`0.")
            end
        else
            textcolor = false
            cLog("`9Random Text `cColour `9is now `4Disabled`0.")
            if showcmd then
                SendPacket(2, "action|input\n|text|`0[ `cAsh `0] `9Random Text `cColour `9is now `4Disabled`0.")
            end
        end
    elseif str:find("/emojicolor") then
        if not textcolor or not textemoji then
            textcolor = true
            textemoji = true
            autoemoji = false
            autocolor = false
            cLog("`9Text `cColour `9and `bEmoji `9is now `2Enabled`0.")
            if showcmd then
                SendPacket(2, "action|input\n|text|`0[ `cAsh `0] `9Text `cColour `9and `bEmoji `9is now `2Enabled`0.")
            end
        elseif textcolor or textemoji then
            textcolor = false
            textemoji = false
            cLog("`9Text `cColour `9and `bEmoji `9is now `4Disabled`0.")
            if showcmd then
                SendPacket(2, "action|input\n|text|`0[ `cAsh `0] `9Text `cColour `9and `bEmoji `9is now `4Disabled`0.")
            end
        end
    
    elseif cmd == ("/noeffect") then
        textcolor = false
        textemoji = false
        autoemoji = false
        autocolor = false
        autowatermark = false
        watermark = ""
        conpikcolor = ""
        conpikemoji = ""
        cLog("`4Removed `9All `bText `9Effect`4!")
        if showcmd then
            SendPacket(2, "action|input\n|text|`0[ `cAsh `0] `4Removed `9All `bText `9Effect`4!")
        end
    elseif cmd == "/spam" then
        if showcmd then
            SendPacket(2, "action|input\n|text|`0[ `cAsh `0] `9Set Spam is now `2Enabled`0.")
        end
        onspam = true
        autospam = true
        spamreturn = true 
        cLog("`9Set Spam is now `2Enabled`9, do /stopspam to `4Disable`0.")
        cLog("`#/sstext `9to Set Text`0.")
        SendPacket(2,"action|dialog_return\ndialog_name|cheats\ncheck_autospam|1")
        SendPacket(2, "action|input\n|text|/setspam " .. textspam)
        return true
    elseif cmd == "/stopspam" then
        onspam = false
        autospam = true
        spamreturn = true
        SendPacket(2,"action|dialog_return\ndialog_name|cheats\nuncheck_autospam|1")
        textspam = "Do /sstext to Input Spam Text"
        if showcmd then
            SendPacket(2, "action|input\n|text|`0[ `cAsh `0] `9Set Spam is now `4Disabled`0.")
        end
        cLog("`9Stop Spam is now `4Disabled`9, do /spam `9 again to `2Disable`0.")
        return true
    elseif str:find("action|input\n|text|/sstext%s+(.+)$") then
        textspam = str:match("/sstext%s+(.+)$")
        cLog("`2Spam `9Text Set to `0= "..textspam)
        if showcmd then
             SendPacket(2, "action|input\n|text|`0[ `cAsh `0] `9You Now Have Set Your `2Spam `9Text `9to `0= "..textspam.."`0.")
        end
        return true  
    elseif cmd == "/antipull" then
        if not antipull then
            antipull = true
            cLog("`9Anti Pull Feature is now `2Enabled`9, /antipull again to `4Disable`0.")
            if showcmd then
                SendPacket(2, "action|input\n|text|`0[ `cAsh `0] `9Anti Pull is now `2Enabled`0.")
            end
        else
            antipull = false
            antisuper = false
            cLog("`9Anti Pull Feature is now `4Disabled`0.")
            if showcmd then
                SendPacket(2, "action|input\n|text|`0[ `cAsh `0] `9Anti Pull is now `4Disabled`0.")
            end
        end
        return true 
    end
    return false    
end)

function getname()
    inputName = GetLocal().name
    namePos = string.find(inputName, "% ")
    if namePos then
        extractedString = string.sub(inputName, 1, namePos - 1)
        return extractedString
    else
        return inputName
    end
end

NAMESB = getname()

function KOMA(num)
    num = math.floor(num + 0.5)
    local formatted = tostring(num)
    local k = 3
    while k < #formatted do
        formatted = formatted:sub(1, #formatted - k) .. "," .. formatted:sub(#formatted - k + 1)
        k = k + 4
    end
    return formatted
end

function PERKIRAANBERESSB(COUNT, MULAI_SB, JUMLAH_SB, delay)
    if COUNT == 0 then
        return MULAI_SB + (JUMLAH_SB * delay * 60)
    else
        return MULAI_SB + ((JUMLAH_SB - COUNT) * delay * 60)
    end
end

function namebersih(str)
    local cleanedStr = string.gsub(str, "`(%S)", '')
    cleanedStr = string.gsub(cleanedStr, "`{2}|(~{2})", '')
    return cleanedStr
end

while true do
    if STARTSB then
        WORLD_SB = GetWorld().name
        SendPacket(2, "action|input\ntext|`0[ `cAsh `0] `eSB `2Activated ")
        Sleep(3000)
        SendPacket(2, "action|input\ntext|`0[ `cAsh `0] `9World `0= "..WORLD_SB.."")
        Sleep(3000)
        SendPacket(2, "action|input\ntext|`0[ `cAsh `0] `9Duration `0= "..math.floor(JUMLAH_SB*3).." Minutes!")
        Sleep(1000)
        for ikan = 1, JUMLAH_SB do
            PTIME = os.time() - MULAI_SB
            SendPacket(2, "action|input\ntext|/sb "..TEXT_SB.." `c#Omori
            ")
            COUNT = COUNT + 1
            COUNTS = COUNTS + 3
            SISA_SB = JUMLAH_SB - COUNT
            MENITS = ALLSB - COUNTS
            Sleep(1000)
            if not sbpending then
                if pakegems and not pakebgems then
                    total_sb = total_sb + 1
                    SendPacket(2, "action|input\ntext|`0[ `cAsh `0] `eSB `2Succeed`4!")
                    Sleep(5000)
                    SendPacket(2, "action|input\ntext|`0[ `cAsh `0] `9Last Used `0= `6".. KOMA(USED_GEMS) .." `2Gems`0.")
                    Sleep(5000)
                    SendPacket(2, "action|input\ntext|`0[ `cAsh `0] `9Total Used `0= `6".. KOMA(TOTAL_USED_GEMS) .." `2Gems`0.")
                    Sleep(5000)
                    SendPacket(2, "action|input\ntext|`0[ `cAsh `0] `9Total `0: `2".. COUNT .."`0/`4".. JUMLAH_SB.."`0, `4Sisa `0: `4".. SISA_SB.."`0.")
                    Sleep(5000)
                    SendPacket(2, "action|input\ntext|`0[ `cAsh `0] `2Start Time `0: `6".. os.date(" `b%I:%M %p ", MULAI_SB) .. "`0, `4End Time `0: `6".. os.date(" `b%I:%M %p ", BERESSB).."`0.")
                    Sleep(5000)
                    SendPacket(2, "action|input\ntext|`0[ `cAsh `0] `9Succeed `0: `2"..total_sb.."`0, `4Pending `0: `4"..SB_PENDING.."`0.")
                    Sleep(5000)
                elseif pakebgems and not pakegems then
                    total_sb = total_sb + 1
                    SendPacket(2, "action|input\ntext|`0[ `cAsh `0] `eSB `2Succeed`4!")
                    Sleep(5000)
                    SendPacket(2, "action|input\ntext|`0[ `cAsh `0] `9Last Used `0= `6".. USED_BGEMS .." `bBGems`0.")
                    Sleep(5000)
                    SendPacket(2, "action|input\ntext|`0[ `cAsh `0] `9Total Used `0= `6".. TOTAL_USED_BGEMS .." `bBGems`0.")
                    Sleep(5000)
                    SendPacket(2, "action|input\ntext|`0[ `cAsh `0] `9Total `0: `2".. COUNT .."`0/`4".. JUMLAH_SB.."`0, `4Sisa `0: `4".. SISA_SB.."`0.")
                    Sleep(5000)
                    SendPacket(2, "action|input\ntext|`0[ `cAsh `0] `2Start Time `0: `6".. os.date(" `b%I:%M %p ", MULAI_SB) .. "`0, `4End Time `0: `6".. os.date(" `b%I:%M %p ", BERESSB).."`0.")
                    Sleep(5000)
                    SendPacket(2, "action|input\ntext|`0[ `cAsh `0] `9Succeed `0: `2"..total_sb.."`0, `4Pending `0: `4"..SB_PENDING.."`0.")
                    Sleep(5000)
                end
            else
                SB_PENDING = SB_PENDING + 1
                SendPacket(2, "action|input\ntext|`0[ `cAsh `0] `eSB `4Pending `9Please Wait`4!")
                Sleep(5000)
                sbpending = false
                Sleep(5000)
                SendPacket(2, "action|input\ntext|`0[ `cAsh `0] `9Succeed `0: `2"..total_sb.."`0, `4Pending `0: `4"..SB_PENDING.."`0.")
                Sleep(20000)
            end
            SendPacket(2, "action|input\ntext|`0[ `cAsh `0] `9Sisa `0: `6"..MENITS.." `9Minutes `4Left!]")
            Sleep(5000)
            SendPacket(2, "action|input\ntext|`0[ `cAsh `0] `9Sending Webhook")
            Sleep(2500)
            MakeRequest(WEBHOOK_SB,"POST",{["Content-Type"] = "application/json"}, [[
            {
            "username": "Omori
             SB",
            "avatar_url": "https://cdn.discordapp.com/attachments/1278340790921199639/1314051975339442246/IMG_3299.jpg?ex=6753af44&is=67525dc4&hm=74318919e4337213fbbf2abb01b498a5522cadf84416c39b717f1bd20a84bebb&",
            "embeds": [
            {
            "author": {
            "name": "Super Broadcast"
            },
            "title": "Information",
            "description": "APP : BOTHAX\nText : ]]..namebersih(TEXT_SB)..[[",
            "color": 15258703,
            "fields": [
            {
            "name": "Account Information",
            "value": "Name : ]]..  namebersih(NAME) .. [[\nCurrent World : ]] .. WORLD_SB .. [[ ",
            "inline": false
            },{
            "name": "SB Information",
            "value": "Amount : ]] .. JUMLAH_SB ..[[\nSending : ]] .. COUNT .. [[ ( Done sending )\nRemains : ]]..SISA_SB..[[ ( SuperBroadcast Left !) ",
            "inline": false
            },{
            "name": "GEMS Information",
            "value": "Owned : ]].. KOMA(GetPlayerInfo().gems) .. [[\nUsed : ]].. KOMA(USED_GEMS) .. [[\nTotal Used : ]].. KOMA(TOTAL_USED_GEMS) .. [[ ",
            "inline": false
            },{
            "name": "BLACK GEMS Information",
            "value": "Owned : ]].. sisabgems .. [[\nUsed : ]].. KOMA(USED_BGEMS) .. [[\nTotal Used : ]].. KOMA(TOTAL_USED_BGEMS) .. [[ ",
            "inline": false
            },{
            "name": "Time Information",
            "value": "Start: ]].. os.date(" %I:%M %p ", MULAI_SB) .. [[\nEnd : ]].. os.date(" %I:%M %p ", BERESSB) .. [[\nSB Duration : ]].. math.floor(JUMLAH_SB*3)..[[ Minutes\nRemains : ]] .. MENITS .. [[ Minutes Left!",
            "inline": false
            },{
            "name": "Online Time",
            "value": "]].. math.floor(PTIME%86400/3600) ..[[ Hours ]].. math.floor(PTIME%86400%3600/60) ..[[ Minutes ]].. math.floor(PTIME%3600%60) ..[[ Seconds !",
            "inline": false
            }],
            "thumbnail": {
            "url": "https://cdn.discordapp.com/attachments/1278340790921199639/1314051975339442246/IMG_3299.jpg?ex=6753af44&is=67525dc4&hm=74318919e4337213fbbf2abb01b498a5522cadf84416c39b717f1bd20a84bebb&"
            },
            "footer": {
            "text": "TIME : ]] .. os.date("%Y-%m-%d %H:%M:%S") .. [[ ",
            "icon_url": "https://cdn.discordapp.com/emojis/1249259697492459652.webp?size=96&quality=lossless"
            }}
            ]}]])
            SendPacket(2, "action|input\ntext|`0[ `cAsh `0] `9Sending Webhook `0= `2SUCCEED")
            Sleep(2500)
            Sleep(140000)
            if COUNT == JUMLAH_SB then
                STARTSB = false
                MakeRequest(WEBHOOK_SB,"POST",{["Content-Type"] = "application/json"}, 
                [[{
                "username": "DONE SUPER BROADCAST",
                "avatar_url": "https://cdn.discordapp.com/attachments/1278340790921199639/1314051975339442246/IMG_3299.jpg?ex=6753af44&is=67525dc4&hm=74318919e4337213fbbf2abb01b498a5522cadf84416c39b717f1bd20a84bebb&",
                "content": " <@]]..USER_TO_PING..[[>",
                "allowed_mentions": { "parse": ["users"]},
                "embeds": [{
                "title": "Super Broadcast Hook",
                "color": 15258703,
                "fields": [
                {
                "name": "Information",
                "value": "Name : ]].. namebersih(GetLocal().name) .. [[\nWorld : ]] .. WORLD_SB .. [[ ",
                "inline": false
                },{
                "name": "Gems",
                "value": "Gems Sisa : ]] ..  KOMA(GetPlayerInfo().gems) ..[[",
                "inline": false
                }],
                "thumbnail": {
                "url": "https://cdn.discordapp.com/attachments/1278340790921199639/1314051975339442246/IMG_3299.jpg?ex=6753af44&is=67525dc4&hm=74318919e4337213fbbf2abb01b498a5522cadf84416c39b717f1bd20a84bebb&"
                },
                "footer": {
                "text": "Time : ]] .. os.date("%Y-%m-%d %H:%M:%S") .. [[ ",
                "icon_url": "https://cdn.discordapp.com/emojis/1249259697492459652.webp?size=96&quality=lossless"
                }}
                ]
                }]])
                SendPacket(2, "action|input\ntext|`0[ `cAsh `0] `2DONE `eSB `9THANK YOU SIR`4!")
                Sleep(820)
                Sleep(820)
                Sleep(820)
                SendPacket(2, "action|input\ntext|/nick")
                Sleep(820)
                RemoveHooks()
                if WDON then
                    SendPacket(2, "action|input\ntext|/warp "..DONE_WORLD.."")
                end
            end
        end
    end
    Sleep(1000)

    if startsdb then
        if not settimer then
            Omori
            ("`9You can set `eSDB `9Delay with `#/sdbtime `0(`4delay minutes`0)")
        else
            Omori
            ("`9Starting `#"..sdbamount.." `2SDB `9with total Delay of `#"..totaldelay.." `bMinutes`0.")
        end
        Sleep(2000)
        Omori
        ("`eSDBing `9with Text `0:")
        Sleep(2000)
        Omori
        ("`9Line `#1 `0: "..line1.."`0.")
        Sleep(2000)
        Omori
        ("`9Line `e2 `0: "..line2.."`0.")
        Sleep(2000)
        Omori
        ("`9Line `c3 `0: "..line3.."`0.")
        Sleep(2000)
        for i = 1, sdbamount, 1 do
            Omori
            ("`9Starting SDBing..")
            Sleep(2000)
            SendPacket(2, "action|dialog_return\ndialog_name|megaphone\nline|"..line1.."\nline2|"..line2.."\nline3|"..line3.."")
            sdbcount = sdbcount + 1
            Sleep(1000)
            SendPacket(2, "action|input\n|text|`b[`cAsh `2SDB`b] (megaphone)`bSuper Duper Broadcast(megaphone) `0: `2SDB `9Count `0= `0[`2"..sdbcount.."`0/`4"..sdbamount.."`0] `2SDBs`0!")
            Sleep(7000)
            SendPacket(2, "action|input\n|text|`b[`cAsh `2SDB`b] (megaphone)`bSuper Duper Broadcast(megaphone) `0: `2Megaphone `9Remaining `0: `4"..inv(2480).."`0!")
            if not settimer then
                Sleep(144000)
                SendPacket(2, "action|input\n|text|`b[`cAsh `2SDB`b] (megaphone)`bSuper Duper Broadcast(megaphone) `0: `#3 `bMinutes `9Before Sending `2SDB `9Again`0!")
                LogToConsole("`#3 `bMinutes `9Before Sending `2SDB `9Again`0!")
                Omori
                ("`#3 `bMinutes `9Before Sending `2SDB `9Again`0!")
                Sleep(150000)
            else
                Sleep(294000)
                SendPacket(2, "action|input\n|text|`b[`cAsh `2SDB`b] (megaphone)`bSuper Duper Broadcast(megaphone) `0: `#"..timercount.." `bMinutes `9Before Sending `2SDB `9Again`0!")
                LogToConsole("`#"..timercount.." `bMinutes `9Before Sending `2SDB `9Again`0!")
                Omori
                ("`#"..timercount.." `bMinutes `9Before Sending `2SDB `9Again`0!")
                Sleep(sdbtimer)
            end
            Sleep(5000)
            if sdbcount == sdbamount then
                startsdb = false
                RemoveHooks()
            end
        end
    end
end
