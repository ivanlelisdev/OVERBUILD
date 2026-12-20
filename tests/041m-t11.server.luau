-- T11. Disposable, separately supported upper offices sharing a grounded lower deck.
local server = game.ServerScriptService
local build = require(server.SupportGraph)
local failure = require(server.LocalFailure)
local levels = {base=0, deck=1, west=2, east=2}
local contacts = {
    {id="foot",from="base"}, {id="lower",from="deck",to="base"},
    {id="w",from="west",to="deck"}, {id="e",from="east",to="deck"},
}
local plot = Instance.new("Folder")
local state = {plot=plot,builtFloors={}}
for i,key in {"deck","west","east"} do
    local model = Instance.new("Model")
    model.Name,model.Parent = key,plot
    local slab = Instance.new("Part")
    slab.Name,slab.Anchored,slab.Position = "Slab",true,Vector3.new(i*8,levels[key]*8,0)
    slab.Parent = model
    state.builtFloors[key] = {model=model,use=key=="deck" and "structural" or "office",openedAt=0,settled=0}
end
local function solve(failed,now,expected)
    local graph = build(levels,contacts,{},failed)
    for key,floor in state.builtFloors do
        local grounded = graph.byBay[key].grounded
        floor.model:SetAttribute("HasGroundPath",grounded)
        failure.sync(floor,grounded)
        local slab = floor.model.Slab
        local intact = key~="west" or not failed.w
        assert(grounded==intact and slab.CanCollide==intact and slab.CanQuery==intact)
        assert(slab.Transparency==(intact and 0 or 1))
    end
    assert(failure.income(state,now)==expected)
end
solve({},10,24)
solve({w=true},20,12)
solve({w=true},20,0)
solve({w=true},30,12)
solve({},40,24)
plot:Destroy()
return "T11 PASS both 24, east only 12, repeat 0, east 12, restored 24"
