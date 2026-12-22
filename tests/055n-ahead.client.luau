-- Studio Client, fresh plot before speaking to Hank.
local p=game.Players.LocalPlayer
local id=p:GetAttribute("PlotId")
local plot=workspace.Plots[id]
local storage=game.ReplicatedStorage
local function retry(remote,key,...)
    local before=p:GetAttribute("Cash")
    local r=remote:InvokeServer(key,id,...)
    assert(r.code=="COMMITTED",r.code)
    local again=remote:InvokeServer(key,id,...)
    assert(again.balance==r.balance and p:GetAttribute("Cash")==before-r.charged)
end
retry(storage.PlaceFoundation,"ahead-base",80)
for i=1,3 do retry(storage.CommitFloor,"ahead-"..i,i,120,nil,"office") end
task.wait(.5)
assert(plot:GetAttribute("OperatingFloorCount")==3 and p:GetAttribute("Cash")==360)
assert(p.PlayerGui.FirstShift:GetAttribute("Lesson")==1)
return "Early construction $360, three operating offices"
