-- Run on the Studio client after assignment and QuickBuild initialization.
local gui=game.Players.LocalPlayer.PlayerGui
local q=gui.QuickBuild
local count=0
for _,screen in {q,gui.ExplorationHUD,gui.PassengerPanel,gui.AudioSettings,gui.StructuralInspection} do
    for _,v in screen:GetDescendants() do
        if v:IsA("TextButton") and v~=q.Backdrop and v~=gui.AudioSettings.Levels then
            assert(v:FindFirstChild("Base"),v:GetFullName())
            if v.Text~="" then
                assert(v.TextTransparency==1 and v.Base.Face.Caption.Text==v.Text,v:GetFullName())
            end
            count+=1
        elseif v:IsA("TextLabel") then
            assert(v.Font==Enum.Font.FredokaOne,v:GetFullName())
        end
    end
end
return "PASS "..count.." Rivet controls"
