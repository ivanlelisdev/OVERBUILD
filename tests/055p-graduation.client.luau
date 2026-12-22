-- Studio client after graduation. Repeat after replay and respawn in the same session.
local p=game.Players.LocalPlayer
local plot=workspace.Plots[p:GetAttribute("PlotId")]
local api=game.ReplicatedStorage.HankPractice
local receipt=assert(p:GetAttribute("GraduateReceipt"))
assert(p:GetAttribute("HankLessons")==8 and p:GetAttribute("SiteTitle")=="Site graduate")
for n=1,8 do assert(p:GetAttribute("HankLesson"..n)) end
local gui=p.PlayerGui.FirstShift
assert(gui:GetAttribute("EngineeringComplete"))
local rank=p:GetAttribute("TowerTitle")
local count=p:GetAttribute("TitleCount")
local revision=plot:GetAttribute("SupportRevision")
local previous=gui:GetAttribute("CheckedReceipt")
assert(not previous or previous==receipt)
gui:SetAttribute("CheckedReceipt",receipt)
for _=1,3 do
    assert(api:InvokeServer("Resume").receipt==receipt)
    assert(not api:InvokeServer("Survivors","expired",1))
end
assert(p:GetAttribute("GraduateReceipt")==receipt)
assert(p:GetAttribute("TowerTitle")==rank and p:GetAttribute("TitleCount")==count)
assert(plot:GetAttribute("SupportRevision")==revision)
return {receipt,rank,count,plot:GetAttribute("OperatingFloorCount")}
