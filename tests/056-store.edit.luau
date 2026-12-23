-- Solo Edit only, on a disposable unpublished checkpoint. Discard after testing.
assert(game.GameId==0 and game:GetService("RunService"):IsStudio())
local svc=game.ServerScriptService
local module,assign=svc.PropertySession,svc.AssignPlots
local stub=[==[
local raw=script:GetAttribute("Fixture")
store={}
function store:UpdateAsync(key,transform)
    local value,ids=transform(raw and game.HttpService:JSONDecode(raw) or nil)
    if not value then return nil end
    assert(key=="User_"..value.owner and ids[1]==value.owner)
    raw=game.HttpService:JSONEncode(value)
    script:SetAttribute("Output",raw)
    return game.HttpService:JSONDecode(raw)
end
]==]
local hook=[==[
local checkpoint=Instance.new("BindableFunction")
checkpoint.Name="Checkpoint056"
checkpoint.OnInvoke=function(release)
    local player=game.Players:GetPlayers()[1]
    local session=assert(active[player])
    assert(not pcall(property.load,player,"competing-server"))
    save(player,release)
    while pending>0 do task.wait() end
    local raw=game.ServerScriptService.PropertySession:GetAttribute("Output")
    local record=game.HttpService:JSONDecode(raw)
    assert(record.data and (release and not record.token or not release and record.token==session.token))
    if release then assert(not pcall(property.save,player,session.token,record.data,false)) end
    return raw
end
checkpoint.Parent=game.ServerStorage
]==]
assert(not assign.Source:find("Checkpoint056"))
module.Source=module.Source:gsub("local store\n","local store\n"..stub.."\n",1)
assign.Source=assign.Source:gsub("game:BindToClose",hook.."\ngame:BindToClose",1)
return "Fixture ready"
