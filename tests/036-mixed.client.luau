-- After the generator comparison. Exercise every remaining use and a shift.
local p = game.Players.LocalPlayer
local id = p:GetAttribute("PlotId")
local plot = workspace.Plots[id]
for i, use in {"residential", "retail", "office"} do
    local result = game.ReplicatedStorage.CommitFloor:InvokeServer("mix"..i, id, i+2, 120, nil, use)
    assert(result.code == "COMMITTED", result.code)
end
local function verify()
    task.wait(.4)
    for i, total in {76, 60, 36, 24, 10} do
        assert(plot["f"..i]:GetAttribute("VerticalLoadWU") == total)
    end
end
verify()
assert(game.ReplicatedStorage.ShiftFloor:InvokeServer(id, 5, .5, 5).code == "COMMITTED")
verify()
return "PASS five uses, 76/60/36/24/10 WU before and after shift"
