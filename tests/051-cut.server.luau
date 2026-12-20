-- Run once after 051-ride. Start the same ascent on Client within 12 seconds.
local p=game.Players:GetPlayers()[1]
local plot=workspace.Plots[p:GetAttribute("PlotId")]
local root=p.Character.HumanoidRootPart
root.CFrame=CFrame.new(plot.Construction.Landings.Call0.Position+Vector3.new(-2,0,-2))
task.wait(.4)
task.spawn(function()
    local deadline=time()+12
    repeat task.wait() until root.Anchored or time()>deadline
    assert(root.Anchored)
    task.wait(1.3)
    for _,post in plot.f2:GetDescendants() do
        if post.Name=="Post" then post:SetAttribute("Health",0) end
    end
end)
