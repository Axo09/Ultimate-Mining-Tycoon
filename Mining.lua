setrobloxinput(true)

local lp = game:GetService("Players").LocalPlayer
local rs = game:GetService("RunService")
local Mouse = lp:GetMouse()

local Main_window = Drawing.new("Square")
Main_window.Visible = true
Main_window.Transparency = 1
Main_window.ZIndex = 10
Main_window.Color = Color3.fromHex("#060b5b")
Main_window.Position = Vector2.new(32, 40)
Main_window.Size = Vector2.new(507, 334)
Main_window.Filled = true

local Title = Drawing.new("Text")
Title.Visible = true
Title.Transparency = 1
Title.ZIndex = 30
Title.Color = Color3.fromHex("#FFFFFF")
Title.Position = Main_window.Position + Vector2.new(145, 0)
Title.Text = "Ultimate Mining Tycoon Esp"
Title.Size = 22
Title.Center = false
Title.Outline = true
Title.Font = 3

local Title_Background = Drawing.new("Square")
Title_Background.Visible = true
Title_Background.Transparency = 1
Title_Background.ZIndex = 20
Title_Background.Color = Color3.fromHex("#250ecd")
Title_Background.Position = Main_window.Position + Vector2.new(0, 0)
Title_Background.Size = Vector2.new(507, 23)
Title_Background.Filled = true

local Pickaxe = Drawing.new("Text")
Pickaxe.Visible = true
Pickaxe.Transparency = 1
Pickaxe.ZIndex = 50
Pickaxe.Color = Color3.fromHex("#FFFFFF")
Pickaxe.Position = Main_window.Position + Vector2.new(38, 45)
Pickaxe.Text = "Pickaxe"
Pickaxe.Size = 17
Pickaxe.Center = false
Pickaxe.Outline = true
Pickaxe.Font = 3

local Pickaxe_Selection = Drawing.new("Square")
Pickaxe_Selection.Visible = true
Pickaxe_Selection.Transparency = 1
Pickaxe_Selection.Color = Color3.fromHex("#250ecd")
Pickaxe_Selection.Filled = true
Pickaxe_Selection.Size = Vector2.new(134, 24)
Pickaxe_Selection.Position = Vector2.new(40, 107)
Pickaxe_Selection.ZIndex = 40

local Pickaxe_Selection_Text = Drawing.new("Text")
Pickaxe_Selection_Text.Visible = true
Pickaxe_Selection_Text.Text = "Rusty"
Pickaxe_Selection_Text.Size = 19
Pickaxe_Selection_Text.Outline = false
Pickaxe_Selection_Text.Font = 3
Pickaxe_Selection_Text.Color = Color3.fromHex("#ffffff")
Pickaxe_Selection_Text.Position = Pickaxe_Selection.Position + Vector2.new(5, 2.5)
Pickaxe_Selection_Text.ZIndex = 42

local Pickaxe_Selection_Arrow = Drawing.new("Text")
Pickaxe_Selection_Arrow.Visible = true
Pickaxe_Selection_Arrow.Text = "▼"
Pickaxe_Selection_Arrow.Size = 15.2
Pickaxe_Selection_Arrow.Outline = false
Pickaxe_Selection_Arrow.Color = Color3.fromHex("#ffffff")
Pickaxe_Selection_Arrow.Position = Pickaxe_Selection.Position + Vector2.new(134 - 20, 2.5)
Pickaxe_Selection_Arrow.ZIndex = 42

local Pickaxe_Selection_Items = {}
local picksList = {"Rusty", "Copper", "Iron", "Steel", "Platinum", "Titanium", "Infernum", "Diamond", "Mithril", "Adamantium", "Unobtainium"}

for i, v in ipairs(picksList) do
    local bx = Drawing.new("Square")
    bx.Visible = false
    bx.Transparency = 1
    bx.Color = Color3.fromHex("#333333")
    bx.Filled = true
    bx.Size = Vector2.new(134, 24)
    bx.Position = Pickaxe_Selection.Position + Vector2.new(0, 24 * i)
    bx.ZIndex = 45
    
    local tx = Drawing.new("Text")
    tx.Visible = false
    tx.Text = v
    tx.Size = 19
    tx.Outline = false
    tx.Font = 3
    tx.Color = Color3.fromHex("#FFFFFF")
    tx.Position = bx.Position + Vector2.new(5, 2.5)
    tx.ZIndex = 46
    
    table.insert(Pickaxe_Selection_Items, {Box = bx, Text = tx, Value = v})
end

local Minimum_value = Drawing.new("Text")
Minimum_value.Visible = true
Minimum_value.Transparency = 1
Minimum_value.ZIndex = 70
Minimum_value.Color = Color3.fromHex("#FFFFFF")
Minimum_value.Position = Main_window.Position + Vector2.new(179, 115)
Minimum_value.Text = "Minimum ore value"
Minimum_value.Size = 17
Minimum_value.Center = false
Minimum_value.Outline = true
Minimum_value.Font = 3

local Minimum_Value_Selection = Drawing.new("Square")
Minimum_Value_Selection.Visible = true
Minimum_Value_Selection.Transparency = 1
Minimum_Value_Selection.Color = Color3.fromHex("#444444")
Minimum_Value_Selection.Filled = true
Minimum_Value_Selection.Size = Vector2.new(464, 10)
Minimum_Value_Selection.Position = Vector2.new(53.5, 202)
Minimum_Value_Selection.ZIndex = 60

local Minimum_Value_Selection_Value = 100
local Minimum_Value_Selection_Knob = Drawing.new("Square")
Minimum_Value_Selection_Knob.Visible = true
Minimum_Value_Selection_Knob.Transparency = 1
Minimum_Value_Selection_Knob.Color = Color3.fromHex("#2b00ff")
Minimum_Value_Selection_Knob.Filled = true
Minimum_Value_Selection_Knob.Size = Vector2.new(20, 20)
Minimum_Value_Selection_Knob.Position = Minimum_Value_Selection.Position + Vector2.new(464 * 0.003333 - 10, -5)
Minimum_Value_Selection_Knob.ZIndex = 61
Minimum_Value_Selection_Knob.Corner = 100

local Minimum_Value_Selection_ValueText = Drawing.new("Text")
Minimum_Value_Selection_ValueText.Visible = true
Minimum_Value_Selection_ValueText.Text = "100$"
Minimum_Value_Selection_ValueText.Size = 16
Minimum_Value_Selection_ValueText.Center = true
Minimum_Value_Selection_ValueText.Outline = true
Minimum_Value_Selection_ValueText.Color = Color3.new(1, 1, 1)
Minimum_Value_Selection_ValueText.Position = Minimum_Value_Selection.Position + Vector2.new(464/2, -15)
Minimum_Value_Selection_ValueText.ZIndex = 62

local Message = Drawing.new("Text")
Message.Visible = true
Message.Transparency = 1
Message.ZIndex = 80
Message.Color = Color3.fromHex("#8b8989")
Message.Position = Main_window.Position + Vector2.new(251, 190)
Message.Text = "(If the ESP doesn't show anything, it means your pickaxe"
Message.Size = 20
Message.Center = true
Message.Outline = true
Message.Font = 3

local Message2 = Drawing.new("Text")
Message2.Visible = true
Message2.Transparency = 1
Message2.ZIndex = 90
Message2.Color = Color3.fromHex("#817f7f")
Message2.Position = Message.Position + Vector2.new(-170, 10)
Message2.Text = "isn't strong enough to mine minerals of that value)"
Message2.Size = 20
Message2.Center = false
Message2.Outline = true
Message2.Font = 3

local Render_Distance = Drawing.new("Text")
Render_Distance.Visible = true
Render_Distance.Transparency = 1
Render_Distance.ZIndex = 100
Render_Distance.Color = Color3.fromHex("#FFFFFF")
Render_Distance.Position = Main_window.Position + Vector2.new(151, 226)
Render_Distance.Text = "Maximum render distance"
Render_Distance.Size = 17
Render_Distance.Center = false
Render_Distance.Outline = true
Render_Distance.Font = 3

local Render_Distance_Selection = Drawing.new("Square")
Render_Distance_Selection.Visible = true
Render_Distance_Selection.Transparency = 1
Render_Distance_Selection.Color = Color3.fromHex("#444444")
Render_Distance_Selection.Filled = true
Render_Distance_Selection.Size = Vector2.new(464, 10)
Render_Distance_Selection.Position = Vector2.new(53.5, 307)
Render_Distance_Selection.ZIndex = 110

local Render_Distance_Selection_Value = 150
local Render_Distance_Selection_Knob = Drawing.new("Square")
Render_Distance_Selection_Knob.Visible = true
Render_Distance_Selection_Knob.Transparency = 1
Render_Distance_Selection_Knob.Color = Color3.fromHex("#2b00ff")
Render_Distance_Selection_Knob.Filled = true
Render_Distance_Selection_Knob.Size = Vector2.new(20, 20)
Render_Distance_Selection_Knob.Position = Render_Distance_Selection.Position + Vector2.new(464 * 0.03 - 10, -5)
Render_Distance_Selection_Knob.ZIndex = 111
Render_Distance_Selection_Knob.Corner = 100

local Render_Distance_Selection_ValueText = Drawing.new("Text")
Render_Distance_Selection_ValueText.Visible = true
Render_Distance_Selection_ValueText.Text = "150"
Render_Distance_Selection_ValueText.Size = 16
Render_Distance_Selection_ValueText.Center = true
Render_Distance_Selection_ValueText.Outline = true
Render_Distance_Selection_ValueText.Color = Color3.new(1, 1, 1)
Render_Distance_Selection_ValueText.Position = Render_Distance_Selection.Position + Vector2.new(464/2, -15)
Render_Distance_Selection_ValueText.ZIndex = 112

local Teleports = Drawing.new("Text")
Teleports.Visible = true
Teleports.Transparency = 1
Teleports.ZIndex = 150
Teleports.Color = Color3.fromHex("#FFFFFF")
Teleports.Position = Main_window.Position + Vector2.new(302, 45)
Teleports.Text = "Teleports"
Teleports.Size = 17
Teleports.Center = false
Teleports.Outline = true
Teleports.Font = 3

local Plot_Teleport = Drawing.new("Square")
Plot_Teleport.Visible = true
Plot_Teleport.Transparency = 1
Plot_Teleport.ZIndex = 120
Plot_Teleport.Color = Color3.fromHex("#250ecd")
Plot_Teleport.Position = Teleports.Position + Vector2.new(-122, 23.5)
Plot_Teleport.Size = Vector2.new(104, 21)
Plot_Teleport.Filled = true
local Plot_Teleport_Text = Drawing.new("Text")
Plot_Teleport_Text.Text = "Your Plot"
Plot_Teleport_Text.Size = 17
Plot_Teleport_Text.Center = true
Plot_Teleport_Text.Outline = true
Plot_Teleport_Text.Font = 3
Plot_Teleport_Text.Color = Color3.fromHex("#ffffff")
Plot_Teleport_Text.Position = Plot_Teleport.Position + Vector2.new(104/2, 2.5)
Plot_Teleport_Text.Visible = true
Plot_Teleport_Text.ZIndex = 122

local Shop_Teleport = Drawing.new("Square")
Shop_Teleport.Visible = true
Shop_Teleport.Transparency = 1
Shop_Teleport.ZIndex = 130
Shop_Teleport.Color = Color3.fromHex("#250ecd")
Shop_Teleport.Position = Teleports.Position + Vector2.new(94, 23.5)
Shop_Teleport.Size = Vector2.new(104, 21)
Shop_Teleport.Filled = true
local Shop_Teleport_Text = Drawing.new("Text")
Shop_Teleport_Text.Text = "Shop"
Shop_Teleport_Text.Size = 17
Shop_Teleport_Text.Center = true
Shop_Teleport_Text.Outline = true
Shop_Teleport_Text.Font = 3
Shop_Teleport_Text.Color = Color3.fromHex("#ffffff")
Shop_Teleport_Text.Position = Shop_Teleport.Position + Vector2.new(104/2, 2.5)
Shop_Teleport_Text.Visible = true
Shop_Teleport_Text.ZIndex = 132

local Mine_Teleport = Drawing.new("Square")
Mine_Teleport.Visible = true
Mine_Teleport.Transparency = 1
Mine_Teleport.ZIndex = 140
Mine_Teleport.Color = Color3.fromHex("#250ecd")
Mine_Teleport.Position = Teleports.Position + Vector2.new(-14, 23.5)
Mine_Teleport.Size = Vector2.new(104, 21)
Mine_Teleport.Filled = true
local Mine_Teleport_Text = Drawing.new("Text")
Mine_Teleport_Text.Text = "Mine"
Mine_Teleport_Text.Size = 17
Mine_Teleport_Text.Center = true
Mine_Teleport_Text.Outline = true
Mine_Teleport_Text.Font = 3
Mine_Teleport_Text.Color = Color3.fromHex("#ffffff")
Mine_Teleport_Text.Position = Mine_Teleport.Position + Vector2.new(104/2, 2.5)
Mine_Teleport_Text.Visible = true
Mine_Teleport_Text.ZIndex = 142

local Hide_The_Ui = Drawing.new("Text")
Hide_The_Ui.Visible = true
Hide_The_Ui.Transparency = 1
Hide_The_Ui.ZIndex = 170
Hide_The_Ui.Color = Color3.fromHex("#FFFFFF")
Hide_The_Ui.Position = Main_window.Position + Vector2.new(187, 285)
Hide_The_Ui.Text = "Keybind to hide"
Hide_The_Ui.Size = 17
Hide_The_Ui.Center = false
Hide_The_Ui.Outline = true
Hide_The_Ui.Font = 3

local Keybind_To_Hide = Drawing.new("Square")
Keybind_To_Hide.Visible = true
Keybind_To_Hide.Transparency = 1
Keybind_To_Hide.Color = Color3.fromHex("#250ecd")
Keybind_To_Hide.Filled = true
Keybind_To_Hide.Size = Vector2.new(134, 14)
Keybind_To_Hide.Position = Vector2.new(218.5, 349)
Keybind_To_Hide.ZIndex = 160
local Keybind_To_Hide_Text = Drawing.new("Text")
Keybind_To_Hide_Text.Text = "[ V ]"
Keybind_To_Hide_Text.Size = 14
Keybind_To_Hide_Text.Center = true
Keybind_To_Hide_Text.Outline = false
Keybind_To_Hide_Text.Font = 3
Keybind_To_Hide_Text.Color = Color3.fromHex("#ffffff")
Keybind_To_Hide_Text.Position = Keybind_To_Hide.Position + Vector2.new(134/2, 0)
Keybind_To_Hide_Text.Visible = true
Keybind_To_Hide_Text.ZIndex = 162

local Keybind_To_Hide_Key = 0x56
local Keybind_To_Hide_IsListening = false

local KeyNames = {[48]="0",[49]="1",[50]="2",[51]="3",[52]="4",[53]="5",[54]="6",[55]="7",[56]="8",[57]="9",[8]="Backspace",[9]="Tab",[13]="Enter",[16]="Shift",[17]="Ctrl",[18]="Alt",[27]="Esc",[32]="Space",[65]="A",[66]="B",[67]="C",[68]="D",[69]="E",[70]="F",[71]="G",[72]="H",[73]="I",[74]="J",[75]="K",[76]="L",[77]="M",[78]="N",[79]="O",[80]="P",[81]="Q",[82]="R",[83]="S",[84]="T",[85]="U",[86]="V",[87]="W",[88]="X",[89]="Y",[90]="Z"}

local function tpPlot()
    local char = lp.Character
    if not char or not char:FindFirstChild("HumanoidRootPart") then return end

    local plotId = lp:GetAttribute("PlotId")
    if not plotId then return end

    local plotsFolder = workspace:FindFirstChild("Plots")
    if not plotsFolder then return end

    local myPlot = plotsFolder:FindFirstChild(tostring(plotId))
    if not myPlot then return end

    local centre = myPlot:FindFirstChild("Centre")
    if centre then
        char.HumanoidRootPart.CFrame = centre.CFrame + Vector3.new(0, 5, 0)
    end
end

local function tpShop()
    local char = lp.Character
    if char and char:FindFirstChild("HumanoidRootPart") then
        char.HumanoidRootPart.CFrame = CFrame.new(-1550, 10, 20)
    end
end

local function tpMine()
    local char = lp.Character
    if char and char:FindFirstChild("HumanoidRootPart") then
        char.HumanoidRootPart.CFrame = CFrame.new(-1889, 7, -193)
    end
end

local dragging = nil
local dragStart = nil
local startPos = nil
local lastMouse1 = false
local lastTogglePress = 0

spawn(function()
    while true do
        wait(0.01)
        if isrbxactive() then
            local mouse1 = ismouse1pressed()
            local mPos = Vector2.new(Mouse.X, Mouse.Y)

            if Keybind_To_Hide_IsListening then
                for i = 1, 100 do
                    if iskeypressed(i) and not mouse1 then 
                        Keybind_To_Hide_Key = i
                        Keybind_To_Hide_IsListening = false
                        local keyName = KeyNames[i] or string.char(i)
                        Keybind_To_Hide_Text.Text = "[ " .. keyName .. " ]"
                        Keybind_To_Hide_Text.Color = Color3.fromHex("#ffffff")
                        lastTogglePress = tick()
                        break
                    end
                end
            else
                if iskeypressed(Keybind_To_Hide_Key) and (tick() - lastTogglePress) > 0.3 then
                    lastTogglePress = tick()
                    local newState = not Main_window.Visible
                    Main_window.Visible = newState
                    Title.Visible = newState
                    Title_Background.Visible = newState
                    Pickaxe_Selection.Visible = newState
                    Pickaxe.Visible = newState
                    Minimum_Value_Selection.Visible = newState
                    Minimum_Value_Selection_Knob.Visible = newState
                    Minimum_Value_Selection_ValueText.Visible = newState
                    Minimum_value.Visible = newState
                    Message.Visible = newState
                    Message2.Visible = newState
                    Render_Distance.Visible = newState
                    Render_Distance_Selection.Visible = newState
                    Render_Distance_Selection_Knob.Visible = newState
                    Render_Distance_Selection_ValueText.Visible = newState
                    Plot_Teleport.Visible = newState
                    Plot_Teleport_Text.Visible = newState
                    Shop_Teleport.Visible = newState
                    Shop_Teleport_Text.Visible = newState
                    Mine_Teleport.Visible = newState
                    Mine_Teleport_Text.Visible = newState
                    Teleports.Visible = newState
                    Keybind_To_Hide.Visible = newState
                    Keybind_To_Hide_Text.Visible = newState
                    Hide_The_Ui.Visible = newState
                    
                    if newState then 
                        Pickaxe_Selection_Text.Visible = true
                        Pickaxe_Selection_Arrow.Visible = true
                    else
                        Pickaxe_Selection_Text.Visible = false
                        Pickaxe_Selection_Arrow.Visible = false
                        for _, item in ipairs(Pickaxe_Selection_Items) do
                            item.Box.Visible = false
                            item.Text.Visible = false
                        end
                    end
                end
            end

            if mouse1 and not lastMouse1 then
                if Plot_Teleport.Visible and mPos.X >= Plot_Teleport.Position.X and mPos.X <= Plot_Teleport.Position.X + Plot_Teleport.Size.X and mPos.Y >= Plot_Teleport.Position.Y and mPos.Y <= Plot_Teleport.Position.Y + Plot_Teleport.Size.Y then
                    pcall(tpPlot)
                end
                
                if Shop_Teleport.Visible and mPos.X >= Shop_Teleport.Position.X and mPos.X <= Shop_Teleport.Position.X + Shop_Teleport.Size.X and mPos.Y >= Shop_Teleport.Position.Y and mPos.Y <= Shop_Teleport.Position.Y + Shop_Teleport.Size.Y then
                    pcall(tpShop)
                end
                
                if Mine_Teleport.Visible and mPos.X >= Mine_Teleport.Position.X and mPos.X <= Mine_Teleport.Position.X + Mine_Teleport.Size.X and mPos.Y >= Mine_Teleport.Position.Y and mPos.Y <= Mine_Teleport.Position.Y + Mine_Teleport.Size.Y then
                    pcall(tpMine)
                end

                if Keybind_To_Hide.Visible and mPos.X >= Keybind_To_Hide.Position.X and mPos.X <= Keybind_To_Hide.Position.X + Keybind_To_Hide.Size.X and mPos.Y >= Keybind_To_Hide.Position.Y and mPos.Y <= Keybind_To_Hide.Position.Y + Keybind_To_Hide.Size.Y then
                    Keybind_To_Hide_IsListening = true
                    Keybind_To_Hide_Text.Text = "..."
                    Keybind_To_Hide_Text.Color = Color3.fromHex("#FFFF00")
                end

                if Pickaxe_Selection.Visible and mPos.X >= Pickaxe_Selection.Position.X and mPos.X <= Pickaxe_Selection.Position.X + Pickaxe_Selection.Size.X and mPos.Y >= Pickaxe_Selection.Position.Y and mPos.Y <= Pickaxe_Selection.Position.Y + Pickaxe_Selection.Size.Y then
                    local isOpen = Pickaxe_Selection_Items[1].Box.Visible
                    for _, item in ipairs(Pickaxe_Selection_Items) do
                        item.Box.Visible = not isOpen
                        item.Text.Visible = not isOpen
                    end
                end

                if Pickaxe_Selection_Items[1].Box.Visible then
                    for _, item in ipairs(Pickaxe_Selection_Items) do
                        if mPos.X >= item.Box.Position.X and mPos.X <= item.Box.Position.X + item.Box.Size.X and mPos.Y >= item.Box.Position.Y and mPos.Y <= item.Box.Position.Y + item.Box.Size.Y then
                            Pickaxe_Selection_Text.Text = item.Value
                            for _, it in ipairs(Pickaxe_Selection_Items) do
                                it.Box.Visible = false
                                it.Text.Visible = false
                            end
                        end
                    end
                end

                if Main_window.Visible and mPos.X >= Title_Background.Position.X and mPos.X <= Title_Background.Position.X + Title_Background.Size.X and mPos.Y >= Title_Background.Position.Y and mPos.Y <= Title_Background.Position.Y + Title_Background.Size.Y then
                    dragging = Main_window
                    dragStart = mPos
                    startPos = Main_window.Position
                end

                if Minimum_Value_Selection_Knob.Visible and mPos.X >= Minimum_Value_Selection_Knob.Position.X and mPos.X <= Minimum_Value_Selection_Knob.Position.X + Minimum_Value_Selection_Knob.Size.X and mPos.Y >= Minimum_Value_Selection_Knob.Position.Y and mPos.Y <= Minimum_Value_Selection_Knob.Position.Y + Minimum_Value_Selection_Knob.Size.Y then
                    dragging = Minimum_Value_Selection_Knob
                    dragStart = mPos
                    startPos = Minimum_Value_Selection_Knob.Position
                end

                if Render_Distance_Selection_Knob.Visible and mPos.X >= Render_Distance_Selection_Knob.Position.X and mPos.X <= Render_Distance_Selection_Knob.Position.X + Render_Distance_Selection_Knob.Size.X and mPos.Y >= Render_Distance_Selection_Knob.Position.Y and mPos.Y <= Render_Distance_Selection_Knob.Position.Y + Render_Distance_Selection_Knob.Size.Y then
                    dragging = Render_Distance_Selection_Knob
                    dragStart = mPos
                    startPos = Render_Distance_Selection_Knob.Position
                end
            end

            if not mouse1 and lastMouse1 then
                dragging = nil
            end

            if dragging and mouse1 then
                local delta = mPos - dragStart
                dragging.Position = startPos + delta
                
                if dragging == Minimum_Value_Selection_Knob then
                    local minX = Minimum_Value_Selection.Position.X
                    local maxX = Minimum_Value_Selection.Position.X + Minimum_Value_Selection.Size.X
                    if dragging.Position.X < minX then dragging.Position = Vector2.new(minX, dragging.Position.Y) end
                    if dragging.Position.X > maxX then dragging.Position = Vector2.new(maxX, dragging.Position.Y) end
                    dragging.Position = Vector2.new(dragging.Position.X, Minimum_Value_Selection.Position.Y - 5)
                    local percent = (dragging.Position.X - minX) / (Minimum_Value_Selection.Size.X)
                    local value = 0 + (15000 - 0) * percent
                    Minimum_Value_Selection_Value = value
                    Minimum_Value_Selection_ValueText.Text = tostring(math.floor(value)) .. "$"
                
                elseif dragging == Render_Distance_Selection_Knob then
                    local minX = Render_Distance_Selection.Position.X
                    local maxX = Render_Distance_Selection.Position.X + Render_Distance_Selection.Size.X
                    if dragging.Position.X < minX then dragging.Position = Vector2.new(minX, dragging.Position.Y) end
                    if dragging.Position.X > maxX then dragging.Position = Vector2.new(maxX, dragging.Position.Y) end
                    dragging.Position = Vector2.new(dragging.Position.X, Render_Distance_Selection.Position.Y - 5)
                    local percent = (dragging.Position.X - minX) / (Render_Distance_Selection.Size.X)
                    local value = 0 + (5000 - 0) * percent
                    Render_Distance_Selection_Value = value
                    Render_Distance_Selection_ValueText.Text = tostring(math.floor(value))
                
                elseif dragging == Main_window then
                    Title.Position = dragging.Position + Vector2.new(97, 0)
                    Title_Background.Position = dragging.Position + Vector2.new(0, 0)
                    Pickaxe.Position = dragging.Position + Vector2.new(38, 45)
                    Pickaxe_Selection.Position = dragging.Position + Vector2.new(8, 67)
                    Pickaxe_Selection_Text.Position = Pickaxe_Selection.Position + Vector2.new(5, 2.5)
                    Pickaxe_Selection_Arrow.Position = Pickaxe_Selection.Position + Vector2.new(134 - 20, 2.5)
                    for i, item in ipairs(Pickaxe_Selection_Items) do
                        item.Box.Position = Pickaxe_Selection.Position + Vector2.new(0, 24 * i)
                        item.Text.Position = item.Box.Position + Vector2.new(5, 2.5)
                    end
                    Minimum_value.Position = dragging.Position + Vector2.new(179, 115)
                    Minimum_Value_Selection.Position = dragging.Position + Vector2.new(21.5, 162)
                    local percent1 = (Minimum_Value_Selection_Value - 0) / (15000 - 0)
                    Minimum_Value_Selection_Knob.Position = Minimum_Value_Selection.Position + Vector2.new(464 * percent1 - 10, -5)
                    Minimum_Value_Selection_ValueText.Position = Minimum_Value_Selection.Position + Vector2.new(464/2, -15)
                    
                    Message.Position = dragging.Position + Vector2.new(251, 179)
                    Message2.Position = dragging.Position + Vector2.new(46, 202)
                    
                    Render_Distance.Position = dragging.Position + Vector2.new(151, 226)
                    Render_Distance_Selection.Position = dragging.Position + Vector2.new(21.5, 267)
                    local percent2 = (Render_Distance_Selection_Value - 0) / (5000 - 0)
                    Render_Distance_Selection_Knob.Position = Render_Distance_Selection.Position + Vector2.new(464 * percent2 - 10, -5)
                    Render_Distance_Selection_ValueText.Position = Render_Distance_Selection.Position + Vector2.new(464/2, -15)
                    
                    Teleports.Position = dragging.Position + Vector2.new(302, 45)
                    Plot_Teleport.Position = dragging.Position + Vector2.new(180, 68.5)
                    Plot_Teleport_Text.Position = Plot_Teleport.Position + Vector2.new(104/2, 21/2)
                    Shop_Teleport.Position = dragging.Position + Vector2.new(396, 68.5)
                    Shop_Teleport_Text.Position = Shop_Teleport.Position + Vector2.new(104/2, 21/2)
                    Mine_Teleport.Position = dragging.Position + Vector2.new(288, 68.5)
                    Mine_Teleport_Text.Position = Mine_Teleport.Position + Vector2.new(104/2, 21/2)
                    
                    Hide_The_Ui.Position = dragging.Position + Vector2.new(187, 285)
                    Keybind_To_Hide.Position = dragging.Position + Vector2.new(186.5, 309)
                    Keybind_To_Hide_Text.Position = Keybind_To_Hide.Position + Vector2.new(134/2, 14/2)
                end
            end
            
            lastMouse1 = mouse1
        end
    end
end)

local picks = {
    {n = "Rusty", s = 7}, {n = "Copper", s = 12}, {n = "Iron", s = 20},
    {n = "Steel", s = 35}, {n = "Platinum", s = 60}, {n = "Titanium", s = 100},
    {n = "Infernum", s = 200}, {n = "Diamond", s = 400}, {n = "Mithril", s = 600},
    {n = "Adamantium", s = 800}, {n = "Unobtainium", s = 1000}
}

local ores = {
    Tin = {v = 10, r = 6}, Iron = {v = 20, r = 6}, Lead = {v = 30, r = 7},
    Cobalt = {v = 50, r = 12}, Aluminium = {v = 65, r = 18}, Silver = {v = 150, r = 18},
    Uranium = {v = 180, r = 18}, Vanadium = {v = 240, r = 22}, Tungsten = {v = 300, r = 45},
    Gold = {v = 350, r = 22}, Titanium = {v = 400, r = 24}, Molybdenum = {v = 600, r = 75},
    Plutonium = {v = 1000, r = 99}, Palladium = {v = 1200, r = 120}, Mithril = {v = 2000, r = 200},
    Thorium = {v = 3200, r = 270}, Iridium = {v = 3700, r = 180}, Adamantium = {v = 4500, r = 300},
    Rhodium = {v = 15000, r = 300}, Unobtainium = {v = 30000, r = 340},
    Topaz = {v = 75, r = 6}, Emerald = {v = 200, r = 14}, Sapphire = {v = 250, r = 14},
    Ruby = {v = 300, r = 18}, Diamond = {v = 1500, r = 22}, Poudretteite = {v = 1700, r = 75},
    Zultanite = {v = 2300, r = 110}, Grandidierite = {v = 4500, r = 120}, Musgravite = {v = 5800, r = 150},
    Painite = {v = 12000, r = 200}
}

local activeOres = {}
local cache = {}

local function getCurrentPickaxeStrength()
    local currentName = Pickaxe_Selection_Text.Text
    for _, p in ipairs(picks) do
        if p.n == currentName then return p.s end
    end
    return 7 
end

spawn(function()
    while true do
        local folder = workspace:FindFirstChild("PlacedOre")
        local char = lp.Character
        if folder and char and char:FindFirstChild("HumanoidRootPart") then
            local myPos = char.HumanoidRootPart.Position
            local strength = getCurrentPickaxeStrength()
            local minPrice = Minimum_Value_Selection_Value
            local maxD = Render_Distance_Selection_Value
            local list = {}

            for _, ore in pairs(folder:GetChildren()) do
                if ore:IsA("MeshPart") then
                    local dist = (ore.Position - myPos).Magnitude
                    if dist <= maxD then
                        local mId = ore:GetAttribute("MineId")
                        if mId and ores[mId] then
                            local d = ores[mId]
                            if strength >= d.r and d.v >= minPrice then
                                table.insert(list, {obj = ore, data = d})
                            end
                        end
                    end
                end
            end
            activeOres = list
        end
        task.wait(1)
    end
end)

rs.RenderStepped:Connect(function()
    local rendered = {}
    local strength = getCurrentPickaxeStrength()

    for _, item in pairs(activeOres) do
        local obj = item.obj
        local d = item.data
        if obj and obj.Parent then
            local pos, onScreen = WorldToScreen(obj.Position)
            if onScreen then
                if not cache[obj] then
                    local txt = Drawing.new("Text")
                    txt.Size = 14
                    txt.Center = true
                    txt.Outline = true
                    cache[obj] = txt
                end
                
                local txt = cache[obj]
                txt.Visible = true
                txt.Position = pos
                txt.Text = obj:GetAttribute("MineId") .. " [$" .. d.v .. "]"
                
                if d.r >= strength * 0.8 then
                    txt.Color = Color3.fromRGB(255, 30, 30)
                else
                    txt.Color = Color3.fromRGB(30, 255, 30)
                end
                rendered[obj] = true
            end
        end
    end

    for obj, txt in pairs(cache) do
        if not rendered[obj] then
            txt.Visible = false
            if not obj or not obj.Parent then
                txt:Remove()
                cache[obj] = nil
            end
        end
    end
end)
