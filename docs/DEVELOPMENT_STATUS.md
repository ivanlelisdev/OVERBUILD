# OVERBUILD development status

Use [Development Bible V3](references/development-bible-v3.md) for sequencing and the [Structural Engineering and Destruction Bible](references/structural-engineering-and-destruction-bible.md) for simulation. Earlier development bibles are historical.

**055 | First-session overhaul | Active · Owner validation failed**

Foundation placement worked. The owner built an office but found the interface and purchase path unclear, noticed rent only through cash and could not interpret structural risk. Bracing felt temporary, footing upgrades appeared ineffective and overload felt terminal. The next goal was unclear. [All eight findings and retest criteria](references/055-overhaul.md). The unfamiliar-player check remains outstanding. Prior walkthroughs establish behavior only.

**055a | Gameplay, progression and recovery audit | Passed**

One worker, zero subagents from ac43dae. Used verification-before-completion, UI/UX Pro Max, rbx-docs-search, rbx-unit-test and computer-use. [Audit and seven captures](visual-prototypes/055a/README.md) trace three solo Studio sessions on the unchanged [055 checkpoint](../studio/055-guidance.rbxlx). Mapped eight owner findings to severity, corrective rows and retests. A stable brace completed onboarding. Footing improvement left F1 at 122.28%. Bracing reduced it to 94.06% until expiry. F2 recovery cost 90 net and preserved F1, but obsolete repair advice remained.

**055b | Visual identity | Passed · G1 passed**

One worker, zero subagents from c2df4ff. Used UI/UX Pro Max, frontend-design, verification-before-completion, rbx-docs-search and computer-use. [Rivet R1 review and comparisons](visual-prototypes/055b/README.md) include an offline HTML study and 15 exports over a Studio capture. Five states passed layout checks at four browser sizes. These mockups do not establish Roblox input, accessibility or gameplay acceptance. No changes to the playable baseline.

**055c | Reusable UI components | Passed**

Owner rejected the initial Studio implementation against the approved R1 direction. The earlier 055c and 055d1 results below establish functional behavior only. G1 art direction stands. [Studio visual acceptance](references/055-overhaul.md#studio-visual-acceptance) now requires matched evidence and explicit owner decisions at 055c2, 055d1 and 055d2.

**055c1 | Component reconstruction | Passed** · **055c2 | Studio fidelity review | Passed**

One worker, zero subagents. Owner approved f1ed3ae for the component kit only after [seven Studio comparisons](visual-prototypes/055c2/README.md). Accepted differences include phone spacing, type scale, close glyphs, illustration proportions, simpler rent and emergency panels, triangle marker, missing perimeter and hazard trim, and catalogue backdrop omissions. [Review fixture](../tests/055c2-review.client.luau) passed seven text and target checks. Focus, press, live spawn and foundation retry verified. Used UI/UX Pro Max, frontend-design, verification-before-completion, Roblox docs, device simulator, unit testing and computer use. No production edits. Small mobile details and actual emergency access require separate HUD and navigation reviews.

One worker, zero subagents from 12d4d2b. Used UI/UX Pro Max, frontend-design, verification-before-completion, Roblox docs, device simulator, unit testing and computer use. [Studio captures, source, checkpoint and checks](visual-prototypes/055c1/README.md). Rebuilt shared panels, headers, catalogue cards, icons, type, meters and button states using R1 art. Compact gallery passed four sizes and live spawn passed. Simplified fallback art and published image availability remain risks. 055c1 alone did not approve the kit or HUD.

Documentation correction from 12d4d2b, one worker, zero subagents. Updated V3, the overhaul contract and this status. Checked all seven owner images against the tracked exports by decoded pixel comparison. No gameplay changes or new Studio approval. Existing evidence follows.

**055c historical functional checks**

One worker, zero subagents from 3b89bba. Used UI/UX Pro Max, verification-before-completion, rbx-docs-search, rbx-device-simulator-lua, rbx-unit-test and computer-use. [Studio evidence](visual-prototypes/055c/README.md) links the 055c checkpoint, Rivet module, gallery, checks and updated 006 tokens. Desktop, both phone orientations and Xbox fit passed. Mouse, simulated touch and Generic Gamepad confirmed activation. Legacy start passed. The isolated kit leaves gameplay intact. The test sheet overlaps legacy phone UI and pending selection can move to legacy controls. Verify focus return and evacuation in the HUD phase.

**055d | HUD and navigation | Passed**

**055d1 | Live Rivet HUD | Passed · Owner approved revision 2f23d18**

One worker, zero subagents from c01b96f using the same skills listed below. [Revision 2f23d18](../studio/055d1-settings.rbxlx) changes AudioMix only. The [HUD](visual-prototypes/055d1-live/SettingsHUD.jpg) now opens [Settings](visual-prototypes/055d1-live/Settings.jpg) with five audio controls and Reduce Motion. Preferences last one session. [Studio check](../tests/055d1-settings.client.luau) passed after lowering Music, muting, restoring, enabling reduced motion and reopening. Expected and observed 90% music, motion reduction on, visible Evacuate, fitting text and 44 px minimum controls at 1279 × 662, 374 × 608 and 666 × 316. Foundation retry charged once. Three offices showed +$36 / 10s and 23.4% after closing.

One worker, zero subagents from 40dc74f. Used UI/UX Pro Max, frontend-design, verification-before-completion, Roblox docs, device simulator, unit testing and computer use. [Checkpoint, live observer, matched views and limitations](visual-prototypes/055d1-live/README.md). Rebuilt the HUD around the edges in ExplorationHUD, FoundationPrompt and AudioMix. Verified spawn, 022, three-office cash and rent, 038a overload, five safe rectangles and preview entry. Owner requested changes before approval of blob 61a61ff. The owner subsequently approved the revised HUD above.

**Historical readout evidence**

One worker, zero subagents from 916a7a6. V3 split the readout and menu integration before implementation. Used UI/UX Pro Max, frontend-design, verification-before-completion, Roblox docs, device simulator, configs, unit testing and computer use. [Checkpoint, observer and Studio evidence](visual-prototypes/055d1/README.md). Published recurring rent and foundation price. Displayed balance, rent, five-floor progress, objective and peak load. Verified first rent, 122.3% overload and disconnected state. Fixed phone overlap. Four Studio sizes passed warning fit. Menu focus and evacuation while panels are open remain unresolved.

**055d2 | Navigation and evacuation | Passed · Owner approved ade9958**

One worker, zero subagents from 52a21bd. Used UI/UX Pro Max, frontend-design, verification-before-completion, computer-use, rbx-docs-search, rbx-device-simulator-lua and rbx-unit-test. [Checkpoint](../studio/055d2-navigation.rbxlx), [observer](../tests/055d2-navigation.client.luau), [Studio checks](visual-prototypes/055d2/README.md) and [matched review](visual-prototypes/055d2/review.html). Integrated catalogue, rent, menu focus and emergency access. Owner approved revision ade9958 including the utility row, compact rent rows with repeated office art, smaller icons, lighter shadows and retained navy inspection panel with flat controls. Studio verified controller return, movement, evacuation, live rent, overload and brace rebound. Physical hardware remains untested.

**055d3 | Ad hoc Rivet UI pass | Passed · Owner approved 23562d6**

One worker, zero subagents from 12a7c31. Used UI/UX Pro Max, frontend-design, verification-before-completion, Roblox docs, device simulator, unit testing and computer-use. [Checkpoint](../studio/055d3-rivet.rbxlx), [client audit](../tests/055d3-rivet.client.luau) and [Studio comparisons](visual-prototypes/055d3/README.md). Rivet, FoundationPrompt, ExplorationHUD and LiftControls now share styling across construction, engineering, recovery and lift controls. All 72 instantiated actions passed the Studio audit. Lift and recovery used display fixtures. Native prompts remain unchanged. Development Bible V3 unchanged.

**055e | Placement and construction flow | Passed**

One worker, zero subagents from 9006c42. Used UI/UX Pro Max, frontend-design, verification-before-completion, rbx-docs-search, rbx-device-simulator-lua, rbx-unit-test and computer-use. [Checkpoint](../studio/055e-placement.rbxlx), [client observer](../tests/055e-placement.client.luau) and [matched views and replay](visual-prototypes/055e/README.md). PlaceFoundation, CommitFloor and LocalFailure publish existing terms. FoundationPrompt and ExplorationHUD show the footprint, price review, delivery, projected load and office operating state. Cancelling left $800 before foundation and $720 before office purchase. Retrying produced one office, $600, 7.8% load and $612 after first rent. Studio phone and controller layout checks only. Physical devices and G2 remain outstanding.

**055f | Income and financial detail | Passed by owner sequencing exception · G2 deferred**

One worker, zero subagents from e843de9. Used UI/UX Pro Max, frontend-design, verification-before-completion, rbx-docs-search, rbx-device-simulator-lua, rbx-unit-test and computer-use. [Checkpoint ac12ca3](../studio/055f-income.rbxlx), [income observer](../tests/055f-income.client.luau), [payment cue](pre-production/S02-audio-asset-register.md) and [Studio evidence](visual-prototypes/055f/README.md). LocalFailure and CommitFloor group actual payments without delaying credit. ExplorationHUD and FoundationPrompt show floating earnings, floor contributions and operating conditions. Three periods reconciled at $12 for one office and $36 for three. Muting, replay, preview and disconnection checks passed. Published audio and physical devices remain unverified.

The owner built a tower, identified the F2 office payment and flagged diagonal floor tools and a button-like receipt. The owner approved the aligned tools and floating text, then authorized continuing to 055g while deferring the income explanation. G2 remains open. At a later playtest record the owner's explanation of the amount and interval before closing G2.

**055g | Engineering and timing diagnosis | Passed**

One worker, zero subagents from 0427779. Used verification-before-completion, rbx-docs-search, rbx-unit-test and computer-use. [Diagnosis, five Studio scripts and replay](visual-prototypes/055g/README.md) and [seven traces](visual-prototypes/055g/traces.txt) on unchanged 055f. Matched joint rework and footing upgrade each held for 20 s beyond brace expiry. A damaged post broke 5.217 s after expiry and severe damage broke through the brace at 2.215 s. Static footing overload flagged damage without observed wear. A sixth generator left zero cash and rent with an unaffordable footing upgrade. Scripted times exclude player choice. G2 remains deferred. T19–T20 remain open.

**055h | Lasting interventions | Passed**

One worker, zero subagents from c87dc5b. Used test-driven-development, verification-before-completion, rbx-docs-search, rbx-unit-test and computer-use. [055h place](../studio/055h-interventions.rbxlx), [T19–T20 evidence and seven tests/055h scripts](visual-prototypes/055h/README.md). Server quotes, cancellation and one-charge commits. Matched rescues held below capacity for 20 s after expiry. Owner-approved $30 connected repair, $80 footing and free no-refund top generator removal tested. Severe wear rejected stale repair. Late loss preserved two operations, salvage and selective rebuild. Solo scripted timing only. Player controls and selection time remain unverified. G2 deferred.

**055i | Inspection and repair controls | Passed**

One worker, zero subagents from 2e9955b. Used frontend-design, ui-ux-pro-max, test-driven-development, verification-before-completion, rbx-docs-search, rbx-device-simulator-lua, rbx-unit-test and computer-use. [055i place](../studio/055i-inspection.rbxlx), [client check](../tests/055i-inspect.client.luau) and [Studio evidence](visual-prototypes/055i/README.md). Inspect → Repairs selects the limiting socket and compares instant cost, current load and brace expiry. F1 SW rejected ineffective footing work at 128.2% after expiry. Repair, base upgrade and zero-cash F6 removal each reached 93.75%. Solo desktop and phone simulator checks passed. Physical gamepad, device and player timing remain unverified. G2 deferred and G3 open.

**055j | Visible construction, reinforcement and repair | Passed · T21 and G3 passed**

One worker, zero subagents from 3e6e375. Used test-driven-development, verification-before-completion, rbx-docs-search, rbx-unit-test and computer-use. [055j place](../studio/055j-steel.rbxlx) and [Studio views, replay and five tests/055j scripts](visual-prototypes/055j/README.md). Server installation and work stamps drive local clamps, shores, damage bands, joint plates, repair sleeves and footing geometry. F1 SW held 93.75% for 20.18 s after brace expiry. Finish preserved solver readings, removal cleared the jacket, wrong-target purchase stayed disabled at 125% forecast and a separate partial loss retained two operating floors through salvage. Solo desktop only. Multiplayer cost and durable reload unverified. G2 remains deferred.

**055k | Milestone purpose | Blocked · G4 open**

One worker, zero subagents from fbb7b9c. Used frontend-design, ui-ux-pro-max, test-driven-development, verification-before-completion, rbx-docs-search, rbx-unit-test, rbx-device-simulator-lua and computer-use. [055k checkpoint](../studio/055k-milestones.rbxlx) and [Studio views, nine tests/055k scripts and replay](visual-prototypes/055k/README.md). Operating goals show benefits, competing investments and a session title. F3 replay retained one Builder award. F5 loss and restoration kept Site Lead. Standard office F13 warned at 101.5625%. A labeled disposable capacity fixture demonstrated the upper goals through Landmark at 25 and rejection of 26. Standard capacity retained in the checkpoint. No stable 25-floor path verified. No unprompted tester explanation for G4. G2 deferred.

**055l | Foreman and lesson interface design | Passed · Owner approved**

One worker, zero subagents from eb87089. Owner deferred G4 until more systems are playable and approved the [Hank character sheet](visual-prototypes/055l/Hank.png) and [interaction flow](visual-prototypes/055l/README.md) for design only. G4 remains open, 055k has no tester pass and 055 remains active. Used imagegen, frontend-design, ui-ux-pro-max, e2e-testing and verification-before-completion. [Clickable prototype](visual-prototypes/055l/index.html), eight lesson scripts, three review views and review.cjs under docs/visual-prototypes/055l. Chrome passed 25 beats across five states and five viewport sizes, two walkthroughs, replay and interruption checks. The 260-second budget is unmeasured. No model, live tutorial, Studio validation or reward grant in this phase.

**055m | Blender FBX foreman | Passed · Owner approved**

The owner rejected the primitive likeness in a47f8d1 and approved the imported Hank in 37490fd. One worker, zero subagents. [Blender source, FBX, comparison, Studio evidence and skills](visual-prototypes/055m/README.md) · [055m checkpoint](../studio/055m-foreman.rbxlx) · [test](../tests/055m-rig.client.luau). Imported 12 owner-authorized mesh assets through Studio and rigged six joints. All 12 MeshPart instances loaded after reopening. Passed 60 samples, directional pointing, interruption, departure, repeat greeting and single $80 debit. Personal assets need access checks before group deployment. Office absent, so Hank stands beside the plot entrance. Only Wave triggers automatically. G2 and G4 remain open.

**055n | Construction and earnings lessons 1–5 | Passed**

One worker, zero subagents from db68628. [Checkpoint](../studio/055n-first-shift.rbxlx) · [Studio evidence, tests and skills](visual-prototypes/055n/README.md). FirstShift uses Hank’s existing Blender rig and the ExplorationHUD goal. Blank plot passed through cancel, crane preview, purchase, real $12 F1 receipt, Rent and three operating offices. Early work with retried requests left $360 before rent and $432 after two $36 receipts. One Builder award and normal progression restored. Desktop solo only. No player comprehension claim. G2 and G4 remain open.

**055o | Engineering and recovery lessons 6–8 | Passed**

One worker, zero subagents from cb0e37f. [Checkpoint](../studio/055o-engineering.rbxlx) · [Studio evidence, tests and skills](visual-prototypes/055o/README.md). FirstShift traces the live load path. CommitFloor runs two isolated drills. Full health held at 93.75% Caution for 20 seconds beyond expiry. Simulated evacuation preceded F3 SW failure, one $60 salvage and F3-only restoration. Live three-office plot and milestones held with +$144 rent. Desktop solo only. G2 and G4 remain open.

**055p | Advice, replay and graduation | Passed · G5 passed**

One worker, zero subagents from 4728d9e. [Checkpoint](../studio/055p-graduation.rbxlx) · [Studio evidence, tests and skills](visual-prototypes/055p/README.md). FirstShift offers live advice, resume and eight read-only recap pages. CommitFloor records eight lesson flags and one session-only Site graduate receipt. All eight exits exercised. Replay, retries and respawn kept the receipt, Builder rank and three offices. Desktop solo only. G2 and G4 remain open.

**055q | Integrated verification | Passed after correction**

One worker, zero subagents from 592fba0. [Original findings](visual-prototypes/055q/README.md) · [checkpoint](../studio/055q-integrated.rbxlx) · [retest, skills and captures](visual-prototypes/055q/retest/README.md) · [clearance test](../tests/055q-clear.client.luau). FirstShift keeps both actions accessible on seven tested layouts. ExplorationHUD confirms stable recovery and retains failure history. Skipped, guided and returning routes passed in solo Studio. One grant, six operating offices, $372 reconciled. Physical device and Player budgets pending. G2 and G4 remain open.

**055r | Blocked · G6 deferred by owner**

The owner deferred actual player testing until all planned game systems are in place. Hold both the eight-item owner review and the separate unfamiliar-player session until then. No human playtest, sign-off or independent performance evidence was collected. G2, G4 and G6 remain open. Phase 055 has no parent acceptance.

One worker, zero subagents from e4a38ef. Only this status file changed. Used verification-before-completion, rbx-docs-search, rbx-unit-test and computer-use. A solo Studio setup check on [055q](../studio/055q-integrated.rbxlx) confirmed the expected fresh plot, zero floors and $800. Removed temporary observation code and closed Studio without saving. Retain the [acceptance protocol](references/055-overhaul.md) for the eventual test.

**056 | Passed · Owner exception for 056 only**

The owner authorized 056 ahead of 055 acceptance. G2, G4 and G6 remain open. This does not release 057. Split the work into 056a tutorial progress and reward receipts, 056b property and ledger reconstruction, and 056c durable storage and rejoin verification including T12.

The owner approved Rivet R1 as presented in f75a156. G1 covers visual direction only.

**056a | Tutorial progress and graduation receipt | Passed**

One worker, zero subagents from 000c22e. Used verification-before-completion, rbx-docs-search and rbx-unit-test. [Checkpoint](../studio/056a-property.rbxlx) moves CommitFloor lesson recording into the server TutorialProgress module. [Studio server test](../tests/056a-tutorial.server.luau) serialized lesson seven through JSON into a fresh fixture, graduated once and restored into another fixture twice. As expected, replay retained the same receipt, title, eight flags and $372. Invalid and stale records were rejected. In solo Play, plot-1 started owned with $800 and zero lessons. Two Accept calls advanced exactly one lesson.

Only the tutorial record round trip passed. Capture and restore still need property lifecycle wiring. No durable grant, live DataStore or cross-session rejoin was verified.

**056b | Property reconstruction and ledger | Passed**

**056c | Durable storage and rejoin | Passed**

One worker, zero subagents from 4ecf873. The owner authorized 056b then 056c in one run. Used verification-before-completion, rbx-docs-search, rbx-unit-test and rbx-permissions. [Checkpoint](../studio/056-property.rbxlx) shares foundation and floor assembly between purchases and loads. CommitFloor reconstructs installed components separately from design, then solves once. PropertySession and AssignPlots use owner keys, session leases, 60-second autosaves and departure and shutdown saves. Unpublished Studio runs remain session-only.

[Procedure, test files and results](../tests/056-property.md). Solo Studio passed 022, 038a and 056a. Fresh Play restored the claimed two-generator loss at 510 with zero due. T12 returned EMPTY, charged 120 once and rejected the duplicate at 390. The JSON store fixture reproduced this through the join path and rejected competing access and stale writes. The unclaimed control paid 30 once. Graduation, missing supports, legacy health, mixed occupancy, disabled generation, upgraded footing and finishes survived the fixture checks.

One worker, zero subagents from 8c5df74. Updated this file and [the published Studio evidence](../tests/056-property.md#published-studio-results). Used computer-use, verification-before-completion, rbx-docs-search, rbx-permissions and rbx-unit-test. Four solo sessions on OVERBUILD - Private Testing v3 verified real PropertyStudio_v1 autosave, shutdown and rejoin. T12 restored 510 after salvage and 390 after one rebuild. The same graduate receipt and all eight lessons returned with three floors and 306 cash. Production storage and abrupt server loss were outside this test. Phase 055 remains unpassed and 057 stays blocked.

**Next action** Resolve the 055 gate or obtain a sequencing decision before starting 057.

### Historical 055 evidence before owner validation

One worker, zero subagents from d749c5b. Used verification-before-completion, UI/UX Pro Max, rbx-docs-search, rbx-device-simulator-lua and computer-use. [Playable checkpoint](../studio/055-guidance.rbxlx) adds a foundation button and staged objectives through rent, inspection and temporary bracing. [Client observer](../tests/055-guide.client.luau) and [Studio evidence](visual-prototypes/055/README.md) verified a 12-cash payment, risk display and confirmed brace. Simulated phone overload fell from 122.3% to 94.1% and returned after expiry. No uncoached player, physical-device or multiplayer result yet.

**055 playtest | Blocked** One worker, zero subagents at aea957a. Used verification-before-completion. The owner confirmed no first-time player was available. The place and client observer match the pushed checkpoint. No Studio session ran and no new acceptance evidence was collected. Only this status file changed. The [uncoached protocol](visual-prototypes/055/README.md#acceptance-still-open) remains open.

**054 | Eco-modern facade | Passed in solo Studio**

One worker, zero subagents from 10dfebd. Used verification-before-completion, rbx-docs-search and computer-use. [Playable baseline](../studio/054-eco.rbxlx) adds the three finish choices to Inspect and a decorative street terrace. [Test](../tests/054-terraces.client.luau) and [Studio views and results](visual-prototypes/054/README.md) verified six transitions, ten-stud terrace spacing, stable load and office rent. Collapse motion, multiplayer, physical devices and persistence remain unverified.

**053b | Production footprint integration | Passed in solo Studio**

**053b.2 and 053b.3 | Passed sequentially** One worker, zero subagents under the approved exception. Skills used were verification-before-completion, computer-use and rbx-docs-search. [Playable baseline](../studio/053b-wide.rbxlx) and [matched views, tests and risks](visual-prototypes/053b/README.md).

053b.2 integrated a 34.8 square frame, 37.4 foundation, unchanged ten-stud pitch, both finishes, wider payload, relocated access and spawn. Tests 053b2-delivery and 053b2-wide passed alongside facade, crane and lift checks. 053b.3 verified 32-stud spacing with 053b3-contacts and 053b3-balance. Physical support loss, neighbor isolation, salvage and partial recovery passed. Multiplayer, physical devices and persistence remain unverified.

**053b.1 | Crane clearance | Passed in solo Studio**

One worker, zero subagents. Skills used were verification-before-completion, computer-use and rbx-docs-search. [Playable checkpoint](../studio/053b1-crane.rbxlx), [clearance test](../tests/053b1-crane.client.luau) and [child plan and Studio evidence](visual-prototypes/053b1/README.md). Moved the mast seven studs west. The projected foundation clears by 0.8 studs. Existing delivery and cancellation passed. This earlier checkpoint used the 17.4 frame.

**053a | Starter footprint study | Passed in solo Studio**

One worker, zero subagents. Used verification-before-completion and computer-use. [Generator](../tests/053a-scale.py), [study place](../studio/053a-scale.rbxlx) and [matched views, playtest and risks](visual-prototypes/053a/README.md). Compared 17.4, 34.8 and 43.5 stud frames at unchanged story height. Recommend 34.8 for review. Both wider options conflict with the crane pad. Spawn landed on the mannequin before walking clear. No production or simulation changes.

**053 | Industrial facade | Passed in solo Studio**

One worker, zero subagents from 71b927b. Used verification-before-completion, rbx-docs-search and computer-use. [Studio baseline](../studio/053-industrial.rbxlx) adds an owner-only finish switch in Inspect. [053 test](../tests/053-facade.client.luau) and [matched views and regression](visual-prototypes/053/README.md) verified 10 WU and 12 cash per office payment through both swaps. The two-generator regression retained 12 WU southwest. Multiplayer, physical devices and persistence remain unverified.

**054 | Planned** Eco-modern facade, pending authorization.

**S17 | Settle | Passed in solo Studio**

One worker, zero subagents from f05f24f. Used music-production, verification-before-completion, computer-use, rbx-unit-test and rbx-server-authority. [Studio baseline](../studio/S17-settle.rbxlx) and [render, test and event log](../audio/Daylight/S17.md). Updated Daylight engine, installer, checksums and audio register. Collapse stayed unrewarded. Paid salvage played once, retry stayed silent and bracing still restored Normal. Published audio, multiplayer and interruption during playback remain unverified.

**S18 and S19 | Blocked** until the Phase 059 four-player acceptance gate passes.

**S15–S16 · Daylight v2 · Passed in solo Studio**

One worker, zero subagents from 111b1cf. Used music-production, verification-before-completion, rbx-unit-test and rbx-server-authority. [Daylight](../studio/S16-Daylight.rbxlx) is the new Studio baseline. [Installation, source, tests and measured results](../audio/Daylight/README.md) · [Audio register](pre-production/S02-audio-asset-register.md).

Four approved 115.2 s mixes matched a clean render after decoding. Natural loop drift peaked at 22 ms and mute measured zero. Verified Normal, Concern, Confirmed and Critical on live solver states. Bracing restored Normal without seeking. Local Studio files only. Published audio, multiplayer, respawn and device budgets remain unverified.

### S14–S16 · Original Studio checkpoints

Solo from 052 at 5c355c0, one worker and zero subagents. Sequential exception authorized. Used test-driven-development, verification-before-completion, computer-use, rbx-server-authority, rbx-unit-test and rbx-docs-search. [Studio listening log and fixtures](visual-prototypes/S16/README.md) · [Asset register](pre-production/S02-audio-asset-register.md).

[S14](../studio/S14-lift.rbxlx) tracks lift speed and scores verified stops. One latch and one bell played on arrival, neither on evacuation. [S15](../studio/S15-theme.rbxlx) adds Rivet Line. Three continuous cycles produced 45 melody notes in 28.800 s. [S16](../studio/S16-emergency.rbxlx) thins the theme under verified danger. A brace reduced utilization from 122.3% to 94.1% and the lead returned without restarting. Final solo mix passed lift and loop regressions. Published access, multiplayer audio and aggregate budgets remain unverified. Phase 053 remains blocked by S17.

### 051 · Passed · 052 · Passed · 053 · Blocked

Started after 050a at 8fdfdc0. One worker, zero subagents. Sequential exception authorized. Used test-driven-development, verification-before-completion, rbx-server-authority, rbx-unit-test, rbx-docs-search and computer-use. [Fixtures, Studio evidence and limitations](visual-prototypes/052/README.md).

[051 construction lift](../studio/051-lift.rbxlx) adds TowerLift and LiftControls. Solo riders exited on F2 or returned unanchored to spawn on evacuation and destination loss. [052 passenger elevator](../studio/052-passenger.rbxlx) adds floor selection, shared boarding and immediate evacuation release in AssignPlots. Two Studio clients reached F2 of three together twice. Solo touch selection and the construction regression passed. The rigs transfer riders through sealed glazing at stops. Walk-through doors, 25-floor travel and physical-device input remain unverified.

Per user confirmation, defer the industrial façade until the required S14–S17 sequence passes. No 053 changes made.

### 050a · Passed · T12 session fixture

Solo from S13 at bffa181, one worker and zero subagents. Used test-driven-development, verification-before-completion, rbx-unit-test, rbx-server-authority and computer-use. [Studio procedure and results](../tests/050a-T12.md) · [Disposable adapter](../tests/050a-session.edit.luau) · [Retry test](../tests/050a-retry.client.luau). S13 remains the playable place.

Fresh solo Play reloaded the claimed checkpoint with 510 cash and zero due. Retry returned EMPTY. One 120 rebuild restored both generators and 48 WU. The duplicate returned STALE at 390 cash. An unclaimed control paid 30 once. The four-floor 050 regression passed. This fixed session fixture uses JSON between Play runs. Repeat T12 with real persistence at 056–059.

### S13 · Passed

Solo from 050 at 1f372aa, one worker and zero subagents. Used rbx-server-authority, rbx-unit-test, test-driven-development, verification-before-completion and computer-use. [S13 place](../studio/S13-recovery.rbxlx) adds owner-only recovery receipts in CommitFloor and sequence filtering in ExplorationHUD. [Listening fixture and event log](visual-prototypes/S13/README.md) · [Audio register](pre-production/S02-audio-asset-register.md).

Solo Studio playback confirmed one bright click for +30 and one low impact for a 120 rebuild. Retries and replayed receipts added no starts. Cash moved from 480 to 390. Muted Effects passed 048 and 050. Lighting XML matches 050. Published audio permissions, multiplayer and reload remain unverified.

**047 · Passed · 047a · Passed · 048 · Passed · 049 · Passed · 050 · Passed**

Started from 046a at 37655a9. One worker, zero subagents, sequential exception authorized. Skills used were test-driven-development, verification-before-completion, rbx-server-authority and rbx-unit-test. [Combined recovery place](../studio/050-recovery.rbxlx) updates CommitFloor, ExplorationHUD and AssignPlots.

- 047 and 047a. Fresh solo Studio 022 and 042d-build followed by [pre-break check](../tests/047a-design.server.luau). Server ReadBlueprint returned independent grid, support and use records before zeroing floor 3 posts. Floors 3 and 4 stayed in the design while only floors 1 and 2 operated. Expected and observed 34 WU transferred, zero residents and one power.
- 048. [Salvage test](../tests/048-salvage.client.luau) rejected a supplied amount and paid 60 once for two losses. Retry paid zero. Provisional rate is 25% of net paid floor price rounded down.
- 049 and 050. [Report and restore test](../tests/050-section.client.luau) matched the first server failure ID and replacement advice. Quoting intact floor 2 and unsupported floor 4 failed. Stale and duplicate restores failed. Paying the quoted 120 for floor 3 returned four residents and three operating levels with four models and unchanged floor 2 identity. Repeating the floor 3 loss earned only 30. [Before rebuilding](visual-prototypes/050/cut.jpg) · [After rebuilding](visual-prototypes/050/rebuilt.jpg) · [Gameplay](visual-prototypes/050/restored.jpg).

Recovery is session-only and bottom-up, one disconnected bay per purchase. The server retains the hidden bay and replaces its columns. Tests used direct remotes and a forced post cut. Physical button input, narrow screens, multiplayer, rebuilding over a failed foundation and persistent reload remain unverified. Studio migrated lighting in memory only.

### 046 · Passed · 046a · Passed

Solo from S12 d52c1f3, one worker and zero subagents. Sequential exception authorized. Used test-driven-development, verification-before-completion, rbx-unit-test and rbx-server-authority.

[046](../studio/046-emergency.rbxlx) adds a persistent forecast and evacuation button with server-assigned landing and velocity reset. Solo Studio 022, 038a-safe and 045-build then [client check](../tests/046-escape.client.luau) armed asynchronously before quake 4501. The first synchronous observer timed out waiting for the server command. Replay after resetting SE health saw QUAKE at health 1, rejected foreign arguments and immediate retry, and landed 2.50 studs from ScaleSpawn. Separate 045-quake matched 34.8 WU and 0.992908 health. [Idle](visual-prototypes/046/before.jpg) · [Warning](visual-prototypes/046/warning.jpg) · [Gameplay](visual-prototypes/046/gameplay.jpg). Tested remote directly from spawn vicinity. Button activation, seated evacuation (rejected), multiplayer and other screen sizes remain unchecked. Studio migrated lighting in memory only.

[046a](../studio/046a-protection.rbxlx) adds server-only RunScheduledGust and RunScheduledQuake. After 022 and 038a-safe the [server trial](../tests/046a-protection.server.luau) rejected both before CompleteOnboarding and accepted quake after it. Fresh protected 038a-risk rejected unquoted and stale requests and confirmed 18 WU with one debit on retry. Protection defaults on each session. No automatic scheduler or onboarding caller yet. Existing RunGust and RunQuake bypass protection for manual server trials only.

### S12 · Passed

Solo, one worker and zero subagents from 045 at 0d7ceb8. Used test-driven-development, verification-before-completion, rbx-unit-test, rbx-server-authority and computer-use. [S12 place](../studio/S12-quake.rbxlx) adds two forecast taps and a protected action cue over acceleration-driven rumble. [Listening fixture and event log](visual-prototypes/S12/README.md) · [Asset register](pre-production/S02-audio-asset-register.md).

Solo Studio measured 1.000 s warning lead and action peak 0.174 versus rumble 0.007 during overlap. Muted HUD, 045 weak footing and S11 spaced gusts passed. Back-to-back wind observer timing remains a limitation. Saved lighting unchanged. The follow-up solo Studio recording confirmed two distinct warning taps followed by a clear ratchet over the quieter rumble. The S12 prerequisite for 046 is satisfied.

### 045 · Passed

Solo, one worker and zero subagents. Started from S11 at e3b848d. Used test-driven-development, verification-before-completion, rbx-unit-test and rbx-server-authority. [Quake place](../studio/045-quake.rbxlx) applies signed mass moments at each cut every 0.2 s after a one-second forecast. The footing upgrade includes a 30% acceleration damper. Overloaded foundation columns take damage during quakes.

T08 in solo Studio Play used fresh 022 and 038a-safe sessions, [four generators](../tests/045-build.client.luau) and the [server trial](../tests/045-quake.server.luau), repeated with the [upgrade](../tests/045-upgrade.client.luau). Seed 4501 at 0.12 g east then west reversed reactions. Expected and observed peak socket demand was 34.8 WU on starter and 31.56 WU reinforced. Starter SE health fell to 0.992908. All upgraded columns retained 1. Both returned to 24 WU per tested socket with 96 WU transferred. Overlapping gusts were rejected.

T07 repeated 044-gust before and after 044-brace on two generators. East and west matched 17 WU exposed and 15.5 WU braced, returning to 12 WU. [Before](visual-prototypes/045/before.jpg) · [Forecast](visual-prototypes/045/forecast.jpg) · [East peak](visual-prototypes/045/peak.jpg) · [Gameplay reversal](visual-prototypes/045/gameplay.jpg). Saved Lighting XML matches S11 despite the Studio Compatibility-to-Voxel caveat. Trials cover a single vertical stack and server-triggered events. Automatic weather remains off. Multiplayer and foundation failure at zero health remain untested in 045.

### 044 · Passed · S11 Passed

Solo, one worker and zero subagents. Started from 042i at 2925ad7. User authorized one sequential run in V2 order. Used test-driven-development, verification-before-completion, rbx-unit-test, rbx-server-authority and computer-use. [Verification, fixtures and listening logs](visual-prototypes/043/README.md) · [Audio register](pre-production/S02-audio-asset-register.md).

### 043 · Passed

[Bounded debris](../studio/043-debris.rbxlx) uses one seeded burst per tower. After synchronizing readiness, both Studio clients observed the same break point and eight noninteractive fragments each. The adjacent witness remained unchanged despite a 15.18-stud slab crossing.

### S09 · Passed

[Collapse playback](../studio/S09-collapse.rbxlx) follows recorded fracture, impact and settling times. Only full tower loss adds the rumble. Foreground stereo peaks were 1179 for a bay and 3068 for the tower. Muted first-break regression passed.

### S10 · Passed

[Island ambience](../studio/S10-island.rbxlx) crossfades three persistent loops. Shore, worksite, interior and return played without duplication. Muting the bus measured zero.

### 044 · Passed

[Wind](../studio/044-wind.rbxlx) forecasts and applies cardinal gusts from the server. Matching east and west trials peaked at 17 WU exposed and 15.5 WU braced, returning to 12 WU. Automatic weather stays off. Exposure assumes one fully exposed bay per level.

### S11 · Passed

[Cumulative wind audio place](../studio/S11-wind.rbxlx) follows the owner’s push. Stereo dominance reversed and calm restored ambient gain. Saved lighting matched 042i despite Studio viewport migration. Published asset permissions, physical devices and production mix budgets remain unverified.

### 042 · Passed · 042a–042i Passed

Solo, one worker and zero subagents. The user authorized sequential children 042g through 042i in one run. Started from b909386. Used test-driven-development, verification-before-completion, rbx-unit-test and rbx-server-authority. Consulted computer-use before finding the native StudioTestService route. [Cumulative place](../studio/042-gate.rbxlx) and [gate fixtures, reproduction steps and evidence](visual-prototypes/042i/README.md).

### 042g · Passed

[Six-floor build](../tests/042g-build.client.luau) and [settlement](../tests/042g-income.server.luau). Cutting floor 4 originally published two occupancy changes. The server now closes affected homes in one batch after settling prior income. Residents went from 12 to 4 once. The owner kept 48 and earned 12 from the remaining office and 8 from retail, ending at 68 even after a repeated solve. [Before](visual-prototypes/042i/before.jpg), [after](visual-prototypes/042i/after.jpg), [gameplay](visual-prototypes/042i/gameplay.jpg).

### 042h · Passed

[Studio session](../tests/042h-session.server.luau) and [observer](../tests/042h-observer.client.luau) matched the same four failed posts and sole survivor f1 on the owner, second client and late joiner. The first setup timed out before spawn. Waiting for entrance proximity passed twice, including the final build. The server publishes sorted failures and survivors in drop events and a complete replicated snapshot. Restoring the 042d cut cleared failures and returned all four floors.

### 042i · Passed

T01–T11 and T15–T16 passed in Studio. T06 now samples the initial resistance before wear. [Hazards](../tests/042i-hazards.server.luau) used synthetic moment curves, reducing both peaks from 15 to 13.5 WU. [Quality](../tests/042i-quality.client.luau) retained 32 WU with the six-cash precision reward. [Client rate](../tests/042i-rate.client.luau) and [server tick](../tests/042i-tick.server.luau) exposed wall time in the tick field. Separate simulation steps now yield identical step 6, seed 7919 and component IDs at 59.88 and 19.76 FPS.

Saved Lighting XML matched 042f. Studio may migrate Compatibility to Voxel in the viewport. The slower frame rate used synthetic client load on the same desktop. Live weather, forced network gaps and physical device tests remain unverified.

### 042a–042f · Passed

Solo, one worker and zero subagents. The user authorized sequential children 042d through 042f in this run. Started from 04091a2. Used test-driven-development, verification-before-completion, rbx-unit-test and rbx-server-authority. [Cumulative place](../studio/042-local-loss.rbxlx). All checks used disposable solo Studio sessions beginning with 022-foundation on Client.

### 042d · Passed

[Build](../tests/042d-build.client.luau) four floors, [cut](../tests/042d-cut.server.luau) the third on Server and [toggle](../tests/042d-use.client.luau) the first generator on Client. One event took floors 3 and 4 together. Floors 1 and 2 stayed grounded with 34 WU, an unchanged second deck and working power off/on. The HUD previously offered floor 5 and now identifies floors 1–2 as usable. T11 passed. [Before](visual-prototypes/042f/before.jpg), [after](visual-prototypes/042f/after.jpg), [gameplay](visual-prototypes/042f/gameplay.jpg) and [midsection clip](visual-prototypes/042f/midsection.mp4).

### 042e · Passed

Server inventory membership follows verified grounding. Floor management filters by membership and activation waits for the solve. With the same cut, [client controls](../tests/042e-controls.client.luau) returned DISCONNECTED on both upper floors. [Server inventory](../tests/042e-inventory.server.luau) held two operating floors through another solve and returned to four after restoration. Four design slots and one drop event persisted. Restored generators and residences stayed off. The 031 generator regression passed.

### 042f · Passed

[Six offices](../tests/042f-build.client.luau) on plot-1 faced a [four-floor witness](../tests/042f-neighbor.server.luau) on plot-2. Arm the [client observer](../tests/042f-cross.client.luau), run the [server impact](../tests/042f-impact.server.luau), then rerun the observer. Slabs were already noninteractive but cast shadows. Shadow casting is now disabled before parenting. A visible slab center crossed 15.08 studs inside the neighboring deck. All six slabs shared one eastward event. No server debris or neighbor events appeared and 4,446 monitored signals recorded zero changes. The 042c east case passed. [Before](visual-prototypes/042f/neighbor-before.jpg), [after](visual-prototypes/042f/neighbor-after.jpg) and [crossing clip](visual-prototypes/042f/crossing.mp4).

The neighboring structure was a stationary clone on an unoccupied plot. Live multiplayer behavior remains unverified. Saved Lighting XML matched 042c despite possible Compatibility-to-Voxel viewport migration. Parent 042 remains active through 042i.

### 042a–042c · Passed

Solo, one worker and zero subagents. The user authorized sequential children in this run through 042c. Started from 041m at 6acd197. Used test-driven-development, verification-before-completion, rbx-unit-test and rbx-server-authority. [Cumulative place](../studio/042-collapse.rbxlx) retains the design and records up to 25 recent drop groups per plot. All checks below used disposable solo Studio sessions beginning with 022-foundation on Client.

### 042a · Passed

[T05 server](../tests/042a-t05.server.luau) after an office and a residence. Removing the last column originally left 22 WU. Ancestry changes now refresh verified support paths and completed rent periods settle before graph changes. One support retained four residents. Losing it dropped load to zero and cleared occupancy once. A repeat solve and 10.6 seconds left cash at 480 and plot-2 revision and descendant count unchanged. Reduced motion suppressed the visual drop while the server recorded one group. [Before](visual-prototypes/042/before.jpg), [after](visual-prototypes/042/after.jpg) and [gameplay](visual-prototypes/042/gameplay.jpg). Saved Lighting XML matched 041m despite possible viewport migration to Voxel.

### 042b · Passed

For both motion tests build two standard offices. Run the client observer before and after the server fixture. [Stack](../tests/042b-stack.server.luau) and [observer](../tests/042b-observe.client.luau) verified two vertical drops, f2 then f1. Seed 7919, ticks 8988779454 and 8988779458, 0.716 s apart. The client uses recorded time, anchored noninteractive slabs and no damage commands. Simultaneous loss produced one two-slab event in 042c. [Stack clip](visual-prototypes/042/stack.mp4).

### 042c · Passed

[Mirror](../tests/042c-mirror.server.luau) and [observer](../tests/042c-observe.client.luau) with matching signs +1 and -1 in fresh sessions. The last loaded moment selects the weak edge. Intermediate same-frame corner states are excluded so symmetric cuts stay vertical. Moments +10 and −10 WU-cells produced pivots X −28 and −44. The client sampled upper slab travel +4.34 and −4.73 studs while maintaining 10 studs between slabs. [East](visual-prototypes/042/east.mp4) and [west](visual-prototypes/042/west.mp4). The 041m T11 and 041k cascade regressions passed.

The adjacent plot was unoccupied. Clips show cosmetic slabs. Multiplayer agreement, gap recovery and frame-rate determinism remain unverified. Parent 042 requires all children through 042i.

### 041 · Passed · 041m Passed

Solo, one worker and zero subagents. Used test-driven-development, verification-before-completion, rbx-unit-test and rbx-server-authority. Started from 041l at ac41c71. All children 041a through 041m have passed per the workspace handoffs.

[041m place](../studio/041m-local.rbxlx) hides disconnected parts and disables collision, touch and queries after a verified solve. The server retains the hierarchy for restoration and reports the lowest disconnected floor. The HUD and Inspect identify the loss. Baseline left the upper steel frame visible. Reading the floor from the client on a plot revision also missed the label until another refresh.

[T11](../tests/041m-t11.server.luau) passed in solo Studio. Two independently supported upper offices use the live graph, geometry and rent functions. Cutting west left east and the deck intact. Income went from 24 to 12, repeat settlement paid zero, the next period paid 12 and restoration returned 24.

For the [live test](../tests/041m-live.server.luau), run 022 on Client and commit two standard offices at 120 each. Zeroing the four upper post health values on Server left 10 WU and only the lower office visible. Cash rose from 492 to 504. The [owner touch test](../tests/041m-owner.client.luau) read FLOOR 2 BAY LOST and opened floor 2. Restoring health cleared the label and restored 20 WU. The 041k cascade and 041h mirrored lean regression passed.

[Before](visual-prototypes/041m/before.jpg), [after](visual-prototypes/041m/after.jpg), [gameplay](visual-prototypes/041m/gameplay.jpg) and [inspection](visual-prototypes/041m/inspect.jpg) use the Studio viewport. Saved Lighting XML matched 041l despite possible Compatibility-to-Voxel migration. The live builder has one bay per level. Side-by-side bays were verified in the server fixture. No multiplayer or human playtest.

### 041l · Passed

Solo, one worker and zero subagents. Used test-driven-development, verification-before-completion, rbx-unit-test and rbx-server-authority. Started from 041k at 92dc5c8.

[041l place](../studio/041l-rescue.rbxlx) shows whether wear stops or continues under a temporary brace. A baseline request returned STALE during live wear. The client retries once on a newer revision while the same grounded bay remains selected and visible. Server checks remain unchanged.

T09 in solo Studio passed. For each fresh 022-foundation and 038a-safe session, arm the [client touch test](../tests/041l-rescue.client.luau), run the [server fixture](../tests/041l-rescue.server.luau) and run the client test again. SE failed and SW took 24 WU. With late false, the brace held health at 0.51787 for the two-second check, with 81.2% utilization and 48 WU transferred. After natural expiry health fell to 0.51336. With late true, health 0.25662 left utilization at 104.1%. The initial seven-second observation ended before failure. A fresh run confirmed SW broke during the active brace and retained the SE first-break ID. Both panel assertions and the unbraced 041k cascade passed.

[Before](visual-prototypes/041l/before.jpg), [early](visual-prototypes/041l/after.jpg), [gameplay](visual-prototypes/041l/gameplay.jpg) and [late](visual-prototypes/041l/late.jpg) show the inspection panel. Saved Lighting XML matched 041k. Studio may migrate Compatibility to Voxel in the viewport. Multiplayer latency and forced retry coverage remain unverified.

### 041k · Passed

Solo, one worker and zero subagents. Used test-driven-development, verification-before-completion, rbx-unit-test and rbx-server-authority. Started from 041j at bab4faa.

[041k place](../studio/041k-propagation.rbxlx) uses the existing fixed-step wear and redistribution loop. Baseline lost all ground paths yet still supplied two power units. After a verified solve the server shuts down detached generators and closes detached residences. Detached floors cannot restart or earn rent. Design and mass remain intact.

In separate solo Studio sessions run 022-foundation and 038a-safe on Client, then the [propagation test](../tests/041k-propagation.server.luau) on Server with cascade false and true. Both started at 48 WU and lost the lower SE post to overload. SW and NE took 24 WU each. As expected, healthy supports held for three seconds with power 2. At 0.1 starting health both wore through together, NW took 48 WU and failed, and both floors lost grounding. Counts went 4 → 3 → 1 → 0. The first failure ID persisted. Client saw zero power and SetGeneratorEnabled returned DISCONNECTED. 041j shared redistribution and 031 generator controls passed.

[Before](visual-prototypes/041k/before.jpg), [after](visual-prototypes/041k/after.jpg) and [gameplay](visual-prototypes/041k/gameplay.jpg) show the cascade in Studio. Saved Lighting XML matched 041j despite possible Compatibility-to-Voxel migration in the viewport. Detached geometry remains in place. Multiplayer and detached rent and occupancy were not exercised.

### 041j · Passed

Solo, one worker and zero subagents. Used test-driven-development, verification-before-completion, rbx-unit-test and rbx-server-authority. Started from remote S08 at 5d1f845.

[041j place](../studio/041j-redistribution.rbxlx) excludes failed physical IDs before merging contact references. Removal previews use the same graph rule. Replacement clears current damage while preserving first-break history. A grounded zero-load contact remains distinct from an absent support.

In solo Studio run [shared T10](../tests/041j-shared.server.luau) on Server. Both bay references stay in the input. Baseline kept six posts instead of five. The corrected solve transferred all 6.0625 WU from the failed post to the survivors. Four samples totaled 34 WU with X/Z moments 41 and 17.5 before and after. Repeat and restoration passed, as did 036c and 036h.

After 022 and 038a-safe on Client, [live wear](../tests/041j-live.server.luau) on Server broke the lower southeast post. Both client and server showed SW/NE 24 WU each, NW zero, SE absent. The upper four posts carried 6 each. The foundation retained 48 WU across four samples on the next solve and 0.6 s later. Shared bays were tested in the solver fixture. Live building remains one bay per level.

Fresh 022, 035g-setup and 041i removal and replacement passed. [Before](visual-prototypes/041j/before.jpg), [after](visual-prototypes/041j/after.jpg) and [gameplay](visual-prototypes/041j/gameplay.jpg) show the confirmed removal regression. Same Studio session at 60° FOV, 749 × 388, 14:00 and brightness 3.13515. Saved lighting matched S08. No multiplayer or cascade verification.

### S08 · Passed

Solo, one worker and zero subagents. Used computer-use, test-driven-development, verification-before-completion, rbx-unit-test, rbx-docs-search and rbx-server-authority. Started from remote 041i at 87e0eda.

[S08 place](../studio/S08-priority.rbxlx) gives the first broken post one spatial strike and one owner alarm, with one second of machinery attenuation and a five-second location and cause notice. [Playback log and tests](visual-prototypes/S08/README.md) record the stereo capture and [registered sources](pre-production/S02-audio-asset-register.md). After 022 and 035g-setup, confirmed removal sounded over the crane. Ten alternating cracks and a confirmation replay caused no restart. Muting Warnings kept the caption and full machinery gain. S03, S07 and 041i regressions passed. Saved lighting unchanged. Published access and multiplayer remain unverified.

### 041i · Passed

Solo, one worker and zero subagents. Used test-driven-development, verification-before-completion, security-review, rbx-unit-test, rbx-docs-search and rbx-server-authority. Started from remote 041h at 11af7f5.

[041i place](../studio/041i-first-post.rbxlx) adds Inspect → Remove with corner review, cancellation and server confirmation. Timed wear also removes an exhausted post. [Tests and Studio evidence](visual-prototypes/041i/README.md) cover both paths. On the centered 24 WU generator, T04 kept three contacts and 12 WU on each surviving diagonal endpoint. Forecast and actual peak were 37.5%. One confirmation revision, no cash change, no collapse. Stale and replay checks, column replacement, 038a-safe and 041h passed. Saved lighting unchanged. Solo only, without multiplayer or cascade verification.

### 041h · Passed

Solo, one worker and zero subagents. Skills used were test-driven-development, verification-before-completion, rbx-unit-test, rbx-docs-search and rbx-server-authority. Started from verified remote 041g at e7ef5e5.

[041h place](../studio/041h-lean.rbxlx) publishes signed residual moment and tilts the overloaded section around the loaded shoes. [Studio evidence and test steps](visual-prototypes/041h/README.md) cover the [client assertions](../tests/041h-lean.client.luau) and [server fixture](../tests/041h-moment.server.luau). Baseline had no lean. Mirrored 32 WU-cell pushes conserved 48 WU and shifted the upper deck ±0.550 studs at 3°. Safe, 95% and restored poses remained upright. Live generator shifts reversed the lean and 041g passed. Saved lighting unchanged. Client visuals diverge from upright collision during tilt. Full-height cost and multiplayer remain unmeasured.

### 041g · Passed

Solo, one worker and zero subagents. Used test-driven-development, verification-before-completion, rbx-unit-test and rbx-docs-search. Verified origin/master at efab58e contained the self-contained 041f place, setup tests and strain regression.

[041g place](../studio/041g-vibration.rbxlx) adds a 0.42 s decaying camera pulse on rising 041f warnings. The HUD shows floor, side, severity and Inspect even when muted. Roblox Reduce Motion or the local ReduceMotion player attribute suppresses the pulse, including during playback. No solver edits.

Run 022 and 038a-safe on Client in fresh solo Play, then [041g](../tests/041g-vibration.client.luau) and 041f-strain.client. Expected a bounded pulse, no drift and a readable silent warning with zero reduced motion. Baseline lacked the warning. Reopened build measured 0.04259 studs normal camera travel and zero reduced travel with Master muted. Switching during a critical pulse cleared 0.04034 studs to zero. Native GuiService.ReducedMotionEnabled was read-only and false. Tested the shared suppression path via the client opt-out. Native settings interaction and multiplayer remain unverified. The strain regression counted four starts without chatter.

[Stable](visual-prototypes/041g/before.jpg), [southeast](visual-prototypes/041g/after.jpg), [southwest](visual-prototypes/041g/mirrored.jpg) and [gameplay](visual-prototypes/041g/gameplay.jpg) show the muted client. On Server set front east shoe OriginalQuality to 0.375/0.82, then apply that quality to west and restore east to 1. The first version retained the old side. The corrected HUD followed both 82% peaks. Same Studio 0.751.0.7511598 session, 60° FOV, 749 × 388, 14:00 and brightness 3.13515. Saved Lighting XML matched 041f. Comparisons cover current rendering only after the reported Compatibility-to-Voxel migration.

### 041f · Passed

Solo, one worker and zero subagents. Skills used were computer-use, test-driven-development, verification-before-completion, rbx-unit-test, rbx-docs-search and rbx-server-authority. Started from locally passed S07. Earlier local intermediate files remain separate.

[041f place](../studio/041f-strain.rbxlx) reuses the S06 joint emitter and single Warnings voice on verified owner peak transitions at 80%, 95% and above 100%. A three-point retreat rearms each band. One jump produces one cue. Existing inspection remains available. No solver or lighting changes.

Fresh solo Play ran 022 and 038a-safe followed by the [client test](../tests/041f-strain.client.luau). Baseline produced zero starts at 80%. Updated test counted exactly four starts including a single multi-band jump and no chatter. [Server fixture](../tests/041f-strain.server.luau) drove front east then west at 82%, 79%, 81%, 37.5% each. Expect one start per side. Four consecutive cycles added eight starts. S07 material regression played and stopped all four events.

First 24 kHz stereo loopback captured two distinct metallic warnings. The actual gameplay camera at (−28,3.50,−31.2) faced +Z. East was centered at 3.2 s and west right-dominant at 4.4 s (left/right sample norms 35718/35717 and 2992/39475 over 200 ms). Later loopbacks were silent, including the fixed midpoint attempt. A temporary AudioAnalyzer on the OverbuildStrain listener independently measured two peaks of 0.0352 and 0.0581 on replay. Repeat system output, mirrored midpoint balance and multiplayer remain unverified. Saved Lighting XML matches S07 despite the previously reported Compatibility-to-Voxel migration.

### 041a · Passed

One worker, zero subagents. Skills used were test-driven-development, verification-before-completion, rbx-unit-test and rbx-server-authority. The starting point was the locally passed 040a place. Its intermediate history since 038a remains outside this commit.

[041a place](../studio/041a-health.rbxlx) initializes missing support health and keeps existing damage. The server applies supplied loss only above capacity. In fresh solo Play run 022 and 038a-safe on Client, then [041a](../tests/041a-health.server.luau) on Server. Expected one debit, accurate previews and no healing or extra loss after unloading. The baseline failed on missing initial health. Reopened build passed one foundation debit and 6/12 WU quotes. A controlled 40 WU sample reduced one post to 0.875 and capacity to 29.6 WU. At capacity, 12 and 0 WU it stayed at 0.875. Shoe and adjacent post stayed intact. Live reaction remained 12 WU. Demand changes were test inputs. No automatic wear, break activation or visual changes.

## Previous progress
Completed phases 000–038a including 009a and the numbered subphases, plus S01–S05. 037f–038a used one lead and two subagents in parallel under the approved exception. Used rbx-docs-search, rbx-unit-test, rbx-server-authority, test-driven-development and verification-before-completion.

| Phase | Deliverable | Evidence |
| --- | --- | --- |
| 000 | [Slice scope](pre-production/000-vertical-slice-scope.md) and [working rules](../AGENTS.md) | Accepted baseline preserved in fdaac58. |
| 001 | [Gameplay glossary](pre-production/001-gameplay-glossary.md) | Five distinct definitions checked against centered loading, shifted weight and bracing without repair. |
| 002 | [Capture checklist](pre-production/002-capture-checklist.md) | Two distinct camera positions and targets. Centered crop leaves 160 px per side and 90 px above and below. Output retains 16:9. |
| 003 | [Tower record](pre-production/003-tower-record.md) | Parsed the JSON in PowerShell. Each of five edits changed only its target field. Removing the built floor left the blueprint unchanged. |
| 004 | [Build transaction](pre-production/004-build-transaction.md) | Temporary PowerShell model passed purchase, retry, changed payload, occupied cell and post-loss replay. One debit of 120 left 80 cash. Blueprint unchanged. |
| 005 | [Visual reference](pre-production/005-visual-reference.md) and [street image](pre-production/005-street-reference.png) | Checked source hash, 1672 × 941 dimensions, five pixel samples and local proportions. |
| 006 | [UI tokens](pre-production/006-ui-tokens.md) and [legibility comparison](pre-production/006-legibility.svg) | Chrome render showed identical alert interiors over clouds and steel. Warning text measured 17.21:1 and Brace measured 11.82:1. |
| 007 | [First ten minutes](pre-production/007-first-ten-minutes.md) | Auto-crane and structural floor funded at 06:00. 11 floors complete and 320 cash at 10:00. Reducing rent 20% stalls construction at 07:20. |
| 008 | [Device budgets](pre-production/008-device-budgets.md) and [Studio baseline](pre-production/008-studio-baseline.json) | One empty baseplate run, 840 frames in 30.633 s. Recorded frame, memory and two-way traffic percentiles. |
| 009 | [Studio lot](../studio/009-test-lot.rbxlx) and [scale checks](visual-prototypes/009-test-lot.md) | Client spawned at X=8, Z=12 facing +Z. All 34 lines replicated. Center ray hit Deck at Y=0. |
| 009a | [Studio evidence and capture procedure](visual-prototypes/009a/README.md) | Three matched pairs and four mobile crops. Repeated marked views matched by SHA-256. |
| 010 | [Coastline place](../studio/010-coastline.rbxlx) and [Studio review](visual-prototypes/010/README.md) | Five matched pairs, four crops and 5,475 land checks. No visible gaps from lot or overhead. |
| 011 | [Road corner place](../studio/011-road-bend.rbxlx) and [Studio review](visual-prototypes/011/README.md) | Five matched pairs, four crops and 7,800 surface checks. Curbs, sidewalks and markings align through the turn. |
| 012 | [Foundation place](../studio/012-foundation.rbxlx) and [Studio review](visual-prototypes/012/README.md) | Four column feet aligned with their seats within 0.001 studs on client and server. Five matched pairs and two crops reviewed. |
| 013 | [Steel bay](../studio/013-steel-bay.rbxlx) and [Studio review](visual-prototypes/013/README.md) | Client and server checked eight brace ends across the bay and a temporary repeat. Contact gaps below 0.001 studs. Five matched pairs reviewed. |
| 014 | [Glazed bay](../studio/014-glazed-bay.rbxlx) and [Studio review](visual-prototypes/014/README.md) | Six recessed panes visible at street distance. Four matched pairs and two crops reviewed. Client and server verified frame fit. |
| 015 | [Crane mast](../studio/015-crane-mast.rbxlx) and [Studio review](visual-prototypes/015/README.md) | Three 10-stud sections. All 48 diagonal ends seated and zero overlapping pairs on client and server. Five matched pairs reviewed. |
| 016 | [Crane boom](../studio/016-crane-boom.rbxlx) and [Studio review](visual-prototypes/016/README.md) | Five matched pairs and two crops reviewed. Cab, ballast and hook distinct at gameplay distance. Client and server confirmed four seat contacts and 1.73 studs of horizontal hoist clearance. |
| 017 | [Exterior lift shell](../studio/017-exterior-lift.rbxlx) and [Studio review](visual-prototypes/017/README.md) | Two R6 rigs fit side by side. Client and server cleared 47 car positions. Four matched pairs, gameplay crops and loaded view reviewed. |
| 018 | [Daylight](../studio/018-daylight.rbxlx) and [Studio review](visual-prototypes/018/README.md) | Four matched pairs and gameplay crops reviewed. Column luma gap rose from 44 to 57 against sky and 19 to 85 against shaded concrete. Workspace unchanged. |
| 019 | [Test tower](../studio/019-test-tower.rbxlx) and [Studio review](visual-prototypes/019/README.md) | Five enclosed floors, raised crane. All 2,784 seam rays hit on each runtime. Five matched pairs and two repeat views showed no visible gaps or flicker. |
| 020 | [Desktop and mobile visual gate](visual-prototypes/020/README.md) | Five matched views in desktop and Galaxy A06 Studio Play sessions. All 2,784 seam rays hit on each client. No asset changes. |
| 021 | [Playable plots](../studio/021-plots.rbxlx), [multiplayer test](../tests/021-plots.server.luau) and [Studio review](visual-prototypes/021/README.md) | Four simultaneous clients kept four unique server claims across eight character loads. Client attribute changes left server ownership intact. |
| 022 | [Foundation placement](../studio/022-foundation.rbxlx), [client regression](../tests/022-foundation.client.luau) and [Studio review](visual-prototypes/022/README.md) | Concurrent intents returned COMMITTED and OCCUPIED. One foundation, 720 cash and stable ownership after respawn. |
| 023 | [Floor preview](../studio/023-floor-preview.rbxlx), [cancellation regression](../tests/023-floor-preview.client.luau) and [Studio review](visual-prototypes/023/README.md) | Two keyboard cancellation cycles preserved all plot geometry and 720 cash. Server saw no preview. All four shoes met the foundation. |
| 024 | [Office purchase](../studio/024-commit-floor.rbxlx), [tests and Studio evidence](visual-prototypes/024/README.md) | Duplicate and competing requests charged once. Server verified 25 floors and rejected floor 26 with enough cash for another floor. |
| 025 | [Crane delivery](../studio/025-crane.rbxlx), [motion test](../tests/025-crane.client.luau) and [Studio review](visual-prototypes/025/README.md) | Mid-travel and seated cancellation returned the hook to rest. Both levels passed 210 samples each. One confirmed floor cost 120. |
| 026 | [Manual alignment](../studio/026-alignment.rbxlx), [retry test](../tests/026-alignment.client.luau) and [Studio review](visual-prototypes/026/README.md) | Miss preserved 720 cash. Centered retry awarded 6 once, leaving 606. Standard purchase and cancellation still passed. |
| 027 | [Material hoist](../studio/027-material-hoist.rbxlx), [release test](../tests/027-hoist.client.luau) and [Studio review](visual-prototypes/027/README.md) | One pallet transferred once in 354 samples. Five concurrent requests started one delivery. Respawn preserved the job. |
| 028 | [Office rent](../studio/028-office-rent.rbxlx), [rent regression](../tests/028-office-rent.client.luau) and [Studio evidence](visual-prototypes/028/README.md) | Preview, hoist and cancellation held 720. Aligned retry left 606. Rent and a second purchase produced 618 → 498 → 522 → 546. |
| S01 | [Sonic palette](pre-production/S01-sonic-palette.md) | Written review against V2 and structural audible causality covered ratchet, steel, motif and exclusions. Checked pitch intervals, bar timing and the silent rent rule against 028. |
| S02 | [Audio asset register](pre-production/S02-audio-asset-register.md) | Starting from S01, checked tracked files, 19 place XMLs and Luau for audio. Expected and found zero clips or playback references. All 13 unique cue rows have six required fields and remain blocked. |
| S03 | [Client mix](../studio/S03-mix.rbxlx), [probe](../tests/S03-mix.client.luau) and [Studio evidence](visual-prototypes/S03/README.md) | Five connected faders. Master stayed at zero across scene replacement and restored four voices at 0.15822 peak. Music mute survived respawn. |
| S04 | [Crane audio](../studio/S04-crane-audio.rbxlx), [test](../tests/S04-crane.client.luau), [register](pre-production/S02-audio-asset-register.md) and [Studio evidence](visual-prototypes/S04/README.md) | Start, loop and brake heard in isolated capture. Two cancellations measured zero on return and idle. Paid return stopped at home. |
| S05 | [Slab contact](../studio/S05-slab-contact.rbxlx), [test](../tests/S05-slab.client.luau), [register](pre-production/S02-audio-asset-register.md) and [Studio evidence](visual-prototypes/S05/README.md) | Two paid floors each sounded once. Preview, cancel, rejection and replay added no contact. Final peak 0.09934. Both S04 cancellations passed. |
| 029 | [Residential floors](../studio/029-residential.rbxlx), [test](../tests/029-residential.client.luau) and [Studio evidence](visual-prototypes/029/README.md) | Four occupancy transitions, 0 → 4 → 8 → 4 → 8. Replays and respawn preserved counts. Only the office paid rent. |
| 030 | [Retail](../studio/030-retail.rbxlx), [retail test](../tests/030-retail.client.luau), [updated residential regression](../tests/029-residential.client.luau) and [Studio evidence](visual-prototypes/030/README.md) | One shop paid 0, 8, 16, 8, 0 and 8 across six periods. Two shops paid 16 at four residents. Office rent remained unchanged. |
| 031 | [Generator](../studio/031-generator.rbxlx), [power test](../tests/031-generator.client.luau) and [Studio evidence](visual-prototypes/031/README.md) | Two generators switched independently. Power changed 0 → 1 → 0 → 1 → 2 → 1 → 0. Removal cut supply, and respawn preserved the server total. |
| 031a | [Structural input v1](pre-production/031a-structural-input.md), [adjacent bays](pre-production/031a-adjacent-bays.json) and [offline checks](../tests/031a-structural-input.py) | Seven tests passed. The 003 example retained four posts. Adding the east bay produced seven connections to six posts, including one shared post. Cosmetic and order changes preserved the digest. |
| 031b | [T03 hand calculation](pre-production/031b-100-wu.md) and [locked values](pre-production/031b-100-wu.json) | Independent decimal checks matched all four cases, both first moments and 100 WU total. East health fell to 0.99 after one shifted step and stayed there after recentering. All seven 031a checks passed. |
| 032 | [Structural floor](../studio/032-structural.rbxlx), [test](../tests/032-structural.client.luau) and [inspection](visual-prototypes/032/README.md) | Each adds 16 WU and 32 WU capacity to the group below. Verified 160/160/128 and generator regression. |
| 032a | [Structural quote](../studio/032a-quote.rbxlx), [test](../tests/032a-quote.client.luau) and [evidence](visual-prototypes/032a/README.md) | 120 cash, +16 WU weight and +32 WU local capacity shown together. Cancellation, stale prices, replay and 032 passed. |
| 033 | [Exploration HUD](../studio/033-hud.rbxlx), [test](../tests/033-hud.client.luau) and [Studio evidence](visual-prototypes/033/README.md) | Cash tracked 800 → 720 → 600 → 612. Objectives followed construction and management. Desktop and simulated phone checks passed. |
| 033a | [Risk slot](../studio/033a-risk.rbxlx), [test](../tests/033a-risk.client.luau) and [Studio evidence](visual-prototypes/033a/README.md) | Portrait slot widened from 140 to 160 px. Pending inspection fit on desktop and simulated phones. Phase 033 regression passed. |
| 034 | [Quick Build](../studio/034-quick-build.rbxlx), [client check](../tests/034-quick-build.client.luau) and [Studio evidence](visual-prototypes/034/README.md) | Mouse and simulated touch each cancelled at 720 cash and bought one office for 120. Phase 033 passed through rent at 612. |
| 035 | [Auto-crane](../studio/035-auto-crane.rbxlx), [client test](../tests/035-auto-crane.client.luau) and [Studio evidence](visual-prototypes/035/README.md) | A 120 cash balance funded one floor. Two stayed paused through rent. Resume completed both after a test refill. Stop and manual preview cancellation passed. |
| 035a | [Quality record](../studio/035a-quality.rbxlx), [placement test](../tests/035a-quality.client.luau), [legacy fixture](../tests/035a-legacy.edit.luau) and [evidence](visual-prototypes/035a/README.md) | Standard, precise and three automated floors recorded 1. Only precision paid six cash. Legacy replay, Phase 026 and seven structural input checks passed. |
| 035b | [Input trial](../tests/035b-precision.client.luau), [balance checks](../tests/035b-balance.py) and [comparison](visual-prototypes/035b/README.md) | Mouse and simulated touch each retried free and earned six cash at quality 1. Phase 035a regression passed. A 1.03 proposal changes the overload threshold at 130 WU. |
| 035c | [Workmanship inspection](../studio/035c-workmanship.rbxlx), [fixture](../tests/035c-fixture.server.luau), [check](../tests/035c-inspect.client.luau) and [evidence](visual-prototypes/035c/README.md) | All four shoes matched plot corners. Mouse and simulated touch showed f1/se at 95% and a 30 cash quote. Balance stayed 600. Cleanup and 035a passed. |
| 035d | [Joint rework](../studio/035d-rework.rbxlx), [replay check](../tests/035d-rework.client.luau), [touch check](../tests/035d-touch.client.luau) and [Studio evidence](visual-prototypes/035d/README.md) | Cash fell from 600 to 570 once. Only f1/se changed to quality 1. Health and three neighbors stayed unchanged. Mouse, simulated touch, 035c inspection and 035a regression passed. |
| 035e | [Footing upgrade](../studio/035e-footing.rbxlx), [capacity check](../tests/035e-footing.client.luau), [touch check](../tests/035e-touch.client.luau) and [evidence](visual-prototypes/035e/README.md) | Four sockets went from 32 to 90 WU each. Post groups stayed 160/160/128. One debit, replay, insufficient funds, mouse, simulated touch, 022 and 032 passed. |
| 035f | [Column installation](../studio/035f-column.rbxlx), [server fixture](../tests/035f-fixture.server.luau), [purchase check](../tests/035f-column.client.luau), [touch](../tests/035f-touch.client.luau) and [evidence](visual-prototypes/035f/README.md) | One southeast column raised f1 from 96 to 128 WU. f2 stayed 96, footing stayed 128, replay charged once. Mouse, simulated touch, 035d and seven 031a checks passed. |
| 035g | [Studio preview](../tests/035g-preview.client.luau), [reversal check](../tests/035g-reverse.client.luau), [server check](../tests/035g-isolation.server.luau) and [evidence](visual-prototypes/035g/README.md) | Copy only, 128 to 96 to 128 WU. Two touch cycles restored identical parts and transforms. Server retained f1/se, 128 WU, 600 cash and revision 1. Phase 035f passed. |
| 035h | [Floor shift](../studio/035h-shift.rbxlx), [contacts](../tests/035h-contacts.client.luau), [touch](../tests/035h-touch.client.luau), [covered floor](../tests/035h-covered.client.luau) and [Studio evidence](visual-prototypes/035h/README.md) | Four upper contacts moved east by 1/32 cell and reset. Lower bay and foundation stayed fixed. Mouse, simulated touch, 035f and seven 031a checks passed. |
| 035i | [Edge extension](../studio/035i-edge.rbxlx), [geometry check](../tests/035i-edge.client.luau), [touch](../tests/035i-touch.client.luau) and [Studio evidence](visual-prototypes/035i/README.md) | Three-stud east balcony followed the shifted floor. A proposed 32.7-stud outer edge was rejected at the 32-stud limit. Mouse, simulated touch and 035h passed. |
| 035j | [Connection validation](../studio/035j-connections.rbxlx), [bridge fixture](../tests/035j-bridge.server.luau), [client check](../tests/035j-connections.client.luau) and [Studio evidence](visual-prototypes/035j/README.md) | A bridge with copied socket metadata left both bays disconnected. One real post connected them. Zero health broke the path on revalidation. Phase 035i and seven 031a checks passed. |
| 036 | [Vertical load](../studio/036-vertical-load.rbxlx), [comparison](../tests/036-vertical-load.client.luau), [mixed tower](../tests/036-mixed.client.luau), [gap](../tests/036-gap.client.luau) and [Studio evidence](visual-prototypes/036/README.md) | Lower total rose from 26 to 40 WU with a generator instead of an office. Five-use totals survived a shift. Phase 035j passed with no supported readings across a gap. |
| 036a | [Frame weights](../studio/036a-frame-weights.rbxlx) and [server test](../tests/036a-frame-weights.server.luau) | Solo Studio passed 45 combinations and the default office. [Before](visual-prototypes/036a/before.jpg), [after](visual-prototypes/036a/after.jpg) and [gameplay distance](visual-prototypes/036a/gameplay.jpg) show unchanged geometry. |
| 036b | [Equipment mass](../studio/036b-equipment-mass.rbxlx) and [server test](../tests/036b-equipment-mass.server.luau) | [Baseline](visual-prototypes/036b/before.jpg), [east shift](visual-prototypes/036b/after.jpg) and [gameplay view](visual-prototypes/036b/gameplay.jpg). The floor stays still while its local centroid moves. |
| 036c | [Support graph](../studio/036c-support-graph.rbxlx) and [server fixture](../tests/036c-support-graph.server.luau) | [Before](visual-prototypes/036c/before.jpg), [after](visual-prototypes/036c/after.jpg) and [gameplay](visual-prototypes/036c/gameplay.jpg). The baseline lacked SupportGraph. Two independent bays stayed grounded after decoration removal. Removing the east post isolated only east and its roof. A rigid joint restored the path. Upward routing was rejected. |
| 036d | [Load transfer](../studio/036d-load-transfer.rbxlx) and [server fixture](../tests/036d-load-transfer.server.luau) | [Baseline](visual-prototypes/036c/after.jpg), [after](visual-prototypes/036d/after.jpg) and [gameplay](visual-prototypes/036d/gameplay.jpg). The baseline lacked LoadTransfer. Two, one and zero roof paths delivered the expected 36, 36 and 12 WU from 4, 4 and 2 distinct samples. Disconnected mass stayed out. |
| 036e | [Post reactions](../studio/036e-post-reactions.rbxlx) and [server fixture](../tests/036e-post-reactions.server.luau) | [Before](visual-prototypes/036e/before.jpg), [after](visual-prototypes/036e/after.jpg) and [gameplay](visual-prototypes/036e/gameplay.jpg). Baseline lacked PostReactions. T03 returned 25 WU per post centered and 12.5 west / 37.5 east shifted, unchanged by capacity metadata. Reset restored 25. |
| 036f | [Footing demand](../studio/036f-footing-demand.rbxlx), [server fixture](../tests/036f-footing-demand.server.luau) and [upgrade check](../tests/036f-upgrade.client.luau) | [Before](visual-prototypes/036f/before.jpg), [after](visual-prototypes/036f/after.jpg) and [gameplay](visual-prototypes/036f/gameplay.jpg). Baseline lacked FootingDemand. T01 and T02 both delivered 250 WU across 50 samples and 62.5 WU per socket. Only T02 predicted footing overload. |
| 036g | [Capacity modifiers](../studio/036g-capacity.rbxlx) and [server fixture](../tests/036g-capacity.server.luau) | [Before](visual-prototypes/036g/before.jpg), [after](visual-prototypes/036g/after.jpg) and [gameplay](visual-prototypes/036g/gameplay.jpg). Baseline lacked Capacity. A reinforced post at 0.95 quality and 0.5 health measured 26.6 WU, 32.984 WU braced and 26.6 WU after expiry. |
| 036h | [Verified solver](../studio/036h-solver.rbxlx) and [T10 server fixture](../tests/036h-solver.server.luau) | [Before](visual-prototypes/036h/before.jpg), [after](visual-prototypes/036h/after.jpg) and [gameplay](visual-prototypes/036h/gameplay.jpg). The baseline lacked VerifyLoads. Six unique posts became five after removing both references to one shared post. Four samples delivered 34 WU and X/Z first moments of 41 and 17.5 WU-cells before and after. |
| 037 | [Imbalance](../studio/037-imbalance.rbxlx) and [server test](../tests/037-imbalance.server.luau) | [Before](visual-prototypes/037/before.jpg), [east shift](visual-prototypes/037/after.jpg) and [gameplay](visual-prototypes/037/gameplay.jpg). The baseline lacked ImbalanceWU. A quarter-cell shift of 18 WU produced the expected 9 WU difference on both floors with 40 WU reaching the foundation. |
| 037a | [Load centroid](../studio/037a-centroid.rbxlx) and [server fixture](../tests/037a-centroid.server.luau) | [Before](visual-prototypes/037a/before.jpg), [after](visual-prototypes/037a/after.jpg) and [gameplay](visual-prototypes/037a/gameplay.jpg). The baseline lacked a stored group centroid. Swapping 10 and 24 WU across two rigidly joined bays mirrored X from 41/34 to 27/34 about X=1. The base received the load at the sole contact (1,0). |
| 037b | [Support margins](../studio/037b-support-margins.rbxlx) and [server fixture](../tests/037b-support-margins.server.luau) | [Before](visual-prototypes/037b/before.jpg), [after](visual-prototypes/037b/after.jpg) and [gameplay](visual-prototypes/037b/gameplay.jpg). The baseline returned no margin. All 15 geometry cases passed after deduplicating contacts by coordinate value. |
| 037c | [Overhang](../studio/037c-overhang.rbxlx), [T17](../tests/037c-overhang.server.luau) and [edge test](../tests/037c-edge.client.luau) | [Before](visual-prototypes/037c/before.jpg), [after](visual-prototypes/037c/after.jpg) and [gameplay](visual-prototypes/037c/gameplay.jpg). T17 conserved 44 WU in six samples. Moving the generator from center to east reduced the narrow support margin from 0.5 to 0.181818 cells. Full-width support retained 0.5. |
| 037d | [Edge loads](../studio/037d-edges.rbxlx) and [server fixture](../tests/037d-edges.server.luau) | [Before](visual-prototypes/037d/before.jpg), [after](visual-prototypes/037d/after.jpg) and [gameplay](visual-prototypes/037d/gameplay.jpg). Baseline lacked OverloadedEdges. Mirroring switched east/west and north/south on the lower bay and foundation. A diagonal shift isolated one corner. T17 and 037 passed. |
| 037e | [Combined place](../studio/037e-tipping.rbxlx) and [T06 fixture](../tests/037e-tipping.server.luau) | [Before](visual-prototypes/037e/before.jpg), [after](visual-prototypes/037e/after.jpg) and [gameplay](visual-prototypes/037e/gameplay.jpg). Baseline lacked Tipping. Counterweights of 0, 4 and 8 WU reduced the residual to 6, 2 and 0 WU-cells and the ratio to 1.5, 0.5 and 0. External moment reversal and zero resistance passed. |
| 037f | [Stability](../studio/037f-stability.rbxlx) and [server test](../tests/037f-stability.server.luau) | [Before](visual-prototypes/037f/before.jpg), [after](visual-prototypes/037f/after.jpg) and [gameplay](visual-prototypes/037f/gameplay.jpg). Baseline lacked Stability. After 022 and 036 generator, 80% gave Caution, 95–100% Critical and 100.0001% Overloaded with damage predicted. Disconnection, restoration and T06 passed. |
| 038 | [Owner warning](../studio/038-risk-preview.rbxlx), [weakened supports](../tests/038a-risk.server.luau) and [touch test](../tests/038-warning.client.luau) | [Before](visual-prototypes/038/before.jpg), [after](visual-prototypes/038/after.jpg) and [gameplay](visual-prototypes/038/gameplay.jpg). The baseline offered Buy without warning. East demand rose from 12 to 18 WU against 14.72 WU of capacity. Ordinary confirm was blocked. Cancel left 480 cash and two floors. Build Anyway left 360 and three. The 032a price and reinforcement regression passed. |
| 038a | [Combined place](../studio/038a-real-previews.rbxlx), [office](../tests/038a-office.client.luau), [safe quotes](../tests/038a-safe.client.luau) and [risk confirmation](../tests/038a-risk.client.luau) | [Before](visual-prototypes/038a/before.jpg), [after](visual-prototypes/038a/after.jpg) and [gameplay](visual-prototypes/038a/gameplay.jpg). The baseline had no safe demand readout. Office displayed and delivered 2.5 WU per support. Generator previews matched 6, 12 and 18 WU with unchanged inputs. Stale, unquoted risky and conflicting requests failed. Retry charged once. |

## Previous handoff

038 passed after 022, 035h-setup, the weakened-support fixture and touch test. Reinforce routes to existing actions when available. A lower group out of reach offers a lighter office or free cancellation. 038a passed. Open 038a-real-previews. In fresh Play run 022, 038a-safe, 038a-risk on Server then 038a-risk on Client. The server simulates the next floor on detached copies, checks ownership and compares the latest quote, revision and support readings again on purchase. Safe and risky manual previews use quote tokens. Changing geometry invalidated the old quote without a debit. Separate fresh sessions passed the office and touch tests. The combined place also passed 037f after 022 and 036-vertical-load with a generator.

The lead handled 038 and integration. Two parallel workers handled 037f and 038a server logic. Tests used solo Studio and simulated touch. Forecasts assume calm weather. No wear, weather simulation, live support removal or new automation controls were enabled. Preview performance at the tower limit and multiplayer latency remain unmeasured.
