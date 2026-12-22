-- Solo Client with Inspect > Repairs open. Repeat after each step in the replay.
local p=game.Players.LocalPlayer
local plot=workspace.Plots[p:GetAttribute("PlotId")]
local g=p.PlayerGui.QuickBuild.BayInspection
local root=g.Parent
local w=g.Remedies
assert(g.Visible and w.Visible and root.Evacuate.Visible)
local size=root.AbsoluteSize
local a,b=w.AbsolutePosition,w.AbsoluteSize
assert(a.X>=0 and a.Y>=0 and a.X+b.X<=size.X and a.Y+b.Y<=size.Y)
for _,v in w:GetDescendants() do
    if v:IsA("GuiButton") then assert(v.AbsoluteSize.X>=44 and v.AbsoluteSize.Y>=44,v.Name) end
    if v:IsA("TextLabel") and v.Visible then assert(v.TextFits,v:GetFullName()) end
end
if w.Terms.Text:find("Post still overloaded") then
    assert(not w.Apply.Interactable and w.Apply:GetAttribute("Caption")=="Ineffective")
end
if w.Now.Text:find("complete") or w.Now.Text:find("removed") then
    assert(not w.Apply.Interactable and w.Terms.Text=="Balance $"..p:GetAttribute("Cash"))
end
return {w.Heading.Title.Text,w.Now.Text,w.After.Text,w.Terms.Text,w.Apply.Interactable,p:GetAttribute("Cash"),plot:GetAttribute("PeakUtilization"),tostring(size)}
