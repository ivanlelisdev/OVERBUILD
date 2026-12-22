-- Studio Client after skipping and restoring all floors. Use the actual HUD hit boxes.
local g=game.Players.LocalPlayer.PlayerGui
local b=g.ExplorationHUD.Bar
local talk=g.FirstShift.Talk
assert(talk.Visible and b.Recovery.Visible)
local small,overlap={},{}
local function visible(v)
    while v and v~=g do
        if v:IsA("GuiObject") and not v.Visible or v:IsA("ScreenGui") and not v.Enabled then return false end
        v=v.Parent
    end
    return true
end
for _,root in {g.FirstShift,g.QuickBuild,g.ExplorationHUD,g.AudioSettings} do
    for _,v in root:GetDescendants() do
        if v:IsA("GuiButton") and visible(v) then
            if math.min(v.AbsoluteSize.X,v.AbsoluteSize.Y)<44 then table.insert(small,v.Name) end
            if v~=talk then
                local extent=(v.AbsolutePosition+v.AbsoluteSize):Min(talk.AbsolutePosition+talk.AbsoluteSize)
                    -v.AbsolutePosition:Max(talk.AbsolutePosition)
                if extent.X>0 and extent.Y>0 then overlap[v.Name]=tostring(extent) end
            end
        end
    end
end
local focus=game:GetService("GuiService").SelectedObject
return {size=tostring(b.AbsoluteSize),small=small,overlap=overlap,focus=focus and focus.Name or "none",
    report=b.Recovery.Report.Base.Face.Caption.Text,advice=g.FirstShift.Advice.Visible}
