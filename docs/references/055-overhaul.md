# 055 · First-session overhaul

This is the design contract for [Development Bible V3](development-bible-v3.md). The [original walkthrough](../visual-prototypes/055/README.md) establishes what ran. The owner's later assessment establishes what was understood. Neither grants a phase pass.

## Owner validation failed

| Moment | Owner evidence | Retest |
|---|---|---|
| Arrival | Generic presentation and no clear first action | Identify the plot and first task before opening a menu. |
| Foundation | Placement worked | Preserve one placement and one charge. |
| First office | Completed despite unclear navigation | Choose, preview, cancel and buy with cost and purpose visible. |
| Rent | Only noticed by watching cash | Identify the earning floor, amount and interval away from the counter. |
| Risk | Percentage unclear. Braces and footings appeared ineffective and overload felt irreversible. | Name the limiting component and pick the appropriate intervention. Reproduce the reported failure before changing balance. |
| Reinforcement | Available but felt temporary | Complete a lasting fix and show the resulting margin. |
| Expiry | Same concern about temporary relief | Predict what happens when the brace ends and verify it. |
| Progression | No clear goal after onboarding | State the next achievable milestone and why it matters. |

## Visual direction and interaction

Use the four owner-supplied screenshots as references for hierarchy and feedback. Build original construction artwork. These filenames identify the supplied images without publishing third-party screenshots.

| Reference | Apply to OVERBUILD |
|---|---|
| 2026-12-21 143602 | Building catalogue with illustrated cards, clear category headers, earned and locked silhouettes, cost, progress and an obvious close control. |
| 2026-12-21 143556 | Management drawer with compact floor rows, income, status and contextual actions. Keep the objective visible around it. |
| 2026-12-21 143548 | Play HUD with icon-led side controls, cash and rate at a glance, a compact top-right objective and one primary action. Preserve the central view of the tower. |
| 2026-12-19 224306 | Escalating event hierarchy with a prominent warning, affected location, time and action. Reserve strong motion and contrast for urgent changes. |

Use bold rounded outlined lettering, raised buttons with pressed depth, charcoal edges and subtle blueprint, stud or plate textures. Draw recognizable crane, hard hat, beam, blueprint, tool and cash icons. Use yellow for construction, green for earnings and success, blue for management, orange for caution, red for danger and purple for special milestones. Give warnings a shape, words and location. Keep the [street reference](../pre-production/005-visual-reference.md) for the world. G1 selects the actual palette and artwork.

Show floor count and next milestone, available cash and sustainable income, next action with price, and the worst load ratio. Keep inspection, upgrade, design and blueprint controls contextual. Never show an unavailable purchase as actionable. Emergency actions remain reachable with menus open. Keep movement, safe insets and controller focus clear. Check desktop, narrow phone, landscape phone and controller. Require no clipped critical text, visible focus, 44 px minimum touch targets and 4.5:1 normal text contrast on the rendered backing. Repeat with muted audio and reduced motion.

## Studio visual acceptance

The seven owner-supplied images match the tracked Rivet R1 exports pixel for pixel. These files govern implementation. The four earlier inspiration images explain design intent. G1 approved the art direction only.

| Required comparison | What must be visible in Studio |
|---|---|
| [Desktop HUD](../visual-prototypes/055b/DesktopHUD.jpg) and [landscape HUD](../visual-prototypes/055b/WideHUD.jpg) | Red evacuation control at upper left, illustrated Floors, Rent and Inspect stack at left, milestone and progress upper right, prominent cash and recurring income lower left, raised yellow construction action bottom center, load lower right. Keep the tower visible. A single horizontal status bar fails. |
| [Desktop catalogue](../visual-prototypes/055b/DesktopMenu.jpg) and [landscape catalogue](../visual-prototypes/055b/WideMenu.jpg) | Blue illustrated header, obvious close control, checker plate, two rows of three illustrated cards, distinct selected and locked states, cost and preview action. |
| [Rent](../visual-prototypes/055b/DesktopRent.jpg) | Green header, right-side floor rows, operating state, individual earnings, interval and total. Preserve the cash counter. |
| [Overload](../visual-prototypes/055b/DesktopRisk.jpg) and [temporary relief](../visual-prototypes/055b/DesktopBrace.jpg) | Distinct red and amber alerts, named location, in-world target, striped load panel and contextual response. Show time left and expected risk after expiry when available. |

### Review procedure

1. At 055c1 rebuild the shared parts. At 055c2 compare each relevant part against all seven views. At 055d1 compare the assembled live HUD. At 055d2 compare integrated navigation, menu and emergency states. Use labeled Studio fixtures for later-phase content only. Keep live amounts, availability, timing, damage and targeting authoritative. Mockup text and rewards do not authorize new mechanics.
2. Capture the previous build and candidate from the same camera at gameplay distance. Pair each candidate with the corresponding R1 export at 1280 × 720 or 844 × 390 where possible. Record actual viewport, safe insets, camera, build, input and state. If sizes differ compare proportional bounds. Use the [portrait studies](../visual-prototypes/055b/README.md) for narrow phones. Keep thumb controls and evacuation clear.
3. Record pass or mismatch per view for placement and proportions, type size and outline, icon artwork, surface texture, border and shadow depth, color hierarchy, spacing and readability. Include pressed and focused comparisons for controls. Resolve mismatches or record explicit owner acceptance of each deviation. Palette, functional tests and mockups alone cannot pass visual review.
4. At 055c2, 055d1 and 055d2 present the matched Studio evidence to the owner. Record the reviewed revision, evidence links, decision and accepted deviations in development status. Missing runtime evidence is **Awaiting Studio**. Pending approval is **Blocked**. Rejection reopens the affected work. Do not advance on silence or reuse approval after a material visual change. Keep all existing functional, accessibility and later owner gates.

## Progression and feedback

Open on the assigned plot. Highlight the footprint, let the player confirm the cost, show the crane delivery and let the completed office visibly enter operation. Aim for first rent within a minute of starting construction. Show the real receipt above its source, animate the balance, play a short payment cue and celebrate first rent once. Group simultaneous receipts and bound voices. Explain earning intervals, operating requirements and per-floor contributions. Keep rent distinct from refunds, bonuses and salvage.

After each goal show the next investment and its effect on earnings, safety or design. Start with foundation, working office and three operating floors. Compare expansion with strengthening before a higher target. Test milestones at 5, 10, 15, 20 and 25 floors with a visible landmark goal. These are design targets. Approve costs, benefits and unlocks before changing access or balance. Preserve existing features and the 25-floor boundary. A loss should lead to a specific recovery objective and retain earned milestones.

## Interactive foreman tutorial

Foreman Hank is a working name. Design an approachable, experienced site supervisor near the construction office with a hard hat, reflective vest, boots, tool belt and readable silhouette. Match expressive portraits to waves, pointing, blueprint checks and concern. Keep dialogue short and practical. Provide Continue, Back, Skip, Replay, progress, adjustable text speed, instant reveal and optional camera hints. Use contextual highlights and let the player act between lines. A persistent objective survives closing dialogue. Target three to five minutes, measured separately from independent play.

| Lesson | Player action and completion evidence |
|---|---|
| 1 · Site tour | Approach the foreman, identify the assigned plot and accept the job. |
| 2 · Foundation | Confirm the footprint and price. Advance on a single committed foundation. |
| 3 · First business | Choose an office, read its cost and use the crane. Distinguish preview from purchase and introduce automatic construction. |
| 4 · Rent | Receive actual rent and locate the source, rate and payment interval in the financial view. |
| 5 · Build higher | Reach three operating floors with diminishing prompts. |
| 6 · Respect gravity | Select the weakest component and identify why demand approaches capacity. Highlight the load path and explain the solver's current warning in plain language. |
| 7 · Lasting rescue | In isolation diagnose overload, brace, reject a mismatched footing fix, complete a suitable lasting intervention and check the unbraced result after expiry. |
| 8 · Recovery | In a separate demonstration evacuate, inspect the first break, salvage once and restore the lost section. Identify what survived. |

Use real solver classifications and server receipts. Keep demonstration IDs, money, inventory, hazards and destruction separate from the player's plot. Compare real state before and after including legitimate concurrent earnings. Clean up on skip, death, disconnect and replay. Never force a paid mistake or an unavoidable loss. Support advance work, skipped lessons, reentry, returning-player advice and help on demand. Restore camera, focus and controls after every exit. Never hold a player in dialogue during danger.

Graduate with a single server-confirmed reward, a visible milestone and an independent goal. Track completed actions and reward receipts separately. Verify retries, replays and respawns in session. Cross-session persistence belongs to 056. Do not promise durable grants until rejoin tests pass.

## Acceptance record

At 055q record build, device, input, start state, actions, expected and actual outcomes, captures, regressions and residual risks. Use the [device budgets](../pre-production/008-device-budgets.md). At 055r obtain owner feedback on every row above. Separately let an unfamiliar player take the tutorial, then withdraw directed prompts and outside coaching. Allow ordinary gameplay warnings. Require another independent earning action, recognition of the actual warning and target, appropriate reinforcement and a next goal. Ask afterward what the percentage and expiry meant. Record their own explanation, actions and times from spawn and graduation. Exposure to a panel cannot prove comprehension. Record floors at ten minutes against the 10–15 tuning target. If a warning never occurs, leave that check open and use a repeatable disposable challenge without hints. Record missing evidence and rerun failed checks before parent acceptance.
