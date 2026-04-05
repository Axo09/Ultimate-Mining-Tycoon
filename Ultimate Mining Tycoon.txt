setrobloxinput(true)

local lp = game:GetService("Players").LocalPlayer
local rs = game:GetService("RunService")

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

local pickIdx = 1
local priceFilters = {0, 100, 500, 1500, 5000, 15000}
local filterIdx = 1
local distLimits = {100, 150, 200, 300, 500, 1000}
local distIdx = 2

local hud = Drawing.new("Text")
hud.Size = 18
hud.Color = Color3.fromRGB(255, 30, 30)
hud.Outline = true
hud.Visible = true

spawn(function()
    local h_down, j_down, k_down, l_down = false, false, false, false
    while true do
        if iskeypressed(0x48) then
            if not h_down then pickIdx = math.max(pickIdx - 1, 1); h_down = true end
        else h_down = false end

        if iskeypressed(0x4A) then
            if not j_down then pickIdx = math.min(pickIdx + 1, #picks); j_down = true end
        else j_down = false end

        if iskeypressed(0x4B) then
            if not k_down then 
                filterIdx = filterIdx + 1
                if filterIdx > #priceFilters then filterIdx = 1 end
                k_down = true 
            end
        else k_down = false end

        if iskeypressed(0x4C) then
            if not l_down then
                distIdx = distIdx + 1
                if distIdx > #distLimits then distIdx = 1 end
                l_down = true
            end
        else l_down = false end

        local screen = workspace.CurrentCamera.ViewportSize
        hud.Position = Vector2.new(screen.X - 500, screen.Y - 120)

        local p = picks[pickIdx]
        hud.Text = "[ MINING ESP ]\nPickaxe: " .. p.n .. " (" .. p.s .. ")\nMin Value: $" .. priceFilters[filterIdx] .. "+\nMax Dist: " .. distLimits[distIdx] .. "\n[H] Prev | [J] Next | [K] Price | [L] Dist"
        task.wait(0.05)
    end
end)

local activeOres = {}
spawn(function()
    while true do
        local folder = workspace:FindFirstChild("PlacedOre")
        local char = lp.Character
        if folder and char and char:FindFirstChild("HumanoidRootPart") then
            local myPos = char.HumanoidRootPart.Position
            local strength = picks[pickIdx].s
            local minPrice = priceFilters[filterIdx]
            local maxD = distLimits[distIdx]
            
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

local cache = {}
rs.RenderStepped:Connect(function()
    local rendered = {}
    local strength = picks[pickIdx].s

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
