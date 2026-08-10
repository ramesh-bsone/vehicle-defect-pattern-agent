# NHTSA Defect Watch — a no-code agentic skill pack for NanoClaw

An agent that reads U.S. vehicle complaint data (NHTSA), clusters emerging defect patterns by component, cross-references open recalls, scores severity with an explainable rubric, and alerts you on a schedule — **without you writing a single line of application code**.

Built for the NVIDIA × Dell × NTT DATA *Product Industry Solutions AI Hackathon* — **Challenge 2: Vehicle Defect Pattern Agent** — but useful to anyone who wants a worked example of markdown-instructed agents.

## How it works

This repo is a **skill pack**, not a fork. It layers onto a stock [NanoClaw](https://github.com/nanocoai/nanoclaw) install:

```
你 (plain English)  ──►  NanoClaw agent  ──►  NHTSA public API
        ▲                     │
        └── Telegram/WhatsApp ◄┘   briefings + threshold alerts
```

- **Skills are markdown.** The agent's entire behavior lives in two `SKILL.md` files you can read, audit, and edit in English.
- **The data source is free.** NHTSA's API needs no key: complaints and recalls by make/model/year, updated continuously.
- **The agent does the plumbing.** Fetching, clustering, scoring, scheduling — all executed by the agent from natural-language instructions.

## Prerequisites

- macOS or Linux (Windows via **WSL2**)
- Docker Desktop (macOS/Windows) or Docker Engine (Linux)
- An Anthropic account/API credential (NanoClaw runs on the Claude Agent SDK; no GPU needed)
- Git

## Quickstart (one command)

```bash
git clone https://github.com/YOUR-USERNAME/nhtsa-defect-watch.git
cd nhtsa-defect-watch
bash bootstrap.sh
```

`bootstrap.sh` checks for git/Docker, clones the **official** NanoClaw repo (to `~/nanoclaw-v2`, or pass a custom path), runs NanoClaw's interactive setup wizard (credentials, agent container, first channel), then installs this skill pack. Pick **Telegram** as your channel when the wizard asks — the alerting skill assumes a chat channel exists.

<details>
<summary>Manual install (if you already have NanoClaw, or prefer to see each step)</summary>

**1. Install NanoClaw:**

```bash
git clone https://github.com/nanocoai/nanoclaw.git nanoclaw-v2
cd nanoclaw-v2
bash nanoclaw.sh        # guided wizard: credentials, container, first channel
```

**2. Install this skill pack:**

```bash
bash install.sh ~/nanoclaw-v2    # copies skills into your NanoClaw checkout
```

If you'd rather not run any script, it's four `cp` commands — see `install.sh`. You can also simply paste the contents of `prompts/teach-the-agent.md` to your agent in chat; the skills install themselves.

</details>

**Use it.** Message your agent (default trigger `@Andy`):

```
@Andy run the emerging issues briefing for Honda CR-V 2023
@Andy start the defect watch for Toyota Camry 2024, Honda CR-V 2023, Ford F-150 2023 — daily at 8am
@Andy why did you rate the brake issue High?
```

## What's in the box

| Path | What it is |
|---|---|
| `skills/nhtsa-emerging-issues/SKILL.md` | **Goal 1** — on-demand "Top Emerging Issues" briefing for a make/model/year |
| `skills/nhtsa-defect-watch/SKILL.md` | **Goal 2** — scheduled trend watch: complaint spikes with no open recall, explainable severity scoring, channel alerts |
| `prompts/teach-the-agent.md` | Paste-able chat messages that teach a fresh agent everything, no file copying needed |
| `docs/port-to-nemoclaw.md` | How to move this onto the hackathon's required stack (GB10 + NemoClaw + local Nemotron) |
| `docs/severity-rubric.md` | The scoring rubric as a standalone, judge-auditable document |
| `bootstrap.sh` | One-command setup: installs NanoClaw (from its official repo) + this skill pack |
| `install.sh` | Copies just the skills into an existing NanoClaw checkout |

## The judges' criteria, mapped

- *"Does the agent reason across multiple complaints rather than surfacing a single record?"* → the emerging-issues skill mandates clustering by component and forbids single-record findings.
- *"Is the severity logic explainable, not a black box?"* → the rubric is literally a markdown table; the skill requires every alert to show its arithmetic.
- *"Does the recall cross-reference genuinely add signal?"* → the watch skill only fires on complaint spikes **without** a matching open recall, and must cite the recall query it ran.

## Porting to the hackathon stack

The skills are plain markdown and port nearly verbatim to OpenClaw `SKILL.md` format running under NemoClaw with local Nemotron on the Dell Pro Max (GB10). See `docs/port-to-nemoclaw.md`. Budget time to re-tune wording against Nemotron — smaller local models need more explicit step-by-step instructions than Claude.

## Disclaimer

Complaint data is consumer-reported and unverified; this tool surfaces *patterns for human review*, not safety determinations. Not affiliated with NHTSA, NVIDIA, Dell, NTT DATA, or the NanoClaw project.

## License

MIT — see [LICENSE](LICENSE).
