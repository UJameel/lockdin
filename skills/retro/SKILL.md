---
name: retro
description: "Run a structured retrospective after the hackathon. Captures what worked, what didn't, and what to do differently. Your future self will thank you."
---

# Retro

Structured retrospective after the hackathon. Captures learnings while they're fresh. Your future self (and your next hackathon team) will thank you.

## Trigger

Run after the hackathon is over, ideally within 24 hours while memories are fresh.

## Inputs

Read from vault:
- `03-planning/task-breakdown.md` — The original plan
- `04-build/progress-log.md` — What actually happened
- `04-build/decisions.md` — Decisions made under pressure
- `04-build/debug-notes.md` — Bugs and time sinks
- `05-pitch/sponsor-report.md` — Sponsor integration results

## Workflow

### Step 1: Guided Reflection

Ask these questions (adapt based on vault content):

1. **Overall:** How did it go? Did you win anything? How do you feel?
2. **Time:** Where did time go that you didn't expect? What took longer than planned?
3. **Scope:** Was the MVP scope right, or did you over/under-scope?
4. **Team:** How did the team dynamic work? (Or if solo: how was the energy/focus?)
5. **Sponsors:** Which integrations went smoothly? Which were painful?
6. **Demo:** How did the demo go? What landed? What fell flat?
7. **Surprise:** What caught you off guard?

### Step 2: Write Retrospective

Write to `vault-template/06-post/retro.md`:

```markdown
# Retrospective: {Hackathon Name}

**Date:** {date}
**Result:** {Prize won / placement / participation}
**Team:** {members}

## What Went Well
- {Specific thing that worked}
- {Specific thing that worked}
- {Specific thing that worked}

## What Didn't Go Well
- {Specific thing that didn't work — and why}
- {Specific thing that didn't work — and why}

## What To Do Differently Next Time
- {Specific, actionable change}
- {Specific, actionable change}
- {Specific, actionable change}

## Key Learnings

### Technical
- {What you learned about tools, languages, or architecture}

### Strategic
- {What you learned about hackathon strategy}
- {What you learned about idea selection, scoping, or pitching}

## Time Management Assessment
**Plan vs Reality:**
| Task | Planned | Actual | Notes |
|------|---------|--------|-------|
| {task} | {time} | {time} | {over/under/on time — why} |

**Overall:** {Were estimates accurate? Where did time leak?}

## Sponsor Integration Assessment
| Sponsor | Planned | Actual | Effort | Value |
|---------|---------|--------|--------|-------|
| {name} | {plan} | {result} | {Low/Med/High} | {Low/Med/High} |

**Best integration:** {which and why}
**Worst integration:** {which and why — what went wrong?}

## Demo Assessment
- What landed with judges:
- What fell flat:
- What you'd change about the pitch:

## For Next Time
- [ ] {Action item for next hackathon}
- [ ] {Action item for next hackathon}
- [ ] {Action item for next hackathon}
```

### Step 3: Summary

```
Retro complete.

Key takeaways:
1. {Most important learning}
2. {Most important learning}
3. {Most important learning}

Vault updated:
- 06-post/retro.md ✓

Next: Run `linkedin-writeup` to draft your hackathon post.
```

## Key Principles

- **Do it while it's fresh.** Memories fade fast. Run this within 24 hours.
- **Be honest.** The retro is for learning, not ego. Capture what actually happened.
- **Be specific.** "Time management was bad" is useless. "API integration took 3 hours instead of 1 because the SDK docs were wrong" is useful.
- **Action items matter.** The retro is wasted if it doesn't produce specific changes for next time.

## Next Skill

→ `linkedin-writeup` — Draft a LinkedIn post about the experience.
