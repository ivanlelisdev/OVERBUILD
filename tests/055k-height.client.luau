local p=game.Players.LocalPlayer
local id=p:GetAttribute("PlotId")
local plot=workspace.Plots[id]
local bar=p.PlayerGui.ExplorationHUD.Bar
local r=game.ReplicatedStorage
assert(game:GetService("RunService"):IsStudio())
local b=Instance.new("TextLabel")
b.Name="TestNotice"
b.Size=UDim2.fromOffset(270,34)
b.Position=UDim2.new(.5,-135,0,9)
b.BackgroundColor3=Color3.fromRGB(27,26,45)
b.TextColor3=Color3.new(1,1,1)
b.Text="STUDIO  •  HEIGHT FIXTURE"
b.Font=Enum.Font.GothamBold
b.TextSize=16
b.Parent=bar
local q=r.UpgradeFooting:InvokeServer("height",id,80)
return q.code
