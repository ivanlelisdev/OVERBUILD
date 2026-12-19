local p = game.Players.LocalPlayer
local id = p:GetAttribute("PlotId")
local plot = workspace.Plots[id]
local rev = plot:GetAttribute("SupportRevision")
local r = game.ReplicatedStorage.ExtendEdge:InvokeServer(id, 2, 3, rev)
assert(r.code == "OUT_OF_BOUNDS", r.code)
assert(plot:GetAttribute("SupportRevision") == rev and not plot.f2:FindFirstChild("EastExtension"))
return "PASS overhang rejected without publishing geometry or revision"
