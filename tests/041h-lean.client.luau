-- Solo Client after 022 and 038a-safe. Use the same two generator floors for all cases.
local p=game.Players.LocalPlayer
local plot=workspace.Plots[p:GetAttribute("PlotId")]
local f=plot.f1
local deck=plot.f2.Deck.Deck
local original=deck.CFrame
local name="Lean_"..plot.Name
local keys={"PeakUtilization","VulnerableSide","OutwardMomentXZ","TippingRatio"}
local saved={}
for _,key in keys do saved[key]=f:GetAttribute(key) end
local function restore()
    for _,key in keys do f:SetAttribute(key,saved[key]) end
    task.wait(.35)
end
local function check(force,ratio)
    f:SetAttribute("TippingRatio",ratio)
    f:SetAttribute("OutwardMomentXZ",force)
    f:SetAttribute("PeakUtilization",ratio)
    task.wait(.4)
    assert(deck.CFrame==original,"collision deck moved")
    local visual=workspace:FindFirstChild(name)
    if ratio<=1 then
        assert(not visual and deck.LocalTransparencyModifier==0 and deck.Transparency==0,"safe tower leaned")
        return 0
    end
    assert(visual,"missing lean")
    local upper=visual:FindFirstChild("f2_Deck")
    assert(upper and not upper.CanCollide and not upper.CanQuery and not upper.CanTouch)
    assert(deck.Transparency==1 and upper.Transparency<1)
    local hingeCount=0
    for _,piece in visual:GetChildren() do
        if piece.Name=="f1_Shoe" then
            local foot=piece.Position-piece.CFrame.UpVector*piece.Size.Y/2
            for _,bay in {f.Front,f.Rear} do
                for _,side in {"East","West"} do
                    local shoe=bay.SteelBay[side].Shoe
                    local rest=shoe.Position-shoe.CFrame.UpVector*shoe.Size.Y/2
                    if (foot-rest).Magnitude<.001 then hingeCount+=1 end
                end
            end
        end
    end
    assert(hingeCount==2,"unseated hinge")
    local up=upper.CFrame.UpVector
    local offset=upper.Position-original.Position
    local axis=Vector3.new(force.X,0,force.Y).Unit
    assert(offset:Dot(axis)>0 and up:Dot(axis)>0,"wrong lean direction")
    assert(math.deg(math.acos(up.Y))<=3.001)
    assert((Vector3.new(up.X,0,up.Z).Unit-axis).Magnitude<.001)
    return offset.X
end
local ok,result=pcall(function()
    check(Vector2.zero,.375)
    check(Vector2.xAxis,.95)
    local east=check(Vector2.xAxis,1.25)
    local west=check(-Vector2.xAxis,1.25)
    assert(math.abs(east+west)<.001,"asymmetric lean")
    check(Vector2.yAxis,2)
    check(-Vector2.yAxis,2)
    check(Vector2.zero,.375)
    return {east=east,west=west}
end)
restore()
assert(ok,result)
return result
