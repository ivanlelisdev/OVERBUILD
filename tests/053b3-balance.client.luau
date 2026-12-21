-- Solo Client after 022 and 038a-safe on the 32-stud contact grid. Leaves the edge retracted.
local id = game.Players.LocalPlayer:GetAttribute("PlotId")
local plot = workspace.Plots[id]
local top = plot.f2
local function edge(length)
    local r = game.ReplicatedStorage.ExtendEdge:InvokeServer(id,2,length,plot:GetAttribute("SupportRevision"))
    assert(r.code == "COMMITTED",r.code)
    task.wait(.3)
end
local function near(actual,expected)
    assert(math.abs(actual-expected)<1e-6, tostring(actual).." expected "..expected)
end
local function check(moment)
    assert(plot:GetAttribute("SolverVerified"))
    assert(plot.Foundation:GetAttribute("TransferredWU") == 48)
    assert(plot.Foundation:GetAttribute("MassSampleCount") == 4)
    assert(top:GetAttribute("GroundedPostCount") == 4 and top:GetAttribute("PostCapacityWU") == 128)
    near(top:GetAttribute("SupportMarginCells"), .5-moment/24)
    near(plot.f1:GetAttribute("SupportMarginCells"), .5-moment/48)
    near(top:GetAttribute("ReactionWU_se"), 6+moment/2)
    near(top:GetAttribute("ReactionWU_sw"), 6-moment/2)
    assert(top:GetAttribute("EquipmentOffsetCells") == Vector2.zero)
end
check(0)
edge(3)
check(6*1.5/32)
edge(0)
check(0)
return "PASS extension and retraction at constant 48 WU and unchanged supports"
