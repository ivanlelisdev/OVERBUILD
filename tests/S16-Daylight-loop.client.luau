-- Fresh solo Client. Run again after one natural loop. Mutes only the Music fader briefly.
local m=game.SoundService.OverbuildMix
local s=m.ConstructionScore
if s:GetAttribute("LoopCheck") then return s:GetAttribute("LoopCheck") end
local a=Instance.new("AudioAnalyzer",s)
local w=Instance.new("Wire",a)
w.SourceInstance,w.TargetInstance=m.Music,a
local original=m.Music.Volume
assert(original>0)
local function peak()
    local p=0
    for _=1,18 do task.wait(.04) p=math.max(p,a.PeakLevel) end
    return p
end
local before=peak()
m.Music.Volume=0
task.wait(.4)
local silent=peak()
m.Music.Volume=original
local after=peak()
a:Destroy()
assert(before>0 and silent==0 and after>0)
local last=s.Normal.TimePosition
local message=string.format("Music %.4f / %.4f / %.4f",before,silent,after)
s:SetAttribute("LoopCheck",message)
task.spawn(function()
    local high=0
    local deadline=time()+120
    repeat
        task.wait(.1)
        local pos=s.Normal.TimePosition
        for _,name in {"Normal","Concern","Confirmed","Critical"} do
            local v=s[name]
            assert(v.IsPlaying and v.Looping and math.abs(v.TimeLength-115.2)<.01)
            local gap=math.abs(v.TimePosition-pos)
            high=math.max(high,math.min(gap,115.2-gap))
        end
        if last>114 and pos<1 then
            assert(high<.05)
            s:SetAttribute("LoopCheck",message..string.format(" PASS %.3f to %.3f, max drift %.4f",last,pos,high))
            return
        end
        last=pos
    until time()>deadline
    error("loop timed out")
end)
return message
