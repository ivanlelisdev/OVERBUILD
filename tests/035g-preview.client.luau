-- Studio Client command only. Run after 022 and the 035g setup in solo Play.
local run = game:GetService("RunService")
assert(run:IsStudio() and run:IsClient(), "Studio client only")
local player = game.Players.LocalPlayer
local gui = player.PlayerGui
local live = workspace.Plots[player:GetAttribute("PlotId")].f1
local bay = live:Clone()
local frame = bay.Front.SteelBay
local support = frame.East
local socket = support.Shoe:GetAttribute("SocketId")
assert(socket == "f1/se" and support.Shoe:GetAttribute("ComponentId") == "post/1/1/0")
local function postCount()
    local seen = {}
    local count = 0
    for _, item in bay:GetDescendants() do
        local id = item:GetAttribute("ComponentId")
        if item.Name == "Shoe" and id and not seen[id] then
            seen[id] = true
            count += 1
        end
    end
    return count
end
assert(postCount() == 4 and bay:GetAttribute("PostCapacityWU") == 128, "Use the four-post starter fixture")
assert(not gui:FindFirstChild("SupportLab"), "Close the previous preview first")

local screen = Instance.new("ScreenGui")
screen.Name = "SupportLab"
screen.DisplayOrder = 100
screen.ScreenInsets = Enum.ScreenInsets.CoreUISafeInsets
screen.ResetOnSpawn = true
local navy = Color3.fromRGB(8, 27, 54)
local gold = Color3.fromRGB(255, 209, 51)
local panel = Instance.new("Frame")
panel.Name = "Panel"
panel.Active = true
panel.BackgroundColor3 = navy
panel.Size = UDim2.fromScale(1, 1)
panel.Parent = screen

local view = Instance.new("ViewportFrame")
view.Name = "View"
view.Position = UDim2.fromOffset(0, 36)
view.Size = UDim2.new(1, 0, 1, -100)
view.BackgroundColor3 = Color3.fromRGB(181, 220, 245)
view.Ambient = Color3.fromRGB(180, 188, 205)
view.LightColor = Color3.fromRGB(255, 245, 227)
view.LightDirection = Vector3.new(-.6, -1, -.3)
view.Parent = panel
local camera = Instance.new("Camera")
camera.FieldOfView = 34
camera.Parent = view
view.CurrentCamera = camera
bay:PivotTo(CFrame.identity)
bay.Parent = view

-- Use only the avatar's anchored visual parts for scale.
local character = player.Character
local bounds, size = character:GetBoundingBox()
for _, part in character:GetDescendants() do
    if part:IsA("BasePart") and part.Archivable then
        local visual = part:Clone()
        for _, child in visual:GetChildren() do
            if not child:IsA("DataModelMesh") and not child:IsA("SurfaceAppearance") then child:Destroy() end
        end
        visual.Anchored = true
        visual.CFrame = CFrame.new(-4, -5 + size.Y / 2, 10) * bounds:ToObjectSpace(part.CFrame)
        visual.Parent = view
    end
end

local function fit()
    local size = view.AbsoluteSize
    local distance = math.max(36, 43 * size.Y / math.max(1, size.X))
    camera.CFrame = CFrame.lookAt(Vector3.new(.66, .19, 1).Unit * distance, Vector3.zero)
end
view:GetPropertyChangedSignal("AbsoluteSize"):Connect(fit)
local title = Instance.new("TextLabel")
title.Name = "Title"
title.Size = UDim2.new(1, 0, 0, 36)
title.Text = "TEST COPY   /   Floor 1   /   Southeast"
title.Font = Enum.Font.GothamBold
title.TextSize = 15
title.TextColor3 = gold
title.BackgroundTransparency = 1
title.Parent = panel

local function button(name, x, width, color)
    local b = Instance.new("TextButton")
    b.Name = name
    b.Text = name
    b.Font = Enum.Font.GothamBold
    b.TextSize = 15
    b.BackgroundColor3 = color
    b.TextColor3 = navy
    b.Size = UDim2.fromOffset(width, 44)
    b.Position = UDim2.new(.5, x, 1, -54)
    b.Parent = panel
    Instance.new("UICorner", b)
    return b
end
local toggle = button("Toggle", -36, 116, gold)
local close = button("Close", 88, 64, Color3.new(1, 1, 1))
local summary = title:Clone()
summary.Name = "Rating"
summary.TextColor3 = Color3.new(1, 1, 1)
summary.Position = UDim2.new(.5, -154, 1, -54)
summary.Size = UDim2.fromOffset(112, 44)
summary.Parent = panel

-- Keep the exact assembly outside the viewport until Undo or Close.
local parked = Instance.new("Folder")
parked.Name = "Parked"
parked.Parent = screen
local function render()
    local installed = support.Parent == frame
    local posts = postCount()
    bay:SetAttribute("PostCapacityWU", posts * 32)
    summary.Text = string.format("%d posts\n%d WU rated", posts, posts * 32)
    toggle.Text = installed and "Remove SE" or "Undo"
end
toggle.Activated:Connect(function()
    support.Parent = support.Parent == frame and parked or frame
    render()
end)
close.Activated:Connect(function() screen:Destroy() end)
render()
screen.Parent = gui
fit()
return "SupportLab ready"
