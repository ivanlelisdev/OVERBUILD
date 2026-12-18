-- Solo Studio Client after 022. Watch both voices independently of S04 machinery.
local f=workspace.PlotCrane.CraneAudio
for _,p in {f.Impact,f.Settle} do
    assert(p.IsReady and p.Wire.Connected)
    p:SetAttribute("Starts",0)
    p:GetPropertyChangedSignal("IsPlaying"):Connect(function()
        if p.IsPlaying then p:SetAttribute("Starts",p:GetAttribute("Starts")+1) end
    end)
end

local function expect(count)
    for _,p in {f.Impact,f.Settle} do
        assert(p:GetAttribute("Starts")==count and not p.IsPlaying, p.Name)
    end
end
local cam=workspace.CurrentCamera
cam.CameraType=Enum.CameraType.Scriptable
cam.CFrame=CFrame.lookAt(Vector3.new(-23,9,-12),Vector3.new(-36,4,-30))
local player=game.Players.LocalPlayer
local id=player:GetAttribute("PlotId")
local site=workspace.Plots[id].Deck.FoundationSite
local function press(p)
    assert(p.Enabled)
    p:InputHoldBegin()
    p:InputHoldEnd()
end
task.wait(.4)
press(site.PreviewPrompt)
task.wait(4.3)
assert(workspace:FindFirstChild("FloorPreview"))
expect(0)
press(site.PreviewPrompt)
task.wait(4)
expect(0)
local function buy(key, level, price)
    return game.ReplicatedStorage.CommitFloor:InvokeServer(key,id,level,price).code
end
assert(buy("wrong",1,0)~="COMMITTED")
task.wait(.8)
expect(0)
assert(buy("first",1,120)=="COMMITTED")
task.wait(.9)
expect(1)
assert(buy("first",1,120)=="COMMITTED")
assert(buy("duplicate",1,120)=="OCCUPIED")
task.wait(.9)
expect(1)
assert(buy("second",2,120)=="COMMITTED")
task.wait(.9)
expect(2)
assert(player:GetAttribute("Cash")==480)
cam.CameraType=Enum.CameraType.Custom
return "PASS preview, cancellation, rejection, replay, occupied and two distinct seats"
