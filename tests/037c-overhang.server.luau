-- T17, solo Server. Three rigid upper bays span X=0..3. The central
-- supporting bay spans X=1..2. Compare against a full-width support.
local scripts = game.ServerScriptService
local build = require(scripts.SupportGraph)
local transfer = require(scripts.LoadTransfer)
local verify = require(scripts.VerifyLoads)
local feet = require(scripts.FootingDemand)
local weights = require(scripts.FrameWeights)
local V = Vector2.new
local function near(actual,expected)
    assert(math.abs(actual-expected) < 1e-5, tostring(actual).." expected "..expected)
end
local function samples(use)
    local total, frame = weights.calculate({use=use})
    return {frame=frame, contents=total-frame}
end
local levels = {base=0, west=1, middle=1, east=1}
local centers = {west=V(.5,.5), middle=V(1.5,.5), east=V(2.5,.5)}
local joints = {{kind="rigid",a="west",b="middle"}, {kind="rigid",a="middle",b="east"}}
local function run(narrow, generator)
    local edges, mass = {}, {}
    for key in centers do mass[key] = samples(key == generator and "generator" or "office") end
    for _, x in (narrow and {1,2} or {0,1,2,3}) do
        for z=0,1 do
            local id = x.."/"..z
            local bay = x == 0 and "west" or x == 3 and "east" or "middle"
            table.insert(edges,{id=id, from=bay, to="base", point=V(x,z)})
            table.insert(edges,{id="foot/"..id, from="base", point=V(x,z)})
        end
    end
    local graph = build(levels,edges,joints)
    local result = transfer(graph,mass,centers)
    local group, base = graph.byBay.middle, graph.byBay.base
    local load = result.loads[group]
    assert(#group.bays == 3 and #group.edges == (narrow and 4 or 8))
    local sockets,residual,margin = feet.resolve(base,result.loads[base])
    verify(graph,mass,centers,result,sockets,residual)
    near(result.foundation.total,44)
    assert(result.foundation.count == 6)
    local shift = generator == "middle" and 0 or 14/44
    near(load.centroid.X, 1.5 + shift)
    near(load.margin,narrow and .5-shift or .5)
    near(margin,load.margin)
    if narrow then
        near(load.reactions["1/0"],11-shift*22)
        near(load.reactions["2/0"],11+shift*22)
    end
    return load.margin
end
near(run(true,"middle"),.5)
assert(run(true,"east") < run(false,"east"))
return "PASS T17 centered .5, offset narrow .181818 vs wide .5, 44 WU across six samples"
