**Simulation contract • v1 • OVERBUILD / Build Until It Breaks**

The player must be able to point to the first weak support, predict what another floor will do, intervene and explain the outcome afterward. Compare two towers of identical height and mass. Changing the load position alone must be capable of changing which tower survives.

**Status** • Proposed game rules for phases 032–050 and later extensions. The repository checkpoint is 027. All numerical constants below are tunable game values. This is a stylized game model with no real construction or safety application.

## 1 · What players see

Preview the most stressed support with its floor, side, load before and after, cause and one affordable corrective action. Example — “Floor 3 · East supports rise from 83% to 125%. Shift the generator inward or reinforce the east bay.” Provide Cancel, Inspect, Reinforce and Build Anyway. Show a free correction if cash is low. Estimates assume current weather and display the assumptions.

Quick Build and Architect Mode use the same calculation. Manual owners can confirm danger after seeing it. Automation pauses at overload or lost support. Reject unauthorized edits, invalid geometry, stale quotes and insufficient funds. Never block a legal manual experiment merely for being dangerous. A disconnected preview explicitly says “Will fall on placement.” No surprise grace period after the final load path is removed.

## 2 · Source records and authority

Follow [the glossary](https://github.com/ivanlelisdev/OVERBUILD/blob/HEAD/docs/pre-production/001-gameplay-glossary.md) and [the tower record](https://github.com/ivanlelisdev/OVERBUILD/blob/HEAD/docs/pre-production/003-tower-record.md). Preserve towerId, floor keys, grid, use, finish, corner sockets and saved design. Add a versioned component table keyed by stable ID with material, original quality, health, damage state and connection IDs. Adjacent cells referencing the same physical column share one ID and one capacity.

The server owns built components, prices, damage and break events. A blueprint contains design intent only. Map legacy intact components to quality 1 and health 1. Migrate legacy damaged flags with a documented fixture before enabling saves. Keep missing supports missing. A cosmetic swap must leave the solver input hash unchanged.

Each accepted edit increments the tower revision. Quote against a read-only copy. On confirmation recheck ownership, plot, revision, resources and request ID. Requote changed risk. Apply geometry, debit and receipt together once. A cancelled preview cannot affect health or income. Tie hazards to a server event ID and simulation tick.

## 3 · Starter values for a 25-floor test

Use weight units (WU), grid cells and simulated seconds. Use equal gravity on Earth. A one-cell floor includes slab, routine posts and equipment in the listed mass. Do not count the same column a second time. Apply the material multiplier only to the six-WU frame portion.

| Use | Base WU | Gameplay tradeoff |
| - | - | - |
| Office | 10 | Predictable rent and baseline load |
| Residential | 12 | Occupancy for retail. Tenants do not shift mass each tick |
| Retail | 14 | Demand-dependent income |
| Generator | 24 | Its movable 18 WU equipment can bias one side |
| Structural | 16 | Adds 25% capacity to the support group immediately below, once per group |

| Frame or support | Frame multiplier | Rated WU per post | Damage multiplier | Readable response |
| - | - | - | - | - |
| Concrete | 1.00 | 32 | 1.00 | Hairline crack spreads, dry pops |
| Steel | 0.85 | 55 | 0.80 | Bowing flange, low groan |
| Reinforced concrete | 1.15 | 80 | 0.70 | Slower spalling, deeper impacts |

Starter footing sockets carry 32 WU each. Upgrading the footing raises each to 90. It cannot strengthen a weak post above it. Four starter posts carry 128 WU when centered. Ten offices use 78.1%, eleven use 85.9%, thirteen use 101.6%. A structural floor adds real load. Show the net effect before purchase. Tune against the phase 007 ten-minute economy fixture. Never force premium spending to escape a stall.

Capacity = rating × quality × (0.40 + 0.60 × health) × reinforcement. Health ranges from 0 to 1. Broken parts have zero capacity. A temporary brace adds 0.30 to the reinforcement factor for 20 seconds. Cap combined factor at 1.55 and show expiry in the forecast. Reinforcement applies to the selected valid group only.

Preserve phase 026's existing six-cash precision reward. A missed drop remains free to retry. Standard and automated placement use quality 1.00. Suggested opt-in variant after balancing — precise work gives 1.03, explicitly accepted off-center workmanship gives 0.95. Show both effects before commitment. Default all legacy placements to 1.00. Never silently penalize touch users. Repair restores health. Rework corrects quality.

## 4 · Load paths and balance

**Graph.** Represent each rigid bay as a load collector with discrete contact sockets. Collectors sharing a rigid floor joint form one group at that level. Connect downward through intact aligned posts to the next group, ending at footing sockets. Braces modify existing edges. Decorative surfaces, cables and neighboring skybridges never create accidental support. Reject cyclic vertical routing. Identify grounded paths from the bottom up, then transfer loads from roof to ground.

**Mass.** For weight samples w at positions x,z, total W = Σw. The centroid is (Σwx/W, Σwz/W). Include incoming upper reactions at their contact coordinates. Each local mass enters the graph exactly once. An empty group produces no reactions. Use local grid coordinates to avoid large-world precision loss.

**Four corners.** Normalize the centroid within the rectangular contact bounds to u and v. For a supported point the SW, SE, NW, NE shares are (1−u)(1−v), u(1−v), (1−u)v and uv. Multiply each by W. Reactions are demand. Never clip them to capacity or redistribute excess to make a weak tower look safe.

**Other layouts.** Form the convex hull of grounded contacts. For a point inside, enumerate non-collinear contact triangles containing it and compute barycentric shares. Average the feasible solutions with equal weight, treating absent contacts as zero. Sort by stable IDs. Use this reference rule for small groups only. For large groups cache a bounded subdivision and compare against reference fixtures before raising the cap. Two contacts carry only a point on their segment by linear interpolation. A lone contact carries only an exactly centered point. Such layouts have zero lateral margin. Unsupported spans require a connected rigid collector.

**Tipping.** Move the effective centroid by external moment divided by W along the push. Outside the hull, project onto the closest boundary for compressive reactions and track residual moment W × outside distance separately. Apply that residual to the edge group. Use a provisional resisting moment of 0.10 × sum of active edge capacities in WU-cells. Include the ratio of residual to resistance in the edge utilization. Zero resistance with a positive residual means immediate loss of balance. A closed path with no grounded exit detaches. No negative post reactions.

**Verification.** Reactions must sum to W within 0.001 WU or 0.01%, whichever is larger. Check both first moments including residual. On invalid or nonfinite results, keep the last verified state, pause new damage and log the fixture. Never destroy a tower on a math error.

## 5 · Worked comparison

Four supports at (0,0), (1,0), (0,1), (1,1), each rated 30 WU in this isolated fixture. Each starts intact. Total mass is 100 WU.

| Case | West posts, each | East posts, each | Result |
| - | - | - | - |
| Centered at (0.5, 0.5) | 25 | 25 | 83.3% on each. Caution, no damage |
| Shifted to (0.75, 0.5) | 12.5 | 37.5 | East reaches 125%. Damage begins |
| Same offset with east brace | 12.5 | 37.5 | 39 capacity each. 96.2% and damage stops if undamaged |
| Return load to center | 25 | 25 | Existing damage remains. Recompute actual capacity |

Both towers weigh 100. In the second case the structure fails locally even though its nominal combined rating is 120. This fixture must run before art, sound or debris can qualify the simulation.

## 6 · Damage, deformation and failure

Run a fixed 0.2-second server step for active hazards or affected towers. Recompute after edits. Healthy idle towers sleep. Peak utilization r is the larger of demand/capacity and the applicable tipping ratio. Mark disconnected groups separately. Stability uses the worst live condition and path status. Avoid a single average that can hide a failing post.

| Condition | Feedback | Rule |
| - | - | - |
| Below 80% | Stable | No passive wear |
| 80% to below 95% | Caution marker | Show weakest location |
| 95% through 100% | Critical stripe and strained joint | No overload damage yet |
| Above 100% | Local pulse, crack and countdown estimate | Integrate damage |
| No grounded path or zero health | Break marker and impact | Remove support and propagate |

For r above 1, health loss per second = min(1, 0.20 × (r−1) × material damage multiplier). Multiply by the fixed step, clamp health to zero and recalculate capacity on the next step. At 125% concrete loses 0.01 health on the first step. Subsequent weakening accelerates loss. Forecast via the same fixed steps with no further edits, capped at 60 seconds. Show “over one minute” when applicable. Never display an exact guaranteed failure time.

Show cracks below 0.80 health, severe damage below 0.45 and near failure below 0.20. Strain and tilt follow the overloaded side or outward moment. Cap cosmetic deflection at 3° until break. Anchor the affected segment at its weak joint. Use a smaller camera response for reduced motion. Returning below capacity stops wear without healing. Reduce warning chatter by requiring a 3 percentage point retreat to clear a warning. Damage still follows the exact threshold.

**Order per step**

1. Apply accepted emergency actions and expired modifiers. Capture an immutable pre-break design and paid component IDs.

2. Rebuild dirty connections. Resolve current loads and hazards. Compute all health changes from the same snapshot.

3. Apply simultaneous breaks in stable ID order. Recheck grounding. Mark detached groups once, remove their operating income and recompute surviving loads before the next damage step.

4. Preserve the initiating event, first failed IDs and contributing conditions. Replicate updated outcomes, issue one salvage entitlement per paid loss and stop duplicate processing.

5. Bound work per tick. Queue unresolved groups, freeze their economy and damage clock until resolved, and never advance the same simulated interval twice.

A surviving neighbor can absorb load, exceed capacity and later fail. A redundant post may break with no further damage. Either outcome is valid when derived from the graph.

## 7 · Hazards and interventions

Use repeatable event curves with recorded direction, amplitude, duration and seed. First test a fixed eastward push. At each cut, wind moment sums exposed face area × gust intensity × height above the cut × exposure. Earthquake moment sums mass × signed lateral acceleration × height above the cut. A cut receives each external moment once. Pass vertical gravity reactions separately so upper wind effects are not counted twice. For the slice, evaluate lateral effects per cut against the gravity-only solution and use the resulting local reactions for damage.

A lateral brace reduces its group's wind coefficient. A foundation damper reduces quake acceleration. Start with a 30% reduction each and verify matching hazards. Forecast wind and quake effects before the event. First-session safety suppresses scheduled destructive weather. Manual overload remains possible after confirmation. Later, a power outage disables active stabilizers only after backup reserves expire. Give an advance warning and identify the backup action.

| Intervention | Immediate effect | Limit |
| - | - | - |
| Move or remove heavy equipment | Recalculate demand and moments | Apply only to owned, connected equipment |
| Add a brace | Raise capacity at selected sockets | Cannot resurrect broken parts |
| Repair | Restore a connected damaged component | Charge materials once, recheck at completion |
| Evacuate | Move avatars to a safe spawn | No inventory loss or structural healing |
| Request assistance | Authorize a limited repair job | No general demolition permission |

### Lasting intervention and recoverability · V3 requirements

These requirements govern [055g–055j](development-bible-v3.md) and the isolated tutorial. Keep the current solver, damage law, quality, reinforcement cap and break rules until an authorized change passes comparison tests. Owner reports that overload feels terminal are a reason to investigate. They do not establish a faulty equation.

**Diagnose first.** Name the governing floor, side, component and cause. Show demand, available capacity and utilization together. At 100% demand equals capacity. Distinguish a missing path from a finite overload. Show existing damage, time remaining on temporary measures and the predicted worst location after each intervention. Never present a forecast as a guaranteed failure time.

**Compare real options.** Run the same authoritative solver on a copy of the current revision, including added weight, demand transfer, moments, all active effects and their expiry. Show current, immediate and post-expiry results, price, duration, work time and any remaining overload. Reject stale quotes and recheck ownership, connection, resources and current damage at commitment and completion. Cancel without charge before commitment. Retry must produce one charge and one physical change. Block repeated stacking beyond the approved cap.

| Option | What to verify |
|---|---|
| Emergency brace | Local temporary relief for 20 seconds under section 3. Show the original risk returning unless other work changed it. Never repair health by waiting. |
| Permanent column reinforcement or material replacement | Change only the eligible members and recompute the whole path. A stronger member may move the bottleneck. |
| Structural floor | State the supported level, added self-weight and net effect. Do not promise a benefit to unrelated posts. |
| Footing upgrade | Increase eligible base capacity only. Warn before spending if the governing upper bay remains overloaded. |
| Repair or replacement | Repair eligible connected damage under the existing rules. A missing member requires an explicit replacement and a verified connection. |
| Reduce or redistribute load | Preview removal, equipment moves or layout changes only where supported. Include costs, displaced demand and lost rent. |

Evaluate these candidates during the audit. Implement the targeted lasting remedies required by V3. Hide unsupported actions. A permanent intervention survives brace expiry and subsequent solves until altered, damaged or removed. It is recorded against stable component IDs separately from temporary effects and cosmetic finish. Preserve original design intent and account for paid cost once. Verify durable reload separately at 056.

**Rescue window.** For a designated recoverable starter case, provide at least one affordable path that a player can complete before the next irreversible loss. Measure warning lead, selection time, construction time and remaining margin under continuing wear. A successful rescue requires a connected tower, no remaining overload anywhere under the tested load after all temporary relief ends and no continuing overload wear. Check the unbraced result for a further 20 simulated seconds. A weaker component may still require repair.

When rescue is physically impossible, explain why, offer evacuation, identify the first break and direct the player to salvage and selective rebuild. Preserve surviving operations, design knowledge and earned milestones. Do not reset the whole property, pause live damage to guarantee success or generate free replacement capacity. Keep practice failures in isolated fixtures.

## 8 · Destruction presentation and recovery

| Observed cause | Result and presentation |
| - | - |
| Single unsupported bay | Drop that bay. A neighboring grounded bay keeps operating |
| Stacked floor failures | Show sequential slab drops only for actual successive failures |
| Lateral edge failure | Rotate a detached segment around the failing edge toward the recorded moment |
| Midsection break | Detach the unsupported upper component. Keep the grounded lower tower |
| Loss of every base path | Shut down all affected rent. Show full collapse and clear occupancy |
| Bridge endpoint failure | Disconnect the bridge. Never propagate damage into another property |

Use server-authored break groups and client-side bounded fragments. Keep cosmetic debris non-damaging. Favor recognizable slabs and a short dust plume over hundreds of loose pieces. Do not bake a universal fall direction into the animation. Detached visual impacts cannot trigger unmodeled damage. Future impact transfer requires an independent test phase.

Each event carries tower ID, revision, event ID, tick, group IDs, first failure, cause, pivot, direction and FX seed. Clients deduplicate events, request a fresh state on gaps and apply a current snapshot on late join. A replay consumes recorded events without issuing economy or damage commands.

**Audible causality.** Trigger local tension on threshold crossings, short material cracks on health bands, a distinct break at the failed joint, then impacts and a settling tail. Reserve priority for the owner's emergency and the first failure. Distant observers hear a reduced mix. Show matching markers, captions and a direction indicator. Respect muted music, effects and reduced-motion preferences. See the Development Bible audio chapter for production tasks.

Compute insured loss only after salvage. Cap total recovery at eligible paid cost. Repeated reports, reconnects, replay and undo must never duplicate refunds. Show the first failed support, contributing factors and one corrective rebuild preview. Keep the old design until a replacement is explicitly saved. Preserve research and unfinished repairs. Suspend deterioration while offline.

## 9 · Required evidence

Run pure solver fixtures before Studio scenes. Log fixture version, seed, before/after load, first failure ID, tick, surviving components, rent delta and receipts. Save a short clip for presentation tests, plus client results for replication tests. All tests below are planned.

| Test | Action | Pass condition |
| - | - | - |
| T01 | Stack 25 centered offices on 80 WU posts and 90 WU feet | Base demand 62.5 per post. No overload |
| T02 | Keep posts, replace feet with 32 WU starter sockets | Base fails first under sustained load |
| T03 | Run the 100 WU worked example | All three reaction pairs and first damage step match |
| T04 | Remove one corner from a lightly loaded centered square | Two diagonal contacts can carry the center. No scripted total collapse |
| T05 | Remove the final support | Detached income stops once. Adjacent plot unchanged |
| T06 | Move equipment outside the hull, then counterbalance | Residual moment decreases and the vulnerable edge changes predictably |
| T07 | Compare identical gusts with and without lateral bracing | Braced peak demand decreases |
| T08 | Repeat a quake with dampers enabled | Foundation demand drops for the same seed |
| T09 | Brace early, then repeat after severe damage | Early rescue works. Late rescue uses actual remaining capacity |
| T10 | Break one shared support | Remaining reactions conserve weight. No duplicated mass |
| T11 | Sever an upper bay with a separately supported neighbor | Only disconnected geometry and income disappear |
| T12 | Reload after salvage, retry the claim, then rebuild | One recovery credit and one paid rebuild |
| T13 | Replay a break with two clients and a late joiner | Same failed IDs and survivors. Replay pays nothing |
| T14 | Mute audio and enable reduced motion | A tester still identifies cause, side and response |
| T15 | Swap finishes and compare a standard versus precise placement | Appearance has no effect. Only enabled quality rules affect strength |
| T16 | Run fixed inputs at different render rates | Matching break tick and component IDs |
| T17 | Fit a wide upper platform over a narrow base | Centered gravity can pass. Offset or gust exposes the smaller margin |
| T18 | Time a four-player collapse and repeated resets | Meet phase 008 budgets and recover steady memory. No leaked emitters |
| T19 | Compare matched column and footing overloads, wrong-target upgrade, temporary brace and lasting fix | Quote and actual result agree for identical inputs. Wrong target leaves the bottleneck visible. Both valid rescues meet the rescue window after expiry. |
| T20 | Repeat with severe damage, stale revision, foreign actor, insufficient funds and duplicate requests | No invalid mutation or duplicate debit. Late loss preserves survivors and the T12 recovery path. |
| T21 | Compare pre-work, in-progress, completed and removed reinforcement on the same sockets | Geometry and warnings follow committed state. Temporary visuals expire, lasting work remains and cosmetic changes leave solver inputs unchanged. |

## 10 · Scale and release gate

Use [phase 008 device budgets](https://github.com/ivanlelisdev/OVERBUILD/blob/HEAD/docs/pre-production/008-device-budgets.md) and matched empty-scene controls. Profile solver time separately from geometry, audio voices, memory and network. Recheck at 25, 100, 250, 500, 750 and 1,000 floors. Cache static reactions, update affected paths and aggregate distant cosmetics. Never change server damage results according to camera distance. Keep the last passing cap if a higher tier fails.

The proof of the mechanic is a blind playtest. A first-time builder must locate one endangered support, change the outcome through an intervention and explain a later failure using the report. Record the attempt even when it fails. No Studio or device tests were performed in preparing this specification.
