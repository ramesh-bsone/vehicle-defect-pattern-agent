# Teach-the-agent prompts (no file copying required)

If you'd rather not run `install.sh`, you can install everything by chatting.
Paste these messages to your NanoClaw agent (default trigger `@Andy`), one at
a time, replacing `@Andy` with your trigger word.

## Message 1 — install the briefing skill

> @Andy I'm going to give you a skill definition. Save it as a skill named
> `nhtsa-emerging-issues` and use it whenever I ask for an emerging issues
> briefing for a vehicle. Here it is:
>
> *(paste the full contents of `skills/nhtsa-emerging-issues/SKILL.md`)*

## Message 2 — install the watch skill

> @Andy Second skill. Save it as `nhtsa-defect-watch` and use it whenever I
> ask to start, stop, or modify a defect watch:
>
> *(paste the full contents of `skills/nhtsa-defect-watch/SKILL.md`)*

## Message 3 — smoke test (Goal 1)

> @Andy run the emerging issues briefing for Honda CR-V 2023

You should get a briefing with numbered issues, complaint counts, and quotes.
If the format drifts, say what to fix in plain English — e.g. *"keep it under
400 words and always show complaint counts per issue"*.

## Message 4 — start the watch (Goal 2)

> @Andy start the defect watch for Honda CR-V 2023 and Toyota Camry 2024,
> daily at 8am, alert threshold High

## Message 5 — verify explainability (judges' criterion)

> @Andy why did you rate the top issue at that severity? Show the rubric
> arithmetic and the complaints behind it.

## Useful follow-ups

> @Andy add Ford F-150 2023 to the watch
> @Andy change the alert threshold to Medium
> @Andy run the watch now and show me everything, even below threshold
> @Andy pause the defect watch
