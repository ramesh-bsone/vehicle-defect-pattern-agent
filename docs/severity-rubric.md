# Severity rubric (judge-auditable)

Every alert's severity is computed as:

**Score = (Volume × Recency) + Harm bonus**

| Factor | Definition | Values |
|---|---|---|
| Volume | complaints in the cluster | 5–9 → 1 · 10–24 → 2 · 25–49 → 3 · 50+ → 4 |
| Recency | share of cluster filed in last 90 days | <25% → ×1 · 25–50% → ×1.5 · >50% → ×2 |
| Harm bonus | flagged records in cluster | +3 per death, +2 per injury/fire/crash (capped at +6) |

**Bands:** Low 0–3 · Medium 4–6 · High 7–9 · Critical ≥10

**Spike precondition (before scoring at all):** last-90-day complaint count ≥ 2×
the trailing 90-day average for that component, minimum 5 complaints in the
window, and **no open recall** covering the component/failure mode.

## Worked example

Cluster: 27 brake complaints, 16 filed in last 90 days (59%), 1 crash record.

- Volume: 27 → 3
- Recency: 59% → ×2
- Harm: 1 crash → +2

Score = 3 × 2 + 2 = **8 → High** → alert fires (default threshold High).

## Why this design

- Every input is countable from the raw API response — no hidden judgment.
- Recency is multiplicative so a stale pile of old complaints can't outrank a
  fresh spike.
- Harm is additive and capped so a single tragic record raises urgency but
  can't drown the trend logic.
- The agent must print the arithmetic line in every alert, making the rubric
  self-auditing.
