-- Solo client after 022 and 035g-setup. Capture system audio during the lead-in.
local p=game.Players.LocalPlayer
local plot=workspace.Plots[p:GetAttribute("PlotId")]
local q=p.PlayerGui.QuickBuild
local mix=game.SoundService.OverbuildMix
local alarm=assert(q:FindFirstChild("BreakAlarm"),"missing first-break priority")
local impact=q.BreakImpact
local motor=workspace.PlotCrane.CraneAudio.Motor
local joint=plot.f1.Front.SteelBay.West.Post
local remove=game.ReplicatedStorage.RemovePost
local function meter(source)
    local m=Instance.new("AudioAnalyzer",q)
    local w=Instance.new("Wire",m)
    w.SourceInstance,w.TargetInstance=source,m
    return m
end
local function run()
    assert(motor.IsReady and alarm.IsReady and impact.IsReady)
    local warning,effects,master=meter(mix.Warnings),meter(mix.Effects),meter(mix.Master)
    local starts,hits=0,0
    local a=alarm:GetPropertyChangedSignal("IsPlaying"):Connect(function()
        if alarm.IsPlaying then starts+=1 end
    end)
    local b=impact:GetPropertyChangedSignal("IsPlaying"):Connect(function()
        if impact.IsPlaying then hits+=1 end
    end)
    local quote=remove:InvokeServer("Preview",plot.Name,"f1/se")
    assert(quote.code=="QUOTED")
    local function confirm()
        return remove:InvokeServer("Confirm",plot.Name,"f1/se",quote.token).code
    end
    local t=time()
    motor.TimePosition=motor.PlaybackRegion.Min
    motor:Play()
    task.wait(.8)
    local before=effects.PeakLevel
    assert(before>0 and starts==0)
    assert(confirm()=="COMMITTED")
    local deadline=time()+1
    repeat task.wait() until alarm.IsPlaying or time()>deadline
    local start=time()-t
    local last,high,low,output=0,0,0,0
    for i=1,10 do
        assert(not q.MaterialCue:Invoke(joint,i%2==0 and "concrete" or "steel"),"crack admitted")
        assert(motor.IsPlaying and alarm.IsPlaying and alarm.TimePosition>=last,"alarm interrupted")
        last=alarm.TimePosition
        high=math.max(high,warning.PeakLevel)
        low=math.max(low,effects.PeakLevel)
        output=math.max(output,master.PeakLevel)
        task.wait(.045)
    end
    assert(confirm()=="COMMITTED")
    local caption=p.PlayerGui.ExplorationHUD.Bar.Stability.Text
    task.wait(.95)
    local after=effects.PeakLevel
    motor:Stop()
    a:Disconnect() b:Disconnect()
    warning:Destroy() effects:Destroy() master:Destroy()
    local log={starts=starts,hits=hits,start=start,last=last,before=before,warning=high,
        machinery=low,master=output,after=after,caption=caption,listener=tostring(workspace.CurrentCamera.CFrame)}
    q:SetAttribute("S08Log",game.HttpService:JSONEncode(log))
    assert(starts==1 and hits==1 and not alarm.IsPlaying and not impact.IsPlaying)
    assert(high>low and output>0 and low>0 and after>0 and mix.Machinery.Volume==1)
    assert(caption:find("Inspect") and q.MaterialCue:Invoke(joint,"concrete"))
    task.wait(.35)
    assert(starts==1 and not alarm.IsPlaying)
    return log
end
task.delay(8,function()
    local ok,result=pcall(run)
    motor:Stop()
    q:SetAttribute("S08Result",ok and "PASS" or tostring(result))
end)
return "scheduled"
