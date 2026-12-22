-- Studio Client, fresh session after 022. Repeat with count=3 and Master muted.
local count=1
local p=game.Players.LocalPlayer
local id=p:GetAttribute("PlotId")
local plot=workspace.Plots[id]
local bar=p.PlayerGui.ExplorationHUD.Bar
local mix=game.SoundService.OverbuildMix
local plays=0
local cue=mix.Effects.FirstRentCue
local watch=cue:GetPropertyChangedSignal("IsPlaying"):Connect(function()
    if cue.IsPlaying then plays+=1 end
end)
local initial=720-120*count
local periods=0
local check=p:GetAttributeChangedSignal("RentReceipt"):Connect(function()
    local raw=p:GetAttribute("RentReceipt")
    if not raw then return end
    local r=game.HttpService:JSONDecode(raw)
    if r.id<=periods then return end
    assert(r.id==periods+1 and r.amount==count*12 and r.plot==id)
    assert(r.balance==initial+r.id*count*12 and p:GetAttribute("Cash")==r.balance)
    for i=1,count do assert(r.floors["f"..i].amount==12) end
    periods+=1
    bar:SetAttribute("CheckedPeriods",periods)
    if periods==1 then
        task.delay(.65,function()
            p:SetAttribute("RentReceipt",raw.." ")
        end)
    elseif periods==3 then
        task.delay(.6,function()
            bar:SetAttribute("CueStarts",plays)
            watch:Disconnect()
        end)
    end
end)
for i=1,count do
    local receipt=game.ReplicatedStorage.CommitFloor:InvokeServer("rent"..i,id,i,120,nil,"office")
    assert(receipt.code=="COMMITTED")
end
task.delay(34,function() check:Disconnect() end)
return "Watching "..count.." offices"
