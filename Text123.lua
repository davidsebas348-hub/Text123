if not game:IsLoaded() then game.Loaded:Wait() end

-- SERVICIOS
local Players = game:GetService("Players")
local Player = Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Workspace = game:GetService("Workspace")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

-- GUI PRINCIPAL
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "SBS_HUB"
screenGui.ResetOnSpawn = false
screenGui.Parent = PlayerGui

local mainFrame = Instance.new("Frame")
mainFrame.Size = UDim2.new(0,500,0,350)
mainFrame.Position = UDim2.new(0.5,-250,0.5,-175)
mainFrame.BackgroundColor3 = Color3.fromRGB(0,0,0)
mainFrame.BorderSizePixel = 0
mainFrame.Parent = screenGui

local stroke = Instance.new("UIStroke", mainFrame)
stroke.Color = Color3.fromRGB(255,255,255)
stroke.Thickness = 2

-- DRAG GUI PRINCIPAL
do
    local dragging, dragStart, startPos, dragInput
    local function update(input)
        local delta = input.Position - dragStart
        mainFrame.Position = UDim2.new(
            startPos.X.Scale, startPos.X.Offset + delta.X,
            startPos.Y.Scale, startPos.Y.Offset + delta.Y
        )
    end

    mainFrame.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startPos = mainFrame.Position
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then dragging = false end
            end)
        end
    end)

    mainFrame.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
            dragInput = input
        end
    end)

    UserInputService.InputChanged:Connect(function(input)
        if input == dragInput and dragging then update(input) end
    end)
end

-- TITULO
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1,0,0,50)
title.Position = UDim2.new(0,0,0,0)
title.BackgroundColor3 = Color3.fromRGB(0,0,0)
title.Text = "SBS HUB | STEAL COOKIE"
title.TextColor3 = Color3.fromRGB(255,255,255)
title.Font = Enum.Font.GothamBold
title.TextScaled = true
title.TextWrapped = true
title.TextXAlignment = Enum.TextXAlignment.Center
title.TextYAlignment = Enum.TextYAlignment.Center
title.Parent = mainFrame

local line = Instance.new("Frame", mainFrame)
line.Size = UDim2.new(1,0,0,2)
line.Position = UDim2.new(0,0,0,50)
line.BackgroundColor3 = Color3.fromRGB(255,255,255)

-- FRAMES LATERALES
local leftFrame = Instance.new("Frame", mainFrame)
leftFrame.Size = UDim2.new(0,150,1,-52)
leftFrame.Position = UDim2.new(0,0,0,52)
leftFrame.BackgroundColor3 = Color3.fromRGB(0,0,0)

local rightFrame = Instance.new("Frame", mainFrame)
rightFrame.Size = UDim2.new(1,-150,1,-52)
rightFrame.Position = UDim2.new(0,150,0,52)
rightFrame.BackgroundColor3 = Color3.fromRGB(0,0,0)

local midLine = Instance.new("Frame", mainFrame)
midLine.Size = UDim2.new(0,2,1,-52)
midLine.Position = UDim2.new(0,150,0,52)
midLine.BackgroundColor3 = Color3.fromRGB(255,255,255)

-- FUNCIONES PARA BOTONES
local function createButton(parent,text,y,callback)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1,-20,0,30)
    b.Position = UDim2.new(0,10,0,y)
    b.BackgroundColor3 = Color3.fromRGB(20,20,20)
    b.TextColor3 = Color3.fromRGB(255,255,255)
    b.Text = text
    b.Font = Enum.Font.GothamBold
    b.TextSize = 14
    b.BorderSizePixel = 0
    b.Parent = parent
    b.MouseEnter:Connect(function() b.BackgroundColor3 = Color3.fromRGB(40,40,40) end)
    b.MouseLeave:Connect(function() b.BackgroundColor3 = Color3.fromRGB(20,20,20) end)
    b.MouseButton1Click:Connect(callback)
end

local function clearFrame(frame)
    for _, v in pairs(frame:GetChildren()) do
        if v:IsA("TextButton") or v:IsA("TextLabel") then
            v:Destroy()
        end
    end
end

-- SUBMENUS
local menuOrder = {"MAIN","COOKIES","GRANDMAN","KEYS","OCULTAR","YOUTUBE"}
local menuData = {
    ["MAIN"] = {"LocalPlayer","Invisible","DESYNC","TROLL","Instant Prompt"},
    ["COOKIES"] = {"AUTO STEAL COOKIES","ESP COOKIES"},
    ["GRANDMAN"] = {"TRAP GRANDMAN","ESP GRANDMAN"},
    ["KEYS"] = {"ESP KEYS","TP KEYS + DOORS","ESP KEYS V2"},
    ["OCULTAR"] = {"OCULTAR DOORS","OCULTAR WALLS/PARTS","OCULTAR DRAWERS","OCULTAR EXTRA"},
    ["YOUTUBE"] = {"YOUTUBE:SBS HUB","SUSCRIBETE :)"}
}

-- CREAR SUBMENUS Y BOTONES
local yPos = 10
for _, menu in ipairs(menuOrder) do
    createButton(leftFrame, menu, yPos, function()
        clearFrame(rightFrame)
        local titleLabel = Instance.new("TextLabel", rightFrame)
        titleLabel.Size = UDim2.new(1,0,0,30)
        titleLabel.BackgroundTransparency = 1
        titleLabel.TextColor3 = Color3.fromRGB(255,255,255)
        titleLabel.Text = menu
        titleLabel.Font = Enum.Font.GothamBold
        titleLabel.TextSize = 18

        local oy = 40
        for _, opt in ipairs(menuData[menu]) do
            createButton(rightFrame,opt,oy,function()
                if menu=="MAIN" then
                    if opt=="LocalPlayer" then
                        loadstring(game:HttpGet("https://raw.githubusercontent.com/davidsebas348-hub/Text8/refs/heads/main/Text8.lua",true))()
                    elseif opt=="Invisible" then
                        loadstring(game:HttpGet("https://raw.githubusercontent.com/davidsebas348-hub/Text25/refs/heads/main/Text25.lua",true))()
                    elseif opt=="DESYNC" then
                        loadstring(game:HttpGet("https://raw.githubusercontent.com/davidsebas348-hub/Text24/refs/heads/main/Text23.lua",true))()
                    elseif opt=="TROLL" then
                        loadstring(game:HttpGet("https://raw.githubusercontent.com/davidsebas348-hub/Text117/refs/heads/main/Text117.lua",true))()
                    elseif opt=="Instant Prompt" then
                        loadstring(game:HttpGet("https://raw.githubusercontent.com/davidsebas348-hub/Text110/refs/heads/main/Text110",true))()
                    end
                elseif menu=="COOKIES" then
                    if opt=="AUTO STEAL COOKIES" then
                        loadstring(game:HttpGet("https://raw.githubusercontent.com/davidsebas348-hub/Text111/refs/heads/main/Text111.lua", true))()
                    elseif opt=="ESP COOKIES" then
                        loadstring(game:HttpGet("https://raw.githubusercontent.com/davidsebas348-hub/Text112/refs/heads/main/Text112.lua", true))()
                    end
                elseif menu=="GRANDMAN" then
                    if opt=="TRAP GRANDMAN" then
                        loadstring(game:HttpGet("https://raw.githubusercontent.com/davidsebas348-hub/Text113/refs/heads/main/Text113.lua", true))()
                    elseif opt=="ESP GRANDMAN" then
                        loadstring(game:HttpGet("https://raw.githubusercontent.com/davidsebas348-hub/Text114/refs/heads/main/Text114.lua", true))()
                    end
                elseif menu=="KEYS" then
                    if opt=="ESP KEYS" then
                        loadstring(game:HttpGet("https://raw.githubusercontent.com/davidsebas348-hub/Text116/refs/heads/main/Text116.lua", true))()
                    elseif opt=="TP KEYS + DOORS" then
                        loadstring(game:HttpGet("https://raw.githubusercontent.com/davidsebas348-hub/Text115/refs/heads/main/Text115.lua", true))()
                    elseif opt=="ESP KEYS V2" then
                        loadstring(game:HttpGet("https://raw.githubusercontent.com/davidsebas348-hub/Text121/refs/heads/main/Text121.lua", true))()
                    end
                elseif menu=="OCULTAR" then
                    if opt=="OCULTAR DOORS" then
                        loadstring(game:HttpGet("https://raw.githubusercontent.com/davidsebas348-hub/Text118/refs/heads/main/Text118.lua", true))()
                    elseif opt=="OCULTAR WALLS/PARTS" then
                        loadstring(game:HttpGet("https://raw.githubusercontent.com/davidsebas348-hub/Text119/refs/heads/main/Text119.lua", true))()
                    elseif opt=="OCULTAR DRAWERS" then
                        loadstring(game:HttpGet("https://raw.githubusercontent.com/davidsebas348-hub/Text120/refs/heads/main/Text120.lua", true))()
                    elseif opt=="OCULTAR EXTRA" then
                        loadstring(game:HttpGet("https://raw.githubusercontent.com/davidsebas348-hub/Text122/refs/heads/main/Text122.lua", true))()
                    end
                elseif menu=="YOUTUBE" then
                    if opt=="YOUTUBE:SEBAS SCRIPT" then
                        print("Botón YouTube ejecutado")
                    elseif opt=="SUSCRIBETE :)" then
                        print("Botón Suscribete ejecutado")
                    end
                end
            end)
            oy = oy + 40
        end
    end)
    yPos = yPos + 35
end

-- ICONO SBS ORIGINAL
local toggle = Instance.new("TextButton", screenGui)
toggle.Size = UDim2.new(0,60,0,60)
toggle.Position = UDim2.new(1,-80,0,20)
toggle.BackgroundColor3 = Color3.fromRGB(20,20,20)
toggle.Text = "SBS"
toggle.TextColor3 = Color3.fromRGB(255,255,255)
toggle.Font = Enum.Font.GothamBold
toggle.TextSize = 24
toggle.BorderSizePixel = 0

local corner = Instance.new("UICorner", toggle)
corner.CornerRadius = UDim.new(0.3,0)

-- Drag seguro del icono
do
    local dragging, dragStart, startPos, dragInput
    local function update(input)
        local delta = input.Position - dragStart
        toggle.Position = UDim2.new(
            startPos.X.Scale, startPos.X.Offset + delta.X,
            startPos.Y.Scale, startPos.Y.Offset + delta.Y
        )
    end

    toggle.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startPos = toggle.Position
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then dragging = false end
            end)
        end
    end)

    toggle.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
            dragInput = input
        end
    end)

    UserInputService.InputChanged:Connect(function(input)
        if input == dragInput and dragging then update(input) end
    end)
end

local open = true
toggle.MouseButton1Click:Connect(function()
    open = not open
    mainFrame.Visible = open
end)
