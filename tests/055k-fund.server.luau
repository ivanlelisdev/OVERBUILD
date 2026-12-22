-- Disposable high-capacity fixture in solo Studio, after 022.
assert(game:GetService("RunService"):IsStudio())
local p=game.Players:GetPlayers()[1]
p:SetAttribute("Cash",4000)
return p:GetAttribute("Cash")
