-- ============================================================
-- VELVET HUB  v1  (Velvet Hub visual style)
-- ============================================================

-- ============================================================
-- FOG + SKY  (matches the Adapt Hub dark foggy aesthetic)
-- ============================================================
task.spawn(function()
    local Lighting = game:GetService("Lighting")
    -- Atmospheric fog
    local atmo = Lighting:FindFirstChildOfClass("Atmosphere") or Instance.new("Atmosphere", Lighting)
    atmo.Density       = 0.55
    atmo.Offset        = 0.12
    atmo.Color         = Color3.fromRGB(18, 4, 22)   -- deep purple-black fog
    atmo.Decay         = Color3.fromRGB(8, 2, 14)
    atmo.Glare         = 0
    atmo.Haze          = 2.8

    -- Dark sky
    local sky = Lighting:FindFirstChildOfClass("Sky") or Instance.new("Sky", Lighting)
    sky.SkyboxBk = "rbxassetid://6444884337"
    sky.SkyboxDn = "rbxassetid://6444884337"
    sky.SkyboxFt = "rbxassetid://6444884337"
    sky.SkyboxLf = "rbxassetid://6444884337"
    sky.SkyboxRt = "rbxassetid://6444884337"
    sky.SkyboxUp = "rbxassetid://6444884337"
    sky.StarCount = 0

    -- Dim lighting to match the moody aesthetic
    Lighting.Brightness         = 0.6
    Lighting.GlobalShadows      = true
    Lighting.EnvironmentDiffuseScale  = 0.3
    Lighting.EnvironmentSpecularScale = 0.2
    Lighting.OutdoorAmbient     = Color3.fromRGB(12, 4, 18)
    Lighting.ClockTime          = 0    -- midnight
    Lighting.FogEnd             = 450
    Lighting.FogStart           = 80
    Lighting.FogColor           = Color3.fromRGB(8, 2, 14)
end)
-- ============================================================
-- END FOG + SKY
-- ============================================================

-- ============================================================
-- VELVET HUB INTRO (Red & Gold/Yellow theme)
-- ============================================================
repeat task.wait() until game:IsLoaded()
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local LP = Players.LocalPlayer

-- Read config first to check if intro is disabled + get duration
local _skipIntro = false
local _introDur  = 10
pcall(function()
    if isfile and isfile("VelvetHubConfig.json") then
        local ok, cfg = pcall(function()
            return game:GetService("HttpService"):JSONDecode(readfile("VelvetHubConfig.json"))
        end)
        if ok and type(cfg) == "table" then
            if cfg.introDisabled == true then _skipIntro = true end
            if type(cfg.introDuration) == "number" and cfg.introDuration >= 1 and cfg.introDuration <= 30 then
                _introDur = cfg.introDuration
            end
        end
    end
end)

if not _skipIntro then
    local introGui = Instance.new("ScreenGui")
    introGui.Name           = "VelvetHubIntro"
    introGui.ResetOnSpawn   = false
    introGui.IgnoreGuiInset = true
    introGui.DisplayOrder   = 99999
    introGui.Parent         = LP:WaitForChild("PlayerGui")

    -- Subtle dark backdrop
    local bg = Instance.new("Frame", introGui)
    bg.Size                   = UDim2.new(1, 0, 1, 0)
    bg.BackgroundColor3       = Color3.fromRGB(8, 8, 8)
    bg.BackgroundTransparency = 1
    bg.BorderSizePixel        = 0

    -- Container starts OFF-SCREEN BELOW, slides up with spring
    local container = Instance.new("Frame", introGui)
    container.Size                   = UDim2.new(0, 400, 0, 100)
    container.AnchorPoint            = Vector2.new(0.5, 0.5)
    container.Position               = UDim2.new(0.5, 0, 1.3, 0)
    container.BackgroundTransparency = 1
    container.BorderSizePixel        = 0

    -- Red accent glow behind text (subtle)
    local glow = Instance.new("Frame", container)
    glow.Size                   = UDim2.new(0, 280, 0, 60)
    glow.AnchorPoint            = Vector2.new(0.5, 0.5)
    glow.Position               = UDim2.new(0.5, 0, 0.45, 0)
    glow.BackgroundColor3       = Color3.fromRGB(200, 30, 30)
    glow.BackgroundTransparency = 0.85
    glow.BorderSizePixel        = 0
    local glowCorner = Instance.new("UICorner", glow)
    glowCorner.CornerRadius = UDim.new(1, 0)

    local titleLabel = Instance.new("TextLabel", container)
    titleLabel.Size                   = UDim2.new(1, 0, 0, 55)
    titleLabel.Position               = UDim2.new(0, 0, 0, 0)
    titleLabel.BackgroundTransparency = 1
    titleLabel.Text                   = "Velvet HUB"
    titleLabel.TextColor3             = Color3.fromRGB(255, 200, 50)
    titleLabel.Font                   = Enum.Font.GothamBlack
    titleLabel.TextSize               = 46
    titleLabel.TextXAlignment         = Enum.TextXAlignment.Center
    titleLabel.TextTransparency       = 1
    titleLabel.TextStrokeColor3       = Color3.fromRGB(200, 30, 30)
    titleLabel.TextStrokeTransparency = 0.0

    local bottomLine = Instance.new("Frame", container)
    bottomLine.Size                   = UDim2.new(0, 0, 0, 2)
    bottomLine.AnchorPoint            = Vector2.new(0.5, 0)
    bottomLine.Position               = UDim2.new(0.5, 0, 0, 62)
    bottomLine.BackgroundColor3       = Color3.fromRGB(255, 200, 50)
    bottomLine.BackgroundTransparency = 1
    bottomLine.BorderSizePixel        = 0
    Instance.new("UICorner", bottomLine).CornerRadius = UDim.new(1, 0)

    local subLabel = Instance.new("TextLabel", container)
    subLabel.Size                   = UDim2.new(1, 0, 0, 18)
    subLabel.Position               = UDim2.new(0, 0, 0, 72)
    subLabel.BackgroundTransparency = 1
    subLabel.Text                   = "by Kaden (https://discord.gg/gd9dufSqN)"
    subLabel.TextColor3             = Color3.fromRGB(180, 130, 80)
    subLabel.Font                   = Enum.Font.GothamBold
    subLabel.TextSize               = 12
    subLabel.TextXAlignment         = Enum.TextXAlignment.Center
    subLabel.TextTransparency       = 1

    -- Load and play audio
    local sound = nil
    local intros = {
        "https://files.catbox.moe/zuidbn.mp3",
        "https://files.catbox.moe/z6eqnt.mp3",
        "https://files.catbox.moe/t0nlhv.mp3",
        "https://files.catbox.moe/mthg31.mp3",
        "https://files.catbox.moe/ddnbup.mp3",
        "https://files.catbox.moe/hg5cr4.mp3",
    }
    local chosenUrl = intros[math.random(1, #intros)]

    pcall(function()
        if not writefile or not getcustomasset or not gethui then error("no fs") end
        writefile("_velvetHubIntro.mp3", game:HttpGet(chosenUrl))
        local s = Instance.new("Sound", gethui())
        s.SoundId       = getcustomasset("_velvetHubIntro.mp3")
        s.Volume        = 1
        s.PlaybackSpeed = 1
        s.Looped        = false
        s.Name          = "VelvetHubIntroSound"
        s:Play()
        sound = s
    end)
    if not sound then
        pcall(function()
            local s = Instance.new("Sound")
            s.SoundId       = "rbxassetid://1843654579"
            s.Volume        = 0.7
            s.PlaybackSpeed = 1
            s.Looped        = false
            s.Parent        = game:GetService("SoundService")
            s:Play()
            sound = s
        end)
    end

    -- ENTER
    TweenService:Create(bg, TweenInfo.new(0.3, Enum.EasingStyle.Quad), {BackgroundTransparency = 0.12}):Play()
    task.wait(0.05)
    TweenService:Create(container, TweenInfo.new(0.55, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Position = UDim2.new(0.5, 0, 0.5, 0)}):Play()
    task.wait(0.15)
    TweenService:Create(titleLabel, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {TextTransparency = 0}):Play()
    task.wait(0.3)
    TweenService:Create(bottomLine, TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Size = UDim2.new(0, 210, 0, 2), BackgroundTransparency = 0}):Play()
    task.wait(0.2)
    TweenService:Create(subLabel, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {TextTransparency = 0}):Play()

    task.wait(_introDur)

    -- EXIT
    TweenService:Create(container, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {Position = UDim2.new(0.5, 0, 1.3, 0)}):Play()
    TweenService:Create(titleLabel, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {TextTransparency = 1}):Play()
    TweenService:Create(subLabel, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {TextTransparency = 1}):Play()
    TweenService:Create(bottomLine, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {Size = UDim2.new(0, 0, 0, 2), BackgroundTransparency = 1}):Play()
    task.wait(0.3)
    TweenService:Create(bg, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {BackgroundTransparency = 1}):Play()
    task.wait(0.3)

    pcall(function()
        if sound then sound:Stop() sound:Destroy() end
    end)
    introGui:Destroy()
    print("[VELVET HUB] Intro finished!")
end
-- ============================================================

-- ============================================================
-- VELVET HUB MAIN SCRIPT
-- ============================================================

local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")
local HttpService = game:GetService("HttpService")
local ContentProvider = game:GetService("ContentProvider")
local Stats = game:GetService("Stats")

local _isfile = isfile or (syn and syn.isfile) or (getgenv and getgenv().isfile) or function() return false end
local _readfile = readfile or (syn and syn.readfile) or (getgenv and getgenv().readfile) or function() return nil end
local _writefile = writefile or (syn and syn.writefile) or (getgenv and getgenv().writefile) or function() end
local getconnections = getconnections or get_signal_cons or getconnects or (syn and syn.get_signal_cons)

-- ============================================================
-- STATE
-- ============================================================
local NS = 60
local CS = 30
local LAGGER_SPEED = 15
local LAGGER_CARRY_SPEED = 24.5

local State = {
    speedToggled=false, laggerEnabled=false,
    laggerPhase=2,
    infJumpEnabled=false, antiRagdollEnabled=false, fpsBoostEnabled=false,
    guiVisible=true, uiLocked=false,
    isStealing=false, stealStartTime=nil, lastStealTick=0,

    medusaLastUsed=0, medusaDebounce=false, medusaCounterEnabled=false,
    batAimbotToggled=false, autoSwingEnabled=false,
    tauntMsg="/OWNED BY VELVET HUB",
    hittingCooldown=false,
    batCounterEnabled=false, batCounterDebounce=false,
    unwalkEnabled=false,

    dropEnabled=false, _tpInProgress=false,
    lastMoveDir=Vector3.new(0,0,0),
    _prevSpeed=false,
    autoTpDownEnabled=false, autoTpDownThreshold=20,
    desyncActive=false, noAnimDesyncActive=false, bypassDesyncActive=false,
    autoLeftEnabled=false, autoRightEnabled=false,
    autoLeftPhase=1, autoRightPhase=1,

    antiBatEnabled=false,
}

local Keys = {
    speed=Enum.KeyCode.Q, guiHide=Enum.KeyCode.LeftControl,
    autoLeft=Enum.KeyCode.L, autoRight=Enum.KeyCode.R,
    lagger=Enum.KeyCode.Unknown, tpDown=Enum.KeyCode.Unknown,
    drop=Enum.KeyCode.H, aimbot=Enum.KeyCode.Unknown,
    instaReset=Enum.KeyCode.Unknown,
    taunt=Enum.KeyCode.Unknown,
}

local Steal = {
    AutoStealEnabled=false, StealRadius=63, StealDuration=1.3,
    Data={}, plotCache={}, plotCacheTime={}, cachedPrompts={}, promptCacheTime=0,
}

-- ============================================================
-- PRESETS
-- ============================================================
local Presets = {}
local PRESET_FILE = "VelvetHubPresets.json"
local LAST_PRESET_FILE = "VelvetHubLastPreset.json"
local CONFIG_FILE = "VelvetHubConfig.json"

local function buildPresetSnapshot()
    return {
        normalSpeed = NS,
        carrySpeed = CS,
        laggerSpeed = LAGGER_SPEED,
        laggerCarrySpeed = LAGGER_CARRY_SPEED,
        stealRadius = Steal.StealRadius,
        stealDuration = Steal.StealDuration,
        infJump = State.infJumpEnabled,
        antiRagdoll = State.antiRagdollEnabled,
        fpsBoost = State.fpsBoostEnabled,
        medusaCounter = State.medusaCounterEnabled,
        batCounter = State.batCounterEnabled,
        autoSteal = Steal.AutoStealEnabled,
        uiScale = uiScaleObj and uiScaleObj.Scale or 1.0,
    }
end

local function savePresetsFile()
    local ok,encoded=pcall(function() return HttpService:JSONEncode(Presets) end)
    if ok then pcall(function() _writefile(PRESET_FILE,encoded) end) end
end

local function loadPresetsFile()
    local hasFile=false; pcall(function() hasFile=_isfile(PRESET_FILE) end)
    if not hasFile then return end
    local raw; pcall(function() raw=_readfile(PRESET_FILE) end)
    if not raw then return end
    local ok,decoded=pcall(function() return HttpService:JSONDecode(raw) end)
    if ok and decoded then Presets=decoded end
end

local function saveLastPresetName(name)
    local ok, encoded = pcall(function() return HttpService:JSONEncode({lastPreset=name}) end)
    if ok then pcall(function() _writefile(LAST_PRESET_FILE, encoded) end) end
end

local function loadLastPresetName()
    local hasFile = false; pcall(function() hasFile = _isfile(LAST_PRESET_FILE) end)
    if not hasFile then return nil end
    local raw; pcall(function() raw = _readfile(LAST_PRESET_FILE) end)
    if not raw then return nil end
    local ok, decoded = pcall(function() return HttpService:JSONDecode(raw) end)
    if ok and decoded then return decoded.lastPreset end
    return nil
end

local MOVE_KEYS={[Enum.KeyCode.W]=true,[Enum.KeyCode.A]=true,[Enum.KeyCode.S]=true,[Enum.KeyCode.D]=true,
    [Enum.KeyCode.Up]=true,[Enum.KeyCode.Left]=true,[Enum.KeyCode.Down]=true,[Enum.KeyCode.Right]=true}

local PLOT_CACHE_DURATION=2; local PROMPT_CACHE_REFRESH=0.15
local STEAL_COOLDOWN=0.1; local MEDUSA_COOLDOWN=25

local POS={
    L1=Vector3.new(-476.48,-6.28,92.73), L2=Vector3.new(-483.12,-4.95,94.80),
    R1=Vector3.new(-476.16,-6.52,25.62), R2=Vector3.new(-483.04,-5.09,23.14),
}

local Conns={autoSteal=nil,antiRag=nil,autoLeft=nil,autoRight=nil,aimbot=nil,anchor={},progress=nil,batCounter=nil}

local h,hrp
local setAutoLeft,setAutoRight,setInfJump,setAntiRag,setFps
local setMedusaCounter,setAimbot,setAutoSwing
local setLagger,setDropBrainrot,setInstaGrab
local setupMedusaCounter,stopMedusaCounter,startAntiRagdoll,stopAntiRagdoll
local applyFPSBoost,startAutoSteal,stopAutoSteal
local startAntiRagdoll,stopAntiRagdoll
local saveConfig,loadConfig,runDropBrainrot,stopDropBrainrot,doTpDown,doInstantReset
local scheduleAutoSave
local startBatAimbot,stopBatAimbot,startBatCounter,stopBatCounter,setBatCounter
local startUnwalk,stopUnwalk,setUnwalk
local unwalkSavedAnimate = nil

local stackBtnRefs={}; local stackWrappers={}; local keybindBtnRefs={}
local normalBox,carryBox,laggerBox,laggerNormalBox,laggerCarryBox,uiScaleBox,stealRadBox,stealDurBox,lockBtn
local setHideButtonsToggle
local resetMobileButtonPositions
local radTB

local presetListFrame=nil
local presetNameBox=nil
local rebuildPresetList

-- ============================================================
-- VELVET HUB COLOR PALETTE
-- ============================================================
local RED = Color3.fromRGB(200, 30, 30)
local RED_DIM = Color3.fromRGB(80, 10, 10)
local RED_MED = Color3.fromRGB(180, 40, 40)
local RED_LIGHT = Color3.fromRGB(220, 100, 100)
local GOLD = Color3.fromRGB(255, 200, 50)
local GOLD_DIM = Color3.fromRGB(180, 130, 30)
local GOLD_LIGHT = Color3.fromRGB(255, 220, 120)

local C = {
    winBg = Color3.fromRGB(4, 2, 8),
    winBorder = RED,
    topBg = Color3.fromRGB(5, 1, 10),
    topTitle = GOLD,
    topSub = GOLD_LIGHT,
    topBtn = GOLD_LIGHT,
    topBtnHov = Color3.fromRGB(255, 255, 255),
    topDivider = RED_DIM,
    tabBarBg = Color3.fromRGB(5, 1, 10),
    tabBarDiv = RED_DIM,
    tabIdle = Color3.fromRGB(160, 80, 60),
    tabActive = GOLD,
    tabActiveBg = RED_DIM,
    tabUnderline = RED,
    sectionTxt = GOLD_LIGHT,
    sectionDiv = RED_DIM,
    rowBg = Color3.fromRGB(5, 1, 10),
    rowBorder = Color3.fromRGB(80, 20, 20),
    rowLabel = Color3.fromRGB(255, 210, 150),
    rowSub = Color3.fromRGB(200, 150, 100),
    rowValue = GOLD_LIGHT,
    rowHov = Color3.fromRGB(22, 5, 16),
    inputBg = Color3.fromRGB(12, 3, 14),
    inputBorder = Color3.fromRGB(160, 50, 30),
    inputFocus = RED,
    inputTxt = GOLD,
    pillOff = Color3.fromRGB(28, 8, 22),
    pillOn = RED,
    dotOff = Color3.fromRGB(90, 40, 30),
    dotOn = GOLD,
    pillBorder = Color3.fromRGB(180, 60, 30),
    modeBtnBg = Color3.fromRGB(12, 3, 14),
    modeBtnBrd = Color3.fromRGB(90, 20, 20),
    modeBtnTxt = Color3.fromRGB(190, 100, 60),
    modeBtnActBg = RED,
    modeBtnActTx = GOLD,
    chipBg = Color3.fromRGB(14, 3, 16),
    chipBorder = Color3.fromRGB(160, 50, 30),
    chipTxt = GOLD_LIGHT,
    btnBg = Color3.fromRGB(14, 3, 16),
    btnBorder = Color3.fromRGB(160, 50, 30),
    btnTxt = GOLD_LIGHT,
    btnHov = Color3.fromRGB(30, 8, 25),
    stackBg = Color3.fromRGB(6, 1, 12),
    stackBrd = Color3.fromRGB(130, 40, 30),
    stackTxt = GOLD_LIGHT,
    stackActBg = RED_DIM,
    stackActBrd = RED,
    stackActTxt = GOLD,
    stackDot = Color3.fromRGB(55, 12, 38),
    stackDotOn = RED,
    infoBg = Color3.fromRGB(5, 1, 10),
    infoBrd = Color3.fromRGB(160, 50, 30),
    infoTxt = Color3.fromRGB(210, 140, 100),
    infoVal = GOLD_LIGHT,
    infoFill = RED,
    accent = RED,
    accentDim = RED_DIM,
    presetBg = Color3.fromRGB(12, 3, 14),
    presetBrd = Color3.fromRGB(100, 25, 25),
    presetLoad = RED_MED,
    presetDel = Color3.fromRGB(50, 8, 22),
    delBrd = Color3.fromRGB(120, 25, 25),
    lockOn = RED,
    divider = Color3.fromRGB(80, 20, 20),
}

-- ============================================================
-- CLEANUP
-- ============================================================
for _,name in pairs({"LightSlottedGUI","LightHubGUI","LightHubV4","LightHubV1","LightHubV1_1","LightHubV1","LightHubGUI","LightHubResetBtn","VelvetHubV1"}) do
    pcall(function() local o=game:GetService("CoreGui"):FindFirstChild(name); if o then o:Destroy() end end)
    pcall(function() local o=LP:WaitForChild("PlayerGui"):FindFirstChild(name); if o then o:Destroy() end end)
end

-- ============================================================
-- ROOT GUI
-- ============================================================
local gui=Instance.new("ScreenGui")
gui.Name="VelvetHubV1"; gui.ResetOnSpawn=false; gui.DisplayOrder=10
gui.IgnoreGuiInset=true; gui.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
gui.Parent=LP:WaitForChild("PlayerGui")

local uiScaleObj=Instance.new("UIScale",gui); uiScaleObj.Scale=1.0
gui.Enabled = true

print("[VelvetHub v1] Loaded successfully! Execute: loadstring(game:HttpGet('https://raw.githubusercontent.com/noodlewilson13-creator/duel-script/main/VelvetHub.lua'))()")
