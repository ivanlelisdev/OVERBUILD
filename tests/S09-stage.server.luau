-- Disposable two-generator tower. Record during the lead-in.
local plot=workspace.Plots[game.Players:GetPlayers()[1]:GetAttribute("PlotId")]
local function health(model,h)
    for _,part in model:GetDescendants() do if part.Name=="Post" then part:SetAttribute("Health",h) end end
end
task.delay(8,function()
    health(plot.f2,0)
    task.wait(2)
    health(plot.f2,1)
    task.wait(.6)
    health(plot.f1,0)
end)
return "scheduled"
