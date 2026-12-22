-- Run in solo Play within ten studs of Hank after his greeting.
local p=game.Players.LocalPlayer
local hank=workspace:FindFirstChild("ForemanHank")
assert(hank and hank:FindFirstChild("Gesture"),"Foreman rig missing")
local joints,parts={},0
for _,v in hank:GetDescendants() do
    if v:IsA("Motor6D") then table.insert(joints,v) end
    if v:IsA("BasePart") then
        assert(not v.CanCollide and not v.CanQuery and not v.CanTouch)
        parts+=1
    end
end
assert(#joints==8)
local function checkIdle()
    task.wait(.13)
    assert(hank:GetAttribute("Pose")=="Idle")
    assert(hank.Blueprint.Transparency==1 and hank.Index.Transparency==1)
end
local ev=hank.Gesture
ev:Fire("Stop")
checkIdle()
local height=hank:GetExtentsSize().Y
assert(height>5 and height<6)
local samples=0
for _,name in {"Wave","Point","Inspect","React"} do
    ev:Fire(name)
    for i=1,15 do
        task.wait(.05)
        assert(hank:GetAttribute("Pose")==name)
        for _,j in joints do
            assert((j.Part0.CFrame*j.C0).Position:FuzzyEq(j.Part1.Position,.002),j.Name)
        end
        for _,v in hank:GetChildren() do
            if v.Name=="Palm" then assert((v.Position-hank.Head.Position).Magnitude>1.05) end
        end
        samples+=1
    end
    assert((hank.Blueprint.Transparency==0)==(name=="Inspect"))
    assert((hank.Index.Transparency==0)==(name=="Point"))
    ev:Fire("Stop")
    checkIdle()
end
ev:Fire("Inspect")
task.wait(.55)
ev:Fire("React")
task.wait(.5)
assert(hank.Blueprint.Transparency==1)
task.wait(2.5)
checkIdle()
ev:Fire("Inspect")
task.wait(.5)
p.Character:PivotTo(CFrame.new(hank.Root.Position+Vector3.new(-20,2,0)))
task.wait(.4)
checkIdle()
return {samples,parts,height,p.Character:GetExtentsSize().Y}
