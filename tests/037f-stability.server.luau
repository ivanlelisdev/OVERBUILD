-- Disposable solo Server after 022 and 036-vertical-load with upper = "generator".
local stability = require(assert(game.ServerScriptService:FindFirstChild("Stability"), "missing Stability"))
for _, case in {{0,"Stable"},{.799999,"Stable"},{.8,"Caution"},{.949999,"Caution"},{.95,"Critical"},{1,"Critical"},{1.000001,"Overloaded"}} do
    local label, damage = stability.classify(case[1])
    assert(label == case[2] and damage == (case[1] > 1))
end
local plot = workspace.Plots[game.Players:GetPlayers()[1]:GetAttribute("PlotId")]
local floor = plot.f1
local joint = floor.Front.SteelBay.West.Shoe
local original = joint:GetAttribute("OriginalQuality")
local health = joint:GetAttribute("Health")
local function check(quality, expected, damage)
    joint:SetAttribute("OriginalQuality",quality)
    task.wait(.45)
    assert(plot:GetAttribute("SolverVerified"))
    for _, target in {plot,floor} do
        assert(target:GetAttribute("StabilityClass") == expected, target.Name .. " " .. tostring(target:GetAttribute("StabilityClass")))
        assert(target:GetAttribute("PredictsDamage") == damage)
    end
    assert(plot.f2:GetAttribute("StabilityClass") == "Stable")
    assert(plot.Foundation:GetAttribute("StabilityClass") == "Stable")
    assert(joint:GetAttribute("Health") == health)
end
check(10/32,"Critical",false)
assert(plot:GetAttribute("PeakUtilization") == 1)
check(10/32/1.000001,"Overloaded",true)
check(original,"Stable",false)
local shoes = {}
for _, face in {floor.Front, floor.Rear} do
    for _, column in {face.SteelBay.West,face.SteelBay.East} do
        table.insert(shoes,column.Shoe)
        column.Shoe:SetAttribute("Health",0)
    end
end
task.wait(.25)
for _, item in {plot,floor,plot.f2} do assert(item:GetAttribute("StabilityClass") == "Disconnected") end
for _, shoe in shoes do shoe:SetAttribute("Health",health) end
check(original,"Stable",false)
return "PASS exact threshold, slight overload forecast only, weakest post, disconnected, restored"
