-- Client after 047a-design
local p=game.Players.LocalPlayer
local r=game.ReplicatedStorage.Recovery
local cash=p:GetAttribute("Cash")
assert(r:InvokeServer("Claim",999).code=="INVALID")
local result=r:InvokeServer("Claim")
assert(result.code=="PAID" and result.amount==60,result.code)
assert(r:InvokeServer("Claim").code=="EMPTY")
task.wait(.2)
assert(p:GetAttribute("Cash")==cash+60)
return "two net 120 losses paid 60 once"
