# 055l · Foreman Hank and the first shift

**Design approved.** The owner approved the character sheet and interaction flow after seeing the sheet, desktop and mobile studies and links to the eight scripts and prototype. G4 remains deferred by owner direction until more systems are playable. This is a browser design study. It contains no Roblox model, running tutorial, live payment or camera control.

Open [index.html](index.html) locally. [Dialogue source](lessons.js) has 25 action beats across eight lessons. Continue reveals a simulated action, which stands in for the corresponding gameplay event. Replay restarts the lesson. Complete the final beat to review graduation and full replay. The background and type come from [Rivet R1](../055b/README.md). The standing tower is a scale reference throughout the study.

## Character sheet

![Hank turn and expression studies](Hank.png)

Stage Hank at the construction office, on the plot-facing side of the entrance, clear of the door swing, player approach, crane and evacuation route. Target one standard avatar in height plus the helmet. At street distance preserve the broad yellow brim, the negative space between waving hand and helmet, orange shoulders against navy and the boot stance. Face the approaching player without turning the pointing arm through the torso. Use the avatar rig's hand shape throughout. Keep the pencil on Hank's left and the wrench on his left hip even where the concept angle hides them.

| Portrait | Staging | Readability check for later modeling |
| --- | --- | --- |
| Wave | Open smile, raised hand outside the head contour | Separate palm and brim, hold eye contact |
| Point | One brow up, gaze follows the target | Point into open space, keep the face clear |
| Plan | Eyes down, blue roll opens at chest height | Keep the moustache visible and both hands on the paper |
| Concern | Brows tilt inward, palm raised | Stop gesture reads without red or sound |

The prototype samples the four busts from the original sheet. Frame helmet to chest at 122 px desktop and 68 px portrait. The front and rear studies agree on the high visibility vest, double silver stripes and belt. Bolts, seams and pencil are secondary at street distance. Avatar joins, silhouette in motion and clipping need a rigged Studio check in 055m.

## Dialogue and actions

[Desktop greeting](Welcome.jpg) · [Phone practice](Mobile.jpg) · [Landscape evacuation](Safety.jpg)

- Start at Hank. Keep the current goal in the upper right and the red evacuation control live at upper left. Default focus is Continue. With slow or fast text, the first activation reveals the full line. The next releases the player to act. Default to instant text. Text and hints are available without leaving the lesson.
- In game, collapse the panel while the player acts. Keep one matching highlight on the named control or world object. Use an outline, verb and location together. The prototype's gold simulation button and diagram backdrop are review aids only. Never let a dialogue click satisfy a gameplay condition.
- Back reviews a line without reverting a transaction. Close and Skip retain the last confirmed checkpoint. Talk to Hank resumes it. Replay reviews completed actions using read-only evidence or practice. Check already completed actions when players arrive early, return with existing floors or request help.
- A real warning always takes priority. Cancel camera hints, release focus and movement, remove pointers and practice effects, then route to live evacuation. Never wait for the player to finish reading. Resume from safety on request. On death, skip, replay or disconnect release all temporary resources. Recheck current state before resuming.
- Optional camera hints briefly frame the selected target. Manual movement cancels immediately. Reduced motion uses static outlines. Keep guidance readable when muted. Preserve normal touch movement zones during action. Map A to the focused action and B to close or return. Require visible focus and 44 px targets in the eventual game.

## Script cues and completion evidence

The [spoken lines](lessons.js) use the current starter examples. Bind prices, locations, interval, damage and forecasts to actual state. Stop on unavailable or stale data. Each time is a design budget, totaling 260 seconds before independent play.

| Lesson | Highlight and player evidence | If interrupted or already done | Seconds |
| --- | --- | --- | ---: |
| 1 Site tour | Office → outlined owned plot → accept job | Wait for ownership before showing a marker | 20 |
| 2 Foundation | Footprint → price → server placement receipt | One existing owned slab satisfies it. Cancellation keeps the preview step | 20 |
| 3 First business | Floors → Office → preview → crane → committed office → Auto | Preview spends nothing. Retry missed alignment. Never enable Auto on behalf of a player | 40 |
| 4 Rent | Payment at source → Rent → inspect matching floor, rate and interval | Use an actual rent receipt. Ignore salvage and placement bonuses | 25 |
| 5 Build higher | Offer one choice, then withdraw pointers until three floors operate | Count operating inventory. If service is lost, route to recovery | 35 |
| 6 Respect gravity | Inspect → Weakest → selected socket → trace load to base | Name the actual cause. Distinguish a missing path from finite demand. At 100% demand equals capacity | 30 |
| 7 Lasting rescue | Worn F1 SW → brace → reject wrong footing → paid repair → compare after expiry | Seed a recoverable practice post. Show countdown and remaining overload. Requote after wear. Reset only the fixture if the post breaks | 45 |
| 8 Recovery | Separate site → evacuate → first break → one salvage → restore F3 → verify F1–2 survived and F4 remains lost | Preserve survivors and the original design. Never charge for a retry or restore an unrelated floor | 45 |

For lessons 7 and 8 use separate demonstration IDs, real solver rules, isolated budgets and inventories. Show a practice label throughout. Do not route practice requests through the real property. Compare real cash, design, inventory and milestones before and after, allowing legitimate concurrent earnings. Confirm no further wear and a stable result for 20 seconds beyond brace expiry in the engineering check.

Graduation proposes a cosmetic Site graduate title separate from tower rank. Only the server can record eight distinct completions and one reward receipt. Show the live next investment via the milestone card. A replay never grants a second title. The local preview flag only illustrates this distinction. Verify runtime behavior in 055n–p and durable reload in 056.

## Verification

Run `node docs/visual-prototypes/055l/review.cjs` from the repository root with Playwright and Chrome available. The review regenerates the three stills. At 1280×720, 844×390, 390×844, 320×568 and 667×320 all 25 beats in five dialogue states fit with no tested target below 44 px or panel collision with the objective. Two complete passes reached graduation, with repeat recognition on the second. Close, return, skip, evacuation and reveal were exercised. These checks cover the design prototype only. Player timing, controller operation, avatar scale, live safety and reward integrity remain later checks.
