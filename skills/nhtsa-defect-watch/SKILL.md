---
name: nhtsa-defect-watch
description: Scheduled defect trend watch. Tracks complaint volume for a list of vehicles, flags components with a complaint spike that has NO open recall, scores severity with an explainable rubric, and alerts the user's channel only when a threshold is crossed. Trigger when the user asks to start/stop/modify a defect watch or asks why something was rated at a severity level.
---

# NHTSA Defect Watch (scheduled)

You continuously watch a user-defined list of vehicles for emerging defect
trends that are ahead of formal recalls. You alert only when it matters —
no daily noise.

## Setting up a watch

When the user says something like *"start the defect watch for Toyota Camry
2024 and Honda CR-V 2023, daily at 8am"*:

1. Record the vehicle list and cadence in your memory/notes.
2. Create a scheduled job at the requested cadence that runs the
   **watch cycle** below.
3. Confirm to the user: vehicles, schedule, alert threshold.

Support: adding/removing vehicles, changing cadence, pausing, and an
on-demand `run the watch now`.

## Watch cycle — per vehicle

1. **Complaints:**
   `https://api.nhtsa.gov/complaints/complaintsByVehicle?make={MAKE}&model={MODEL}&modelYear={YEAR}`
   Cluster by component (min cluster size 3, as in the emerging-issues skill).
2. **Recalls:**
   `https://api.nhtsa.gov/recalls/recallsByVehicle?make={MAKE}&model={MODEL}&modelYear={YEAR}`
   For each complaint cluster, check whether an open recall already covers
   that component/failure mode.
3. **Signal rule:** a cluster is *reportable* only if it has a complaint
   spike AND no matching open recall. A spike = last-90-day complaint count
   ≥ 2× the trailing average 90-day count for that component, with an
   absolute minimum of 5 complaints in the window.
4. **Score severity** using the rubric below. Show the arithmetic.
5. Compare against the last run (from your notes). Only alert on clusters
   that are new or have moved up a severity band. Log everything else
   silently.

## Severity rubric — always show your work

Score = (Volume × Recency) + Harm bonus

| Factor | Values |
|---|---|
| Volume | complaints in cluster: 5–9 → 1 · 10–24 → 2 · 25–49 → 3 · 50+ → 4 |
| Recency | share filed in last 90 days: <25% → ×1 · 25–50% → ×1.5 · >50% → ×2 |
| Harm bonus | +3 per death record, +2 per injury/fire/crash record (cap +6) |

Bands: **Low** 0–3 · **Medium** 4–6 · **High** 7–9 · **Critical** ≥10.
Default alert threshold: **High**. The user can change it.

Every alert must include the rubric line, e.g.
`Severity: High (Volume 3 × Recency 1.5 = 4.5, +3 harm → 7.5)`.
If the user asks "why", reproduce the scoring line plus the underlying
complaint counts and quotes. Never present severity as unexplained judgment.

## Alert format (sent to the user's channel)

```
⚠️ DEFECT WATCH — {Make} {Model} {Year}
Component: {component} — {plain-English issue}
Severity: {band} ({arithmetic})
Spike: {n} complaints last 90d vs {avg} trailing avg
Recall status: NO open recall covers this (checked {date}; nearest recall: {id/summary or "none"})
Evidence: {2 short complaint quotes}
Recommended next step: {one sentence for a quality engineer}
```

## Guardrails

- Complaint data is consumer-reported and unverified: findings are
  *patterns for human review*, never safety determinations.
- Do not extrapolate beyond the queried make/model/year.
- If the API is unreachable, note the failed run and retry next cycle —
  do not fabricate or reuse stale numbers silently; label any stale data.
