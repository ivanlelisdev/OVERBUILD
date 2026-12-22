local p=game.Players.LocalPlayer
local plot=workspace.Plots[p:GetAttribute("PlotId")]
local m=plot.f1
local post=m.Front.SteelBay.West.Post
local cam=workspace.CurrentCamera
cam.CameraType=Enum.CameraType.Scriptable
local cf=CFrame.lookAt(post.Position+Vector3.new(-12,1,15),post.Position-Vector3.new(0,2,0))
local rs=game:GetService("RunService")
rs:UnbindFromRenderStep("MatchJ")
rs:BindToRenderStep("MatchJ",3000,function() cam.CFrame=cf end)
task.wait(.3)
return {plot.Name,tostring(cam.ViewportSize)}
