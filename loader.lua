local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")
local CoreGui = game:GetService("CoreGui")
local LocalPlayer = Players.LocalPlayer

local API_URL = "https://recommended-brass-manufacturer-bristol.trycloudflare.com"
local requestFunc = (syn and syn.request) or (http and http.request) or http_request or request

local parentGui = (gethui and gethui()) or CoreGui
if parentGui:FindFirstChild("CXH_HUB_UI") then
    parentGui.CXH_HUB_UI:Destroy()
end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "CXH_HUB_UI"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = parentGui

local currentThemeColor = Color3.fromRGB(220, 220, 225)
local currentScale = 1.0

local LoginFrame = Instance.new("Frame")
LoginFrame.Name = "LoginFrame"
LoginFrame.Size = UDim2.new(0, 320, 0, 235)
LoginFrame.Position = UDim2.new(0.5, -160, 0.5, -117)
LoginFrame.BackgroundColor3 = Color3.fromRGB(12, 12, 14)
LoginFrame.BorderSizePixel = 0
LoginFrame.Active = true
LoginFrame.Draggable = true
LoginFrame.Parent = ScreenGui
Instance.new("UICorner", LoginFrame).CornerRadius = UDim.new(0, 6)

local LoginTitle = Instance.new("TextLabel")
LoginTitle.Size = UDim2.new(1, -45, 0, 40)
LoginTitle.Position = UDim2.new(0, 15, 0, 4)
LoginTitle.BackgroundTransparency = 1
LoginTitle.Text = "CXH HUB"
LoginTitle.TextColor3 = Color3.fromRGB(240, 240, 240)
LoginTitle.Font = Enum.Font.GothamBold
LoginTitle.TextSize = 15
LoginTitle.TextXAlignment = Enum.TextXAlignment.Left
LoginTitle.Parent = LoginFrame

local LoginClose = Instance.new("TextButton")
LoginClose.Size = UDim2.new(0, 30, 0, 30)
LoginClose.Position = UDim2.new(1, -35, 0, 8)
LoginClose.BackgroundTransparency = 1
LoginClose.Text = "X"
LoginClose.TextColor3 = Color3.fromRGB(150, 150, 155)
LoginClose.Font = Enum.Font.GothamBold
LoginClose.TextSize = 14
LoginClose.Parent = LoginFrame
LoginClose.MouseButton1Click:Connect(function()
    ScreenGui:Destroy()
end)

local IdBox = Instance.new("TextBox")
IdBox.Size = UDim2.new(1, -30, 0, 38)
IdBox.Position = UDim2.new(0, 15, 0, 52)
IdBox.BackgroundColor3 = Color3.fromRGB(22, 22, 26)
IdBox.BorderSizePixel = 0
IdBox.PlaceholderText = "유저 아이디 입력"
IdBox.PlaceholderColor3 = Color3.fromRGB(110, 110, 115)
IdBox.Text = ""
IdBox.TextColor3 = Color3.fromRGB(240, 240, 240)
IdBox.Font = Enum.Font.Gotham
IdBox.TextSize = 13
IdBox.ClearTextOnFocus = false
IdBox.Parent = LoginFrame
Instance.new("UICorner", IdBox).CornerRadius = UDim.new(0, 4)

local PwBox = Instance.new("TextBox")
PwBox.Size = UDim2.new(1, -30, 0, 38)
PwBox.Position = UDim2.new(0, 15, 0, 100)
PwBox.BackgroundColor3 = Color3.fromRGB(22, 22, 26)
PwBox.BorderSizePixel = 0
PwBox.PlaceholderText = "유저 비밀번호 입력"
PwBox.PlaceholderColor3 = Color3.fromRGB(110, 110, 115)
PwBox.Text = ""
PwBox.TextColor3 = Color3.fromRGB(240, 240, 240)
PwBox.Font = Enum.Font.Gotham
PwBox.TextSize = 13
PwBox.ClearTextOnFocus = false
PwBox.Parent = LoginFrame
Instance.new("UICorner", PwBox).CornerRadius = UDim.new(0, 4)

local LoginStatus = Instance.new("TextLabel")
LoginStatus.Size = UDim2.new(1, -30, 0, 20)
LoginStatus.Position = UDim2.new(0, 15, 0, 144)
LoginStatus.BackgroundTransparency = 1
LoginStatus.Text = ""
LoginStatus.TextColor3 = Color3.fromRGB(220, 80, 80)
LoginStatus.Font = Enum.Font.Gotham
LoginStatus.TextSize = 11
LoginStatus.TextXAlignment = Enum.TextXAlignment.Left
LoginStatus.Parent = LoginFrame

local LoginBtn = Instance.new("TextButton")
LoginBtn.Size = UDim2.new(1, -30, 0, 38)
LoginBtn.Position = UDim2.new(0, 15, 0, 172)
LoginBtn.BackgroundColor3 = Color3.fromRGB(36, 36, 42)
LoginBtn.BorderSizePixel = 0
LoginBtn.Text = "로그인"
LoginBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
LoginBtn.Font = Enum.Font.GothamBold
LoginBtn.TextSize = 13
LoginBtn.Parent = LoginFrame
Instance.new("UICorner", LoginBtn).CornerRadius = UDim.new(0, 4)

local function openMainHub(accId, accPw, data)
    LoginFrame.Visible = false

    if ScreenGui:FindFirstChild("MainFrame") then
        ScreenGui.MainFrame:Destroy()
    end

    local MainFrame = Instance.new("Frame")
    MainFrame.Name = "MainFrame"
    MainFrame.Size = UDim2.new(0, 520, 0, 320)
    MainFrame.Position = UDim2.new(0.5, -260, 0.5, -160)
    MainFrame.BackgroundColor3 = Color3.fromRGB(12, 12, 14)
    MainFrame.BorderSizePixel = 0
    MainFrame.Active = true
    MainFrame.Draggable = true
    MainFrame.Parent = ScreenGui
    Instance.new("UICorner", MainFrame).CornerRadius = UDim.new(0, 6)

    local UIScale = Instance.new("UIScale")
    UIScale.Scale = currentScale
    UIScale.Parent = MainFrame

    local Sidebar = Instance.new("Frame")
    Sidebar.Size = UDim2.new(0, 125, 1, 0)
    Sidebar.BackgroundColor3 = Color3.fromRGB(16, 16, 19)
    Sidebar.BorderSizePixel = 0
    Sidebar.Parent = MainFrame
    Instance.new("UICorner", Sidebar).CornerRadius = UDim.new(0, 6)

    local SideTitle = Instance.new("TextLabel")
    SideTitle.Size = UDim2.new(1, -20, 0, 42)
    SideTitle.Position = UDim2.new(0, 14, 0, 4)
    SideTitle.BackgroundTransparency = 1
    SideTitle.Text = "CXH HUB"
    SideTitle.TextColor3 = currentThemeColor
    SideTitle.Font = Enum.Font.GothamBold
    SideTitle.TextSize = 15
    SideTitle.TextXAlignment = Enum.TextXAlignment.Left
    SideTitle.Parent = Sidebar

    local CloseBtn = Instance.new("TextButton")
    CloseBtn.Size = UDim2.new(0, 30, 0, 30)
    CloseBtn.Position = UDim2.new(1, -34, 0, 6)
    CloseBtn.BackgroundTransparency = 1
    CloseBtn.Text = "X"
    CloseBtn.TextColor3 = Color3.fromRGB(150, 150, 155)
    CloseBtn.Font = Enum.Font.GothamBold
    CloseBtn.TextSize = 14
    CloseBtn.ZIndex = 5
    CloseBtn.Parent = MainFrame
    CloseBtn.MouseButton1Click:Connect(function()
        ScreenGui:Destroy()
    end)

    local ContentArea = Instance.new("Frame")
    ContentArea.Size = UDim2.new(1, -135, 1, -16)
    ContentArea.Position = UDim2.new(0, 130, 0, 8)
    ContentArea.BackgroundTransparency = 1
    ContentArea.Parent = MainFrame

    local pages = {}
    local navButtons = {}
    local menuNames = { "홈", "커멘드창", "라이선스", "정보", "설정" }

    for _, name in ipairs(menuNames) do
        local page = Instance.new("ScrollingFrame")
        page.Name = name
        page.Size = UDim2.new(1, 0, 1, -28)
        page.Position = UDim2.new(0, 0, 0, 28)
        page.BackgroundTransparency = 1
        page.BorderSizePixel = 0
        page.ScrollBarThickness = 2
        page.CanvasSize = UDim2.new(0, 0, 0, 450)
        page.Visible = false
        page.Parent = ContentArea
        pages[name] = page
    end

    local function selectTab(tabName)
        for name, page in pairs(pages) do
            page.Visible = (name == tabName)
        end
        for name, btn in pairs(navButtons) do
            if name == tabName then
                btn.BackgroundColor3 = Color3.fromRGB(28, 28, 34)
                btn.TextColor3 = currentThemeColor
            else
                btn.BackgroundColor3 = Color3.fromRGB(16, 16, 19)
                btn.TextColor3 = Color3.fromRGB(145, 145, 150)
            end
        end
    end

    for idx, name in ipairs(menuNames) do
        local btn = Instance.new("TextButton")
        btn.Size = UDim2.new(1, -16, 0, 34)
        btn.Position = UDim2.new(0, 8, 0, 48 + (idx - 1) * 40)
        btn.BackgroundColor3 = Color3.fromRGB(16, 16, 19)
        btn.BorderSizePixel = 0
        btn.Text = "  " .. name
        btn.TextColor3 = Color3.fromRGB(145, 145, 150)
        btn.Font = Enum.Font.GothamBold
        btn.TextSize = 12
        btn.TextXAlignment = Enum.TextXAlignment.Left
        btn.Parent = Sidebar
        Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 4)

        btn.MouseButton1Click:Connect(function()
            selectTab(name)
        end)
        navButtons[name] = btn
    end

    local homePage = pages["홈"]
    local welcomeLabel = Instance.new("TextLabel")
    welcomeLabel.Size = UDim2.new(1, -10, 0, 32)
    welcomeLabel.Position = UDim2.new(0, 5, 0, 5)
    welcomeLabel.BackgroundTransparency = 1
    welcomeLabel.Text = tostring(data.robloxNick or LocalPlayer.Name) .. "님 반갑습니다."
    welcomeLabel.TextColor3 = Color3.fromRGB(245, 245, 245)
    welcomeLabel.Font = Enum.Font.GothamBold
    welcomeLabel.TextSize = 16
    welcomeLabel.TextXAlignment = Enum.TextXAlignment.Left
    welcomeLabel.Parent = homePage

    local subInfo = Instance.new("TextLabel")
    subInfo.Size = UDim2.new(1, -10, 0, 60)
    subInfo.Position = UDim2.new(0, 5, 0, 42)
    subInfo.BackgroundColor3 = Color3.fromRGB(20, 20, 24)
    subInfo.BorderSizePixel = 0
    subInfo.Text = "  허브 상태: 정상 연결됨\n  보유 라이선스 수: " .. tostring(#(data.licenseDetails or {})) .. "개"
    subInfo.TextColor3 = Color3.fromRGB(180, 180, 185)
    subInfo.Font = Enum.Font.Gotham
    subInfo.TextSize = 12
    subInfo.TextXAlignment = Enum.TextXAlignment.Left
    subInfo.Parent = homePage
    Instance.new("UICorner", subInfo).CornerRadius = UDim.new(0, 4)

    local cmdPage = pages["커멘드창"]
    local ScriptBox = Instance.new("TextBox")
    ScriptBox.Size = UDim2.new(1, -10, 0, 185)
    ScriptBox.Position = UDim2.new(0, 5, 0, 5)
    ScriptBox.BackgroundColor3 = Color3.fromRGB(20, 20, 24)
    ScriptBox.BorderSizePixel = 0
    ScriptBox.MultiLine = true
    ScriptBox.TextWrapped = true
    ScriptBox.ClearTextOnFocus = false
    ScriptBox.PlaceholderText = "-- 실행할 Luau 스크립트를 입력하세요"
    ScriptBox.PlaceholderColor3 = Color3.fromRGB(100, 100, 105)
    ScriptBox.Text = ""
    ScriptBox.TextColor3 = Color3.fromRGB(235, 235, 235)
    ScriptBox.Font = Enum.Font.Code
    ScriptBox.TextSize = 12
    ScriptBox.TextXAlignment = Enum.TextXAlignment.Left
    ScriptBox.TextYAlignment = Enum.TextYAlignment.Top
    ScriptBox.Parent = cmdPage
    Instance.new("UICorner", ScriptBox).CornerRadius = UDim.new(0, 4)

    local ExecBtn = Instance.new("TextButton")
    ExecBtn.Size = UDim2.new(0.48, -5, 0, 34)
    ExecBtn.Position = UDim2.new(0, 5, 0, 198)
    ExecBtn.BackgroundColor3 = Color3.fromRGB(34, 34, 40)
    ExecBtn.BorderSizePixel = 0
    ExecBtn.Text = "실행 (Execute)"
    ExecBtn.TextColor3 = currentThemeColor
    ExecBtn.Font = Enum.Font.GothamBold
    ExecBtn.TextSize = 12
    ExecBtn.Parent = cmdPage
    Instance.new("UICorner", ExecBtn).CornerRadius = UDim.new(0, 4)
    ExecBtn.MouseButton1Click:Connect(function()
        if ScriptBox.Text ~= "" and loadstring then
            local fn, err = loadstring(ScriptBox.Text)
            if fn then task.spawn(fn) else warn("[CXH EXEC]", err) end
        end
    end)

    local ClearBtn = Instance.new("TextButton")
    ClearBtn.Size = UDim2.new(0.48, -5, 0, 34)
    ClearBtn.Position = UDim2.new(0.52, 0, 0, 198)
    ClearBtn.BackgroundColor3 = Color3.fromRGB(24, 24, 28)
    ClearBtn.BorderSizePixel = 0
    ClearBtn.Text = "지우기 (Clear)"
    ClearBtn.TextColor3 = Color3.fromRGB(180, 180, 185)
    ClearBtn.Font = Enum.Font.GothamBold
    ClearBtn.TextSize = 12
    ClearBtn.Parent = cmdPage
    Instance.new("UICorner", ClearBtn).CornerRadius = UDim.new(0, 4)
    ClearBtn.MouseButton1Click:Connect(function()
        ScriptBox.Text = ""
    end)

    local licPage = pages["라이선스"]
    local licDetails = data.licenseDetails or {}
    local rawBase = tostring(data.githubRawBase or "https://raw.githubusercontent.com/nuanua0304-cpu/cxh-hub/main/")

    if #licDetails == 0 then
        local emptyLbl = Instance.new("TextLabel")
        emptyLbl.Size = UDim2.new(1, -10, 0, 40)
        emptyLbl.Position = UDim2.new(0, 5, 0, 5)
        emptyLbl.BackgroundTransparency = 1
        emptyLbl.Text = "보유 중인 라이선스가 없습니다."
        emptyLbl.TextColor3 = Color3.fromRGB(140, 140, 145)
        emptyLbl.Font = Enum.Font.Gotham
        emptyLbl.TextSize = 12
        emptyLbl.Parent = licPage
    else
        for i, item in ipairs(licDetails) do
            local card = Instance.new("Frame")
            card.Size = UDim2.new(1, -10, 0, 42)
            card.Position = UDim2.new(0, 5, 0, 5 + (i - 1) * 48)
            card.BackgroundColor3 = Color3.fromRGB(20, 20, 24)
            card.BorderSizePixel = 0
            card.Parent = licPage
            Instance.new("UICorner", card).CornerRadius = UDim.new(0, 4)

            local lbl = Instance.new("TextLabel")
            lbl.Size = UDim2.new(1, -90, 1, 0)
            lbl.Position = UDim2.new(0, 12, 0, 0)
            lbl.BackgroundTransparency = 1
            lbl.Text = tostring(item.name)
            lbl.TextColor3 = Color3.fromRGB(235, 235, 235)
            lbl.Font = Enum.Font.GothamBold
            lbl.TextSize = 12
            lbl.TextXAlignment = Enum.TextXAlignment.Left
            lbl.Parent = card

            local runBtn = Instance.new("TextButton")
            runBtn.Size = UDim2.new(0, 68, 0, 26)
            runBtn.Position = UDim2.new(1, -76, 0.5, -13)
            runBtn.BackgroundColor3 = Color3.fromRGB(36, 36, 42)
            runBtn.BorderSizePixel = 0
            runBtn.Text = "실행"
            runBtn.TextColor3 = currentThemeColor
            runBtn.Font = Enum.Font.GothamBold
            runBtn.TextSize = 11
            runBtn.Parent = card
            Instance.new("UICorner", runBtn).CornerRadius = UDim.new(0, 4)

            runBtn.MouseButton1Click:Connect(function()
                local fileName = tostring(item.file or ("script" .. tostring(item.slot) .. ".lua"))
                local targetUrl = rawBase .. fileName .. "?t=" .. tostring(os.time())
                runBtn.Text = "로딩..."

                local ok, code = pcall(function()
                    return game:HttpGet(targetUrl)
                end)

                if ok and code and loadstring then
                    local fn, err = loadstring(code)
                    if fn then
                        task.spawn(fn)
                        runBtn.Text = "실행됨"
                    else
                        warn("[CXH HUB] 스크립트 오류:", err)
                        runBtn.Text = "오류"
                    end
                else
                    warn("[CXH HUB] 파일 다운로드 실패:", fileName)
                    runBtn.Text = "실패"
                end
            end)
        end
    end

    local infoPage = pages["정보"]
    local dInfo = data.discordInfo or {}
    local licNames = data.licenses or {}
    local infoCard = Instance.new("TextLabel")
    infoCard.Size = UDim2.new(1, -10, 0, 175)
    infoCard.Position = UDim2.new(0, 5, 0, 5)
    infoCard.BackgroundColor3 = Color3.fromRGB(20, 20, 24)
    infoCard.BorderSizePixel = 0
    infoCard.Text = string.format(
        "  디스코드 닉네임: %s\n\n  디스코드 ID: %s\n\n  로블록스 닉네임: %s\n\n  가입일: %s\n\n  보유 라이선스: %s",
        tostring(dInfo.tag or data.discordId or "-"),
        tostring(data.discordId or "-"),
        tostring(data.robloxNick or LocalPlayer.Name),
        tostring(data.joinedAt or "-"),
        (#licNames > 0 and table.concat(licNames, ", ") or "없음")
    )
    infoCard.TextColor3 = Color3.fromRGB(220, 220, 225)
    infoCard.Font = Enum.Font.Gotham
    infoCard.TextSize = 12
    infoCard.TextXAlignment = Enum.TextXAlignment.Left
    infoCard.Parent = infoPage
    Instance.new("UICorner", infoCard).CornerRadius = UDim.new(0, 4)

    local setPage = pages["설정"]

    local scaleBtn = Instance.new("TextButton")
    scaleBtn.Size = UDim2.new(1, -10, 0, 36)
    scaleBtn.Position = UDim2.new(0, 5, 0, 5)
    scaleBtn.BackgroundColor3 = Color3.fromRGB(22, 22, 26)
    scaleBtn.BorderSizePixel = 0
    scaleBtn.Text = "UI 크기 전환 (현재: 100%)"
    scaleBtn.TextColor3 = Color3.fromRGB(230, 230, 235)
    scaleBtn.Font = Enum.Font.GothamBold
    scaleBtn.TextSize = 12
    scaleBtn.Parent = setPage
    Instance.new("UICorner", scaleBtn).CornerRadius = UDim.new(0, 4)

    local scales = { 1.0, 1.15, 0.85 }
    local scaleIdx = 1
    scaleBtn.MouseButton1Click:Connect(function()
        scaleIdx = (scaleIdx % #scales) + 1
        currentScale = scales[scaleIdx]
        UIScale.Scale = currentScale
        scaleBtn.Text = string.format("UI 크기 전환 (현재: %d%%)", math.floor(currentScale * 100))
    end)

    local colorBtn = Instance.new("TextButton")
    colorBtn.Size = UDim2.new(1, -10, 0, 36)
    colorBtn.Position = UDim2.new(0, 5, 0, 48)
    colorBtn.BackgroundColor3 = Color3.fromRGB(22, 22, 26)
    colorBtn.BorderSizePixel = 0
    colorBtn.Text = "테마 포인트 색상 변경"
    colorBtn.TextColor3 = Color3.fromRGB(230, 230, 235)
    colorBtn.Font = Enum.Font.GothamBold
    colorBtn.TextSize = 12
    colorBtn.Parent = setPage
    Instance.new("UICorner", colorBtn).CornerRadius = UDim.new(0, 4)

    local palette = {
        Color3.fromRGB(220, 220, 225),
        Color3.fromRGB(110, 175, 255),
        Color3.fromRGB(120, 225, 160),
        Color3.fromRGB(240, 110, 110)
    }
    local colorIdx = 1
    colorBtn.MouseButton1Click:Connect(function()
        colorIdx = (colorIdx % #palette) + 1
        currentThemeColor = palette[colorIdx]
        SideTitle.TextColor3 = currentThemeColor
        ExecBtn.TextColor3 = currentThemeColor
    end)

    local switchBtn = Instance.new("TextButton")
    switchBtn.Size = UDim2.new(1, -10, 0, 36)
    switchBtn.Position = UDim2.new(0, 5, 0, 91)
    switchBtn.BackgroundColor3 = Color3.fromRGB(28, 28, 34)
    switchBtn.BorderSizePixel = 0
    switchBtn.Text = "계정 전환 (로그아웃)"
    switchBtn.TextColor3 = Color3.fromRGB(230, 230, 235)
    switchBtn.Font = Enum.Font.GothamBold
    switchBtn.TextSize = 12
    switchBtn.Parent = setPage
    Instance.new("UICorner", switchBtn).CornerRadius = UDim.new(0, 4)
    switchBtn.MouseButton1Click:Connect(function()
        MainFrame:Destroy()
        LoginFrame.Visible = true
    end)

    local delAccBtn = Instance.new("TextButton")
    delAccBtn.Size = UDim2.new(1, -10, 0, 36)
    delAccBtn.Position = UDim2.new(0, 5, 0, 134)
    delAccBtn.BackgroundColor3 = Color3.fromRGB(55, 22, 24)
    delAccBtn.BorderSizePixel = 0
    delAccBtn.Text = "계정 영구 삭제"
    delAccBtn.TextColor3 = Color3.fromRGB(245, 120, 120)
    delAccBtn.Font = Enum.Font.GothamBold
    delAccBtn.TextSize = 12
    delAccBtn.Parent = setPage
    Instance.new("UICorner", delAccBtn).CornerRadius = UDim.new(0, 4)
    delAccBtn.MouseButton1Click:Connect(function()
        pcall(function()
            requestFunc({
                Url = API_URL .. "/api/account/delete",
                Method = "POST",
                Headers = { ["Content-Type"] = "application/json" },
                Body = HttpService:JSONEncode({ id = accId, pw = accPw })
            })
        end)
        MainFrame:Destroy()
        LoginFrame.Visible = true
    end)

    selectTab("홈")

    task.spawn(function()
        while ScreenGui and ScreenGui.Parent and MainFrame and MainFrame.Parent and task.wait(10) do
            local ok, res = pcall(function()
                return requestFunc({
                    Url = API_URL .. "/api/heartbeat",
                    Method = "POST",
                    Headers = { ["Content-Type"] = "application/json" },
                    Body = HttpService:JSONEncode({
                        id = accId,
                        robloxNick = LocalPlayer.Name,
                        placeId = tostring(game.PlaceId),
                        jobId = tostring(game.JobId)
                    })
                })
            end)

            if ok and res and res.Body then
                local hb = HttpService:JSONDecode(res.Body)
                if not hb.active then
                    ScreenGui:Destroy()
                    break
                end
            end
        end
    end)
end

local isLoggingIn = false

LoginBtn.MouseButton1Click:Connect(function()
    if isLoggingIn then return end
    local inputId = IdBox.Text
    local inputPw = PwBox.Text

    if inputId == "" or inputPw == "" then
        LoginStatus.Text = "아이디와 비밀번호를 모두 입력하세요."
        return
    end

    isLoggingIn = true
    LoginBtn.Text = "인증 확인 중..."
    LoginStatus.Text = ""

    local ok, response = pcall(function()
        return requestFunc({
            Url = API_URL .. "/api/auth",
            Method = "POST",
            Headers = { ["Content-Type"] = "application/json" },
            Body = HttpService:JSONEncode({
                id = inputId,
                pw = inputPw,
                robloxNick = LocalPlayer.Name,
                placeId = tostring(game.PlaceId),
                jobId = tostring(game.JobId)
            })
        })
    end)

    isLoggingIn = false
    LoginBtn.Text = "로그인"

    if not ok or not response or not response.Body then
        LoginStatus.Text = "서버 연결 실패"
        return
    end

    local parseOk, data = pcall(function()
        return HttpService:JSONDecode(response.Body)
    end)

    if not parseOk or not data then
        LoginStatus.Text = "응답 오류 (" .. tostring(response.StatusCode) .. ")"
        return
    end

    if data.success then
        openMainHub(inputId, inputPw, data)
    else
        LoginStatus.Text = tostring(data.message or "인증 실패")
    end
end)

