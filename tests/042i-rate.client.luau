-- Client before and after 042i-tick. Fresh solo Play per mode.
local paced=false
local plot=workspace.Plots[game.Players.LocalPlayer:GetAttribute("PlotId")]
if plot:GetAttribute("DropSequence") then
    local rate=plot:GetAttribute("MeasuredFPS")
    assert(rate and rate>0)
    local snapshot=game:GetService("HttpService"):JSONDecode(plot:GetAttribute("ObservedBreaks"))
    assert(#snapshot.failed==4 and #snapshot.survivors==0)
    return {fps=rate,ids=snapshot.failed}
end
local frames,elapsed=0,0
local connection
connection=game:GetService("RunService").PreRender:Connect(function(dt)
    if plot:GetAttribute("DropSequence") or elapsed>6 then
        connection:Disconnect()
        plot:SetAttribute("MeasuredFPS",frames/elapsed)
        return
    end
    frames+=1
    elapsed+=dt
    if paced then
        -- Bounded synthetic render cost, only on this disposable client.
        local deadline=os.clock()+.045
        while os.clock()<deadline do end
    end
end)
return "armed"
