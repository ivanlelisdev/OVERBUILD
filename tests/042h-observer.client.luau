-- Inject into StarterPlayerScripts alongside the server test.
local player=game.Players.LocalPlayer
local r=game.ReplicatedStorage
local report=r:WaitForChild("Check042h")
local plot=workspace.Plots["plot-1"]
repeat task.wait(.1) until player:GetAttribute("PlotId")
if player:GetAttribute("PlotId")==plot.Name then
    local character=player.Character or player.CharacterAdded:Wait()
    local root=character:WaitForChild("HumanoidRootPart")
    repeat task.wait(.2) until (root.Position-plot.ScaleSpawn.Position).Magnitude<12
    local base=r.PlaceFoundation:InvokeServer("base",plot.Name,80)
    assert(base.code=="COMMITTED",base.code)
    for i=1,3 do
        task.wait(.4)
        local result=r.CommitFloor:InvokeServer("test"..i,plot.Name,i,120,nil,"office")
        assert(result.code=="COMMITTED",result.code)
    end
end
repeat task.wait(.1) until plot:GetAttribute("DropSequence")==1 and plot:GetAttribute("ObservedBreaks")
local raw=plot:GetAttribute("ObservedBreaks")
local snapshot=game:GetService("HttpService"):JSONDecode(raw)
if snapshot.sequence~=1 then
    repeat task.wait(.1) until plot:GetAttribute("ObservedBreaks")~=raw
    raw=plot:GetAttribute("ObservedBreaks")
    snapshot=game:GetService("HttpService"):JSONDecode(raw)
end
assert(table.concat(snapshot.failed,",")=="post/2/0/-1,post/2/0/0,post/2/1/-1,post/2/1/0")
assert(table.concat(snapshot.survivors,",")=="f1")
report:FireServer(raw)
