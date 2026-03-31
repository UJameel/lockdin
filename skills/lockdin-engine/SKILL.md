---
name: lockdin-engine
description: "The orchestrator. Chains all 6 hackathon phases with approval gates. Start here — it runs everything in order. Or jump to any phase you need."
---

# Lockdin Engine

The orchestrator that chains all 6 phases of the hackathon workflow. Start here and it guides you through everything, or jump to any phase directly.

## Quick Start

```
"Run lockdin-engine"
```

Or jump to a specific phase:
```
"Run lockdin-engine from phase 4"
```

## The 6 Phases

```
Phase 1: Intel      → hackathon-ingest → sponsor-research → team-profile
Phase 2: Strategy   → idea-engine → scope-cutter
Phase 3: Planning   → task-splitter → setup-checklist
Phase 4: Build      → build-coach (+ GSD)
Phase 5: Pitch      → pitch-writer → demo-script → sponsor-report
Phase 6: Post       → readme-gen → retro → linkedin-writeup
```

## Workflow

### Step 0: Initialise

Check if an Obsidian vault exists:

> Do you already have an Obsidian vault set up for this hackathon, or should we start fresh?

If starting fresh:
1. Copy `vault-template/` to a new directory for this hackathon
2. Open it in Obsidian

If existing vault:
1. Confirm the vault path
2. Check which phases have already been completed (look for filled-in vault files)

### Step 1: Determine Starting Phase

Ask:

> Which phase are you starting from?
>
> 1. **Intel** — I have a hackathon brief to parse (start here if new)
> 2. **Strategy** — Brief is parsed, I need help with ideas
> 3. **Planning** — Idea is chosen, I need to plan the build
> 4. **Build** — Plan is ready, I'm coding now
> 5. **Pitch** — Build is done, I need the pitch
> 6. **Post** — Hackathon is over, I need README/retro/LinkedIn

Default to Phase 1 if no preference.

### Phase 1: Intel Gathering

Run sequentially:

**1. hackathon-ingest**
- Parse the hackathon brief
- Output: `00-brief/` filled with structured data

After completion:
```
Phase 1.1 complete: Brief parsed ✓
Continuing to sponsor research...
```

**2. sponsor-research**
- Research each sponsor's tools, MCPs, and SDKs
- Output: `01-sponsors/` filled with research and playbook

After completion:
```
Phase 1.2 complete: Sponsors researched ✓
Continuing to team profile...
```

**3. team-profile**
- Capture team capabilities
- Output: Team capability matrix

After completion:
```
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
Phase 1: Intel ✓ COMPLETE
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

Summary:
- Hackathon: {name} | {format} | {duration}
- Sponsors: {count} researched
- Pre-built MCPs/skills: {count} found
- Team: {size}

Ready for Phase 2: Strategy?
> Continue / Pause here
```

### Phase 2: Strategy

**4. idea-engine**
- Generate or validate project ideas
- Output: `02-strategy/idea-candidates.md` and `chosen-idea.md`

**5. scope-cutter**
- Split into MVP vs stretch
- Output: `02-strategy/mvp-spec.md`

```
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
Phase 2: Strategy ✓ COMPLETE
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

Summary:
- Chosen idea: {name}
- MVP features: {count}
- Stretch goals: {count}
- Sponsor coverage: {list}

Ready for Phase 3: Planning?
> Continue / Pause here
```

### Phase 3: Planning

**6. task-splitter**
- Break MVP into tasks
- Output: `03-planning/task-breakdown.md` and `team-allocation.md`

**7. setup-checklist**
- Generate pre-flight checklist
- Output: `03-planning/setup-checklist.md`

```
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
Phase 3: Planning ✓ COMPLETE
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

Summary:
- Tasks: {count} ({total time estimate})
- Critical path: {hours}h
- Demo prep reserved: {hours}h
- Setup items: {count}

Ready for Phase 4: Build?
```

**GSD Handoff (Phase 3 → 4 boundary):**

```
Ready to start building. Want to initialise GSD with your task breakdown?

> Yes, set up GSD — Initialise GSD with hackathon profile for optimised execution
> No, I'll manage the build myself — Use build-coach for check-ins only
```

If yes:
```
To set up GSD:

1. Install GSD:
   npx get-shit-done-cc --claude --local

2. Copy the hackathon config:
   cp gsd-config/hackathon-profile.json .planning/config.json

3. Initialise:
   /gsd:new-project

GSD will handle task execution. Use build-coach for hackathon-specific guidance
(time pressure, sponsor tracking, scope decisions).
```

### Phase 4: Build

**8. build-coach**
- This phase is conversational, not one-shot
- User checks in periodically for guidance
- build-coach tracks progress, flags scope issues, monitors time

```
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
Phase 4: Build ✓ COMPLETE
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

Summary:
- Features built: {list}
- Sponsors integrated: {list}
- Time spent: {hours}h

Ready for Phase 5: Pitch?
> Continue / Pause here
```

### Phase 5: Demo & Pitch

**9. pitch-writer**
- Write pitch scripts at 3 lengths
- Output: `05-pitch/elevator-pitch.md`, `3min-demo-script.md`, `loom-script.md`

**10. demo-script**
- Script click-by-click demo flow
- Output: Added to demo scripts

**11. sponsor-report**
- Document sponsor usage for prizes
- Output: `05-pitch/sponsor-report.md`

```
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
Phase 5: Pitch ✓ COMPLETE
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

Summary:
- Elevator pitch: ✓
- 3-minute demo script: ✓
- Loom script: ✓
- Demo flow: ✓
- Sponsor report: ✓

REHEARSE THE DEMO. Seriously. At least twice.

Ready for the hackathon? Go win.
```

### Phase 6: Post-Hackathon

**12. readme-gen**
- Generate polished README
- Output: README content for project repo

**13. retro**
- Structured retrospective
- Output: `06-post/retro.md`

**14. linkedin-writeup**
- Draft LinkedIn post
- Output: `06-post/linkedin-draft.md`

```
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
ALL PHASES COMPLETE ✓
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

Your Obsidian vault is a complete record of this hackathon.

Vault contents:
- 00-brief/     — Hackathon intel
- 01-sponsors/  — Sponsor research and playbook
- 02-strategy/  — Idea candidates, chosen idea, MVP spec
- 03-planning/  — Task breakdown, team allocation, setup checklist
- 04-build/     — Progress log, decisions, debug notes
- 05-pitch/     — Elevator pitch, demo script, Loom script, sponsor report
- 06-post/      — README, retrospective, LinkedIn draft

Lock in. Ship. Win. ✓
```

## Re-Entry

The engine can be re-entered at any phase. Common patterns:

- **"I'm back from the build, run Phase 5"** — Jump to pitch skills
- **"Just need the retro"** — Jump to Phase 6 retro skill
- **"New hackathon, same team"** — Start from Phase 1 with a fresh vault

## Key Principles

- **Sequential within phases, gated between phases.** Skills within a phase run in order. Between phases, ask for approval.
- **Vault is the shared memory.** Every skill reads from and writes to the vault. This is how context persists.
- **User controls the pace.** Always offer to pause between phases. Some users sprint through, others take breaks.
- **GSD handoff at Phase 3→4.** Offer but don't force. GSD is powerful but optional.
- **Phase 4 is different.** It's conversational, not a one-shot skill chain. The user checks in when they need guidance.
