-- Solo Client. Invoke again after 40 seconds to read three full cycles.
local s=game.SoundService.OverbuildMix.ConstructionScore
if s:GetAttribute("Trial15") then return s:GetAttribute("Trial15") end
local tick=s:GetAttribute("Tick")
local nextBar=tick+32-tick%32
local began,notes,largest=nil,0,0
local prev=time()
local connection
connection=s:GetAttributeChangedSignal("Tick"):Connect(function()
    local now=time()
    local n=s:GetAttribute("Tick")
    assert(n==tick+1)
    tick=n
    if n==nextBar then began=now end
    if began then
        largest=math.max(largest,now-prev)
        if n==nextBar+96 then
            connection:Disconnect()
            assert(notes==45 and math.abs(now-began-28.8)<.12)
            s:SetAttribute("Trial15",string.format("PASS %d notes %.3fs max gap %.3f",notes,now-began,largest))
        end
    end
    prev=now
end)
s.Pluck:GetPropertyChangedSignal("IsPlaying"):Connect(function()
    if s.Pluck.IsPlaying and began and tick<nextBar+96 then
        notes+=1
        local hz=({293.66,440,493.88})[tick%32+1]
        if hz then assert(math.abs(s.Pluck.PlaybackSpeed*828-hz)<1) end
    end
end)
s:SetAttribute("Trial15","running")
return tick
