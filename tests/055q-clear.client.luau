-- After skipping and restoring five offices, check both Hank actions on each device.
local g=game.Players.LocalPlayer.PlayerGui
local b=g.ExplorationHUD.Bar
local f=g.FirstShift
local report=b.Recovery.Report.Base.Face.Caption
assert(b.Recovery.Visible and report.TextFits and report.Text:find("Recovered",1,true),report.Text)
local function visible(v)
    while v and v~=g do
        if v:IsA("GuiObject") and not v.Visible or v:IsA("ScreenGui") and not v.Enabled then return false end
        v=v.Parent
    end
    return true
end

for _,button in {f.Talk,f.Advice} do
    local pos,size=button.AbsolutePosition,button.AbsoluteSize
    assert(visible(button) and button.Base.Face.Caption.TextFits,button.Name)
    assert(math.min(size.X,size.Y)>=44 and pos.X>=0 and pos.Y>=0 and pos.X+size.X<=b.AbsoluteSize.X)
    local function clear(v)
        if button==v or not visible(v) then return end
        local d=(pos+size):Min(v.AbsolutePosition+v.AbsoluteSize)-pos:Max(v.AbsolutePosition)
        assert(d.X<=0 or d.Y<=0,button.Name.." overlaps "..v.Name.." by "..tostring(d))
    end
    for _,v in {b.Capacity,b.Milestone,b.Recovery} do clear(v) end
    for _,root in {f,g.QuickBuild,g.ExplorationHUD,g.AudioSettings} do
        for _,v in root:GetDescendants() do
            if v:IsA("GuiButton") then clear(v) end
        end
    end
end
return {"PASS",tostring(b.AbsoluteSize),tostring(f.Talk.AbsoluteSize),tostring(f.Advice.AbsoluteSize)}
