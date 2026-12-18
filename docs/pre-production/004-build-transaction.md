# 004 · Build transaction

One confirmed purchase creates one paid floor and one debit. A retry returns the original receipt even if the first reply was lost. Previewing or cancelling before submission changes nothing.

## Request

Generate one unique requestId per confirmed intent. Reuse it and the exact same values on timeout, reconnect or double submission. Here the owner of the [sample tower](003-tower-record.md) adds an office above f1. Prices are illustrative.

```json
{
  "requestId": "buy-002",
  "towerId": "tower-1",
  "grid": { "level": 2, "x": 2, "z": 3 },
  "use": "office",
  "support": { "sw": "column", "se": "column", "nw": "column", "ne": "column" },
  "finish": "glass",
  "expectedCost": 120,
  "riskAcknowledged": false
}
```

## Server decision order

1. Identify the caller from the server session. Validate field types and allowed keys. Reject client-supplied ownership, damage, floor IDs or balances. Check permission for the requested tower and plot before disclosing any receipt.
2. Serialize purchases against the same wallet and tower, including simultaneous submissions. Inside the protected operation recheck authorization and look up (caller user ID, requestId). Compare all request values by content, ignoring object key order. An identical match returns the stored result before any occupancy, risk or funds checks. Different content under that key returns REQUEST_CONFLICT. Neither path writes gameplay state.
3. For a new intent, validate integer levels 1–25, plot bounds, vacancy, use, supports and finish. Recalculate the price on the server. Require a matching expectedCost and sufficient cash. Warn about unsafe designs and allow an informed owner to proceed. Bind acknowledgment to the current server warning for that design and tower state. Changed terms require fresh confirmation and a new ID.
4. On rejection return a code and actionable message, such as OCCUPIED, PRICE_CHANGED, INSUFFICIENT_FUNDS or RISK_WARNING. Store terminal decisions for valid authorized requests so delayed retries cannot turn a rejection into a purchase. Leave cash, construction and blueprint untouched.
5. On success commit the debit, new stable builtFloors entry with empty damage, and receipt with original request values as one durable change. Preserve the blueprint. Only then publish the result and trigger construction visuals once. A failed commit leaves all three absent. If the outcome is uncertain, resolve the same key against authoritative storage before trying again.

Keep decisions across reconnects and collapse. Never treat a forgotten key as fresh while it can be retried. A success receipt records history. It cannot restore a lost floor or overwrite a newer balance.

## Worked retry

Start with f1, 200 cash and no receipts. Assume a valid placement, no warning and a server cost of 120. Drop the first reply and submit the sample again.

| Event | Result | Built floors | Cash | Total new debits |
| --- | --- | --- | --- | --- |
| First commit | COMMITTED, buy-002, f2, charged 120 | f1, f2 | 80 | 1 |
| Identical retry | Same receipt for f2 | f1, f2 | 80 | 1 |
| Same ID, different finish | REQUEST_CONFLICT | f1, f2 | 80 | 1 |
| New ID, same occupied cell | OCCUPIED | f1, f2 | 80 | 1 |

Finally remove f2 to simulate loss and retry buy-002. Expect the historical receipt, only f1 standing, 80 cash and one debit. Rebuilding requires a new paid intent.
