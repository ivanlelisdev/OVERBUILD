# 053b · Production footprint integration

1. **053b.1** Clear the 37.4 foundation envelope with a working production crane and preserve delivery alignment.
2. **053b.2** Integrate the 34.8 frame, foundation, placement and both finishes at unchanged story pitch. Check access, cameras and crane payload.
3. **053b.3** Validate grounded contacts and collector routing, balance, support loss, destruction and recovery with the new geometry before promoting the place.

## 053b.1 · Passed in solo Studio

Open [the playable checkpoint](../../../studio/053b1-crane.rbxlx). The pad center moves from −16 to −23 relative to the deck along X. The mast, seat, cab and upper stay head follow. The six stays reconnect to the original cleats. The counterweight assembly narrows to two thirds and moves one stud west to clear the pivot. The jib, rail, hoist and scripts are unchanged. This is visual crane geometry. Counterweight physics are not simulated.

| Original | Revised |
|---|---|
| ![Crane](Before.jpg) | ![Crane](After.jpg) |
| ![Stays](BeforeHead.jpg) | ![Stays](AfterHead.jpg) |

Matched cameras at (−43,40,16) toward (−43,26,−40) and (−52,42,−7) toward (−52,43,−40). The yellow mast joins the pivot below the jib. The gray weights clear the cab. [Player and pad](Pad.jpg) and [gameplay delivery](Delivery.jpg).

Start solo on plot 1. Run [022](../../../tests/022-foundation.client.luau) on Client. Both places gave one foundation, one debit and 720 cash after retries. Run [053b1](../../../tests/053b1-crane.client.luau) on the revised place. Expected and observed a 0.8 stud gap to the proposed slab edge, seat centered on mast and six attached stays. The test uses Foundation.Base.Slab and checks that each lower endpoint sits inside the cleat vertically. Initial checks assumed a direct child and a flush top face. Inspection showed endpoints at Y 40.30 inside the cleats.

Tap Preview. Expected pulley over payload, centered seating and free cancellation. During 211 samples X and Z differed by less than 0.001 studs. Seated slab and preview header positions matched within 0.001 studs. Cancel restored Idle with 720 cash. This uses the current narrow payload. Wide loads, collision margins during shifts, multiplayer and structural behavior remain unverified.
