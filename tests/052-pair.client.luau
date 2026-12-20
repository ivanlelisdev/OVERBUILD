-- Disposable Edit only. Inject this LocalScript into StarterPlayerScripts.
local player=game.Players.LocalPlayer
local r=game.ReplicatedStorage
local signal=r:WaitForChild("Test052")
local plot=workspace.Plots:WaitForChild("plot-1")
local ride=r:WaitForChild("RideLift")
signal.OnClientEvent:Connect(function()
    signal:FireServer(ride:InvokeServer(plot.Name,"Passenger",0,2))
end)
repeat task.wait(.1) until player:GetAttribute("PlotId") and player.Character and player.Character:FindFirstChild("HumanoidRootPart")
if player:GetAttribute("PlotId")==plot.Name then
    repeat task.wait(.2) until (player.Character.HumanoidRootPart.Position-plot.ScaleSpawn.Position).Magnitude<12
    assert(r.PlaceFoundation:InvokeServer("base",plot.Name,80).code=="COMMITTED")
    for level=1,3 do
        task.wait(.4)
        assert(r.CommitFloor:InvokeServer("test"..level,plot.Name,level,120,nil,"office").code=="COMMITTED")
    end
end
signal:FireServer("ready")
