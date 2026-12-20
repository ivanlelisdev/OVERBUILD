-- Server gate. Synthetic hazard inputs only. Use the same curve and geometry per pair.
local s=game.ServerScriptService
local solve,feet=require(s.PostReactions),require(s.FootingDemand)
local health,capacity=require(s.SupportHealth),require(s.Capacity)
local edges={}
for i,id in {"sw","se","nw","ne"} do
    edges[i]={id=id,point=Vector2.new((i-1)%2,math.floor((i-1)/2)),grounded=true}
end
local base={grounded=true,edges=edges}
local function peak(values)
    return math.max(values.sw,values.se,values.nw,values.ne)
end
local function sample(wind,coefficient)
    local W=40
    local high=0
    for _,amplitude in {0,.5,1,-.75,0} do
        local moment=(wind and 4*.5 or W*.05)*5*amplitude*coefficient
        local push=Vector2.new(moment,0)
        local center=Vector2.new(.5,.5)
        local loads
        if wind then
            loads=solve(edges,W,center,push)
        else
            loads=feet.resolve(base,{total=W,centroid=center+push/W})
        end
        high=math.max(high,peak(loads))
    end
    return high
end
local result={}
for _,wind in {true,false} do
    local raw,mitigated=sample(wind,1),sample(wind,.7)
    assert(math.abs(raw-15)<.001 and math.abs(mitigated-13.5)<.001)
    result[wind and "T07" or "T08"]={raw,mitigated}
end
-- Sustain the centered 25-office T02 reaction with the same fixed-step damage law.
local h=1
for step=1,100 do
    assert(health.stepLoss(62.5/80)==0 and health.stepLoss(62.5/90)==0)
    h=math.max(0,h-health.stepLoss(62.5/capacity(32,1,h,1,nil,0)))
    if h==0 then result.T02=step break end
end
assert(result.T02)
return result
