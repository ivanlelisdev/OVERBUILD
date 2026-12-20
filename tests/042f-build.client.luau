-- Fresh solo Client after 022. Build high enough to reach the next plot.
local r = game.ReplicatedStorage
local id = game.Players.LocalPlayer:GetAttribute("PlotId")
assert(id=="plot-1")
for i=1,6 do
    local quote = r.PreviewFloor:InvokeServer(id,i,"office")
    assert(quote.code=="QUOTED",quote.code)
    local receipt = r.CommitFloor:InvokeServer("cross"..i,id,i,120,nil,"office",quote.token)
    assert(receipt.code=="COMMITTED",receipt.code)
    task.wait(.35)
end
return "six offices"
