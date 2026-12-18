-- Client after 022. Two complete bays, no rent.
local p = game.Players.LocalPlayer
local id = p:GetAttribute("PlotId")
local plot = workspace.Plots[id]
for i = 1, 2 do
    local r = game.ReplicatedStorage.CommitFloor:InvokeServer("bay"..i, id, i, 120, nil, "generator")
    assert(r.code == "COMMITTED", r.code)
    local bay = plot:WaitForChild("f"..i)
    assert(bay:GetAttribute("PostCapacityWU") == 128)
end
assert(p:GetAttribute("Cash") == 480)
local c=workspace.CurrentCamera
local r=game:GetService("RunService")
r:BindToRenderStep("JointView",Enum.RenderPriority.Camera.Value+1,function()
    c.CFrame=CFrame.lookAt(Vector3.new(-20,20,-13),Vector3.new(-36,20,-34))
end)
task.wait(.5)
