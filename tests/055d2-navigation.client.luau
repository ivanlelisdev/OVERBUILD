-- Solo Studio client with a sheet open. See docs/visual-prototypes/055d2 for the sequence.
local player=game.Players.LocalPlayer
local gui=player.PlayerGui
local q=gui.QuickBuild
local service=game.GuiService
local exit=q:FindFirstChild("Evacuate") or gui.AudioSettings:FindFirstChild("Evacuate")
assert(exit and exit.Visible,"missing emergency action")
local p=exit.AbsolutePosition+exit.AbsoluteSize/2
local top=gui:GetGuiObjectsAtPosition(p.X,p.Y)
local found=false
for _,v in top do
    if v:IsA("GuiButton") then assert(v==exit,v.Name.." intercepts evacuation") found=true break end
end
assert(found,"no button hit")
local sheet=q.FloorTools.Visible and q.FloorTools or q.RentSummary.Visible and q.RentSummary or q.BayInspection.Visible and q.BayInspection
if sheet then
    for _,v in sheet:GetDescendants() do
        if v:IsA("GuiButton") then assert(math.min(v.AbsoluteSize.X,v.AbsoluteSize.Y)>=44,v.Name) end
        if v:IsA("TextLabel") and v.Visible then assert(v.TextFits,v.Name.." "..v.Text) end
    end
end
return "PASS "..tostring(q.AbsoluteSize).." "..(service.SelectedObject and service.SelectedObject.Name or "pointer")
