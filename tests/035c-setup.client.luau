-- Solo client after 022. Stop Play to reset the test camera.
local c=workspace.CurrentCamera
local r=game:GetService("RunService")
r:BindToRenderStep("JointView",Enum.RenderPriority.Camera.Value+1,function()
    c.CFrame=CFrame.lookAt(Vector3.new(-23,9,-12),Vector3.new(-36,10,-30))
end)
task.wait(.5)
local p=game.Players.LocalPlayer
local id=p:GetAttribute("PlotId")
local result=game.ReplicatedStorage.CommitFloor:InvokeServer("joint",id,1,120,nil,"structural")
assert(result.code=="COMMITTED")
local f=workspace.Plots[id]:WaitForChild("f1")
return {f.Front.SteelBay.East.Shoe:GetAttribute("SocketId"),p:GetAttribute("Cash")}
