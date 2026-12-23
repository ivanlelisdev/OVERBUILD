-- After Play A, supply the private unclaimed checkpoint as the Fixture attribute.
local module=game.ServerScriptService.PropertySession
local raw=assert(module:GetAttribute("Fixture"))
local record=game.HttpService:JSONDecode(raw)
local d=record.data
record.token,record.expires=nil,nil
d.version=0
d.tutorial={lessons=8,receipt="00000000-0000-4000-8000-000000000056"}
d.floors.f1.finish="industrial"
d.floors.f1.columns.sw.condition="damaged"
d.floors.f2.columns.ne=nil
for _,column in d.floors.f2.columns do column.condition="failed" end
module:SetAttribute("Fixture",game.HttpService:JSONEncode(record))
