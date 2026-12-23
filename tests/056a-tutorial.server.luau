-- Run in the Studio server during Play. No live player or store writes.
local progress = require(game.ServerScriptService.TutorialProgress)
local http = game:GetService("HttpService")
local function roundTrip(p)
    return http:JSONDecode(http:JSONEncode(progress.capture(p)))
end

local first, live = Instance.new("Folder"), {}
progress.record(first, nil, 2)
assert(roundTrip(first).lessons == 0)
progress.record(first, nil, 1) -- Acceptance precedes a floor session.
for n = 2, 7 do progress.record(first, live, n) end
local partial = roundTrip(first)
local second, resumed = Instance.new("Folder"), {}
assert(progress.restore(second, resumed, partial))
assert(second:GetAttribute("HankLesson7") and not second:GetAttribute("HankLesson8"))
assert(not resumed.graduation and not second:GetAttribute("SiteTitle"))
progress.record(second, resumed, 8)
local saved = roundTrip(second)
assert(saved.lessons == 8 and saved.receipt and saved.receipt == resumed.graduation)

local third, returned = Instance.new("Folder"), {}
third:SetAttribute("Cash", 372)
for _, bad in {{lessons=8}, {lessons=7,receipt=saved.receipt}, {lessons=8,receipt="bad"}, {lessons=1.5}} do
    assert(not progress.restore(third, returned, bad))
    assert(not third:GetAttribute("HankLessons") and not returned.graduation)
end
assert(progress.restore(third, returned, saved))
assert(progress.restore(third, returned, saved))
assert(not progress.restore(third, returned, partial))
for i = 1, 8 do
    assert(third:GetAttribute("HankLesson"..i))
    progress.record(third, returned, i)
end
assert(returned.graduation == saved.receipt and roundTrip(third).receipt == saved.receipt)
assert(third:GetAttribute("SiteTitle") == "Site graduate" and third:GetAttribute("Cash") == 372)
return "PASS partial, graduation, replay, invalid records, stale restore, cash"
