-- Solo Server. Keep both references in the input even after the physical post fails.
local s = game.ServerScriptService
local build, transfer = require(s.SupportGraph), require(s.LoadTransfer)
local verify, feet = require(s.VerifyLoads), require(s.FootingDemand)
local levels = {base=0, west=1, east=1}
local joints = {{kind="rigid",a="east",b="west"}}
local mass = {west={frame=6,contents=4},east={frame=6,equipment=18}}
local centers = {west=Vector2.new(.5,.25),east=Vector2.new(1.5,.625)}
local refs = {}
for x=0,2 do
    for z=0,1 do
        local id,point = x.."/"..z,Vector2.new(x,z)
        table.insert(refs,{id="foot/"..id,from="base",point=point})
        for _,bay in {"west","east"} do
            if x==1 or (x==0 and bay=="west") or (x==2 and bay=="east") then
                table.insert(refs,{id=id,from=bay,to="base",point=point})
            end
        end
    end
end
local failed = {}
local function solve(count)
    local graph=build(levels,refs,joints,failed)
    local group,base=graph.byBay.west,graph.byBay.base
    assert(group==graph.byBay.east and #group.edges==count,"expected "..count.." physical posts, got "..#group.edges)
    local result=transfer(graph,mass,centers)
    local sockets,residual=feet.resolve(base,result.loads[base])
    verify(graph,mass,centers,result,sockets,residual)
    assert(result.foundation.count==4 and math.abs(result.foundation.total-34)<.001)
    local reactions=result.loads[group].reactions
    for _,pair in {{group.edges,reactions},{base.edges,sockets}} do
        local w,x,z=0,0,0
        for _,edge in pair[1] do
            local r=pair[2][edge.id]
            assert(r>=0)
            w+=r
            x+=r*edge.point.X
            z+=r*edge.point.Y
        end
        assert(math.abs(w-34)<.001 and math.abs(x-41)<.001 and math.abs(z-17.5)<.001)
    end
    return reactions
end
local before=solve(6)
assert(before["1/0"]>0)
failed["1/0"]=true
local after=solve(5)
assert(not after["1/0"] and #refs==14)
local gain=0
for id,value in after do gain+=value-before[id] end
assert(math.abs(gain-before["1/0"])<.001)
assert(not solve(5)["1/0"])
failed["1/0"]=nil
assert(math.abs(solve(6)["1/0"]-before["1/0"])<.001)
return {removed=before["1/0"],redistributed=gain,total=34,samples=4}
