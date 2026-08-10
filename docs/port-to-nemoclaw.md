# Porting this skill pack to NemoClaw (hackathon runtime)

The hackathon requires solutions to run on the Dell Pro Max (GB10) **via
NemoClaw with local Nemotron inference**. This repo was designed so that the
port is mostly a copy-paste of markdown.

## What changes and what doesn't

| Layer | NanoClaw (rehearsal) | NemoClaw (event) |
|---|---|---|
| Skills | `SKILL.md` markdown | OpenClaw `SKILL.md` markdown — same YAML-frontmatter format |
| Model | Claude via Anthropic Agent SDK | Nemotron served locally (Ollama/vLLM) |
| Scheduling | NanoClaw scheduled jobs | OpenClaw cron jobs |
| Channel | Telegram/WhatsApp | OpenClaw channels (Telegram/Slack/Teams) |
| Sandbox | Docker containers | OpenShell-hardened containers |

The two skill files in `skills/` port nearly verbatim: copy each folder into
the OpenClaw workspace's skills directory on the GB10 and restart the agent,
or install via the paste-in-chat method in `prompts/teach-the-agent.md`.

## Re-tuning for Nemotron — plan for this

Local Nemotron is less forgiving than Claude at long agentic chains. Expect to:

1. **Make steps more explicit.** Where Claude infers, Nemotron needs
   numbered sub-steps. The skills are already written in numbered steps for
   this reason; tighten further if you see skipped steps.
2. **Shorten context.** If briefings degrade with large complaint sets, add
   an instruction to process complaints in batches of 50 and merge.
3. **Pin output formats.** If the output template drifts, add "reproduce
   this template exactly, filling only the {braces}".
4. **Test the rubric arithmetic.** Smaller models make arithmetic slips —
   the "show your work" requirement doubles as an error check. If needed,
   instruct the agent to compute scores via its shell tool (e.g. a one-line
   calculation) instead of in-head.

## Verification checklist before demo

- [ ] Skill triggers on the phrases judges will use
- [ ] Alert fires end-to-end: cron → API fetch → cluster → score → channel message
- [ ] Recall cross-reference visibly changes the outcome (find a vehicle where a
      cluster is suppressed because a recall exists — that's your proof of signal)
- [ ] "Why?" produces the rubric arithmetic and complaint evidence
- [ ] Agent survives an API timeout gracefully (unplug network mid-cycle once)

## Stretch: the orchestrated pattern

The brief's stretch goal — "new coverage is added by deploying another agent,
not rewriting the pipeline" — maps to one watcher skill instance per
make/model feeding a shared component clusterer. In OpenClaw, demo it by
dropping a third skill file in live and asking the orchestrator to pick it up.
