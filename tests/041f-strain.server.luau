-- Solo Server after 022 and 038a-safe. Record the actual camera pose and count Strain starts on Client.
local p=game.Players:GetPlayers()[1]
local plot=workspace.Plots[p:GetAttribute("PlotId")]
local bay=plot.f1.Front.SteelBay
local function exercise()
    local log = {}
    local start = time()
    for _, side in {"East","West"} do
        local shoe=bay[side].Shoe
        for _, r in {.82,.79,.81,.375} do
            shoe:SetAttribute("OriginalQuality",.375/r)
            task.wait(.3)
            local actual=plot:GetAttribute("PeakUtilization")
            assert(math.abs(actual-r)<.0001, tostring(actual))
            table.insert(log,{time()-start,side,actual})
        end
    end
    plot:SetAttribute("StrainTestLog",game.HttpService:JSONEncode(log))
end
task.delay(7,exercise)
return "scheduled"
