-- Solo client after the 022 foundation test. Press H when ready.
local player = game.Players.LocalPlayer
local id = player:GetAttribute("PlotId")
local rig = workspace.Plots[id].Foundation.MaterialHoist
local remote = game.ReplicatedStorage.RunHoist
local car = rig.Carriage
local pallet = car.Pallet
local base = car.Platform.Position
local cash = player:GetAttribute("Cash")
local releases = 0
local moved = pallet:GetPropertyChangedSignal("Parent"):Connect(function()
    releases += 1
end)
local function waitFor(state)
    local deadline = time() + 30
    repeat task.wait() until rig:GetAttribute("State") == state or time() > deadline
    assert(rig:GetAttribute("State") == state, state)
end
assert(remote:InvokeServer("plot-2") == "FORBIDDEN")
waitFor("Moving")
assert(remote:InvokeServer(id) == "ALREADY_STARTED")
local samples = 0
local peak = 0
while rig:GetAttribute("State") == "Moving" and pallet.Parent == car do
    local offset = pallet.Skid.Position - car.Platform.Position
    assert(math.abs(offset.Y - 0.45) < 0.001 and math.abs(offset.Z) < 0.001)
    assert(offset.X >= -5.001 and offset.X <= 0.001)
    peak = math.max(peak, car.Platform.Position.Y - base.Y)
    samples += 1
    task.wait()
end
waitFor("Returning")
assert(remote:InvokeServer(id) == "ALREADY_STARTED")
waitFor("Delivered")
task.wait(0.3)
moved:Disconnect()
assert(samples > 1 and math.abs(peak - 10) < 0.001)
assert(remote:InvokeServer(id) == "ALREADY_STARTED")
assert(releases == 1 and rig:GetAttribute("Releases") == 1)
assert(pallet.Parent == rig and rig.Pallet == pallet and not car:FindFirstChild("Pallet"))
assert((pallet.Skid.Position - rig.Landing.Position - Vector3.new(0,0.45,0)).Magnitude < 0.001)
assert((base - car.Platform.Position).Magnitude < 0.001 and player:GetAttribute("Cash") == cash)
return "PASS one release and empty return, samples " .. samples
