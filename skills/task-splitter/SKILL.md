---
name: task-splitter
description: "Break your MVP into tasks with time estimates, dependencies, and assignments. Builds the schedule that keeps you on track. Run after scope-cutter."
---

# Task Splitter

Break the MVP spec into ordered tasks with time estimates, dependencies, and assignments. This is the plan that keeps you from building the wrong thing at the wrong time.

## Trigger

Run after `scope-cutter` once you have an MVP spec. Requires team profile and hackathon duration.

## Inputs

Read from vault:
- `02-strategy/mvp-spec.md` — What to build
- `01-sponsors/sponsor-playbook.md` — Sponsor integration details
- `00-brief/hackathon-overview.md` — Duration
- `00-brief/timeline.md` — Deadlines
- Team profile — Capabilities and size

## Workflow

### Step 1: Calculate Time Budget

```
Total hackathon duration: {X} hours
Build time (75-80%): {Y} hours
Demo prep + pitch (20-25%): {Z} hours — NON-NEGOTIABLE RESERVE

Available for tasks: {Y} hours
```

### Step 2: Break MVP into Tasks

For each MVP feature, decompose into atomic tasks. Each task should be:
- Completable in **under 30 minutes** (hard limit)
- Independently testable
- Clear on what "done" means

Write to `vault-template/03-planning/task-breakdown.md`:

```markdown
| # | Task | Est. Time | Depends On | Assigned To | Sponsor | Status |
|---|------|-----------|------------|-------------|---------|--------|
| 1 | Set up project repo and boilerplate | 15min | — | {name} | — | ○ |
| 2 | Configure {Sponsor A} API key and SDK | 10min | 1 | {name} | {Sponsor A} | ○ |
| 3 | Build {core feature} backend | 30min | 2 | {name} | — | ○ |
| 4 | Build {core feature} frontend | 25min | 3 | {name} | — | ○ |
| 5 | Integrate {Sponsor A} into {feature} | 20min | 3 | {name} | {Sponsor A} | ○ |
| 6 | Build {feature 2} | 30min | 1 | {name} | — | ○ |
| 7 | Integrate {Sponsor B} | 20min | 6 | {name} | {Sponsor B} | ○ |
| 8 | E2E smoke test — all features work | 15min | 4,5,7 | All | — | ○ |
| 9 | Polish UI / fix demo path | 20min | 8 | {name} | — | ○ |
| 10 | Demo prep and pitch writing | — | 8 | All | — | ○ |
```

### Step 3: Identify Dependencies and Critical Path

```markdown
## Critical Path
Tasks that must happen sequentially: {1 → 2 → 3 → 4 → 5}
Any delay here delays everything.

## Parallelisable Tasks
These can run simultaneously:
- Tasks {3, 6} — different features, no dependency
- Tasks {5, 7} — different sponsor integrations

## Integration Points
Where different people's work connects:
- Task {4} needs output from task {3}
- Task {8} needs all features complete
```

### Step 4: Assign Tasks (Teams)

For teams, allocate based on capability matrix:

```markdown
## Team Allocation

### {Member 1} — {Primary skill}
- Task 1: Set up repo (15min)
- Task 3: Backend for feature 1 (30min)
- Task 5: Sponsor A integration (20min)
Total: 1h 5min

### {Member 2} — {Primary skill}
- Task 4: Frontend for feature 1 (25min)
- Task 6: Feature 2 (30min)
- Task 9: Polish UI (20min)
Total: 1h 15min
```

Write to `vault-template/03-planning/team-allocation.md`.

### Step 5: Solo Builder Timeline (Solo Mode)

For solo builders, create a prioritised timeline with hard cutoff points:

```markdown
## Solo Timeline

### Hour 0-1: Foundation
- Task 1: Setup (15min)
- Task 2: API keys (10min)
- Task 3: Core feature backend (30min)

### Hour 1-2: Core Feature
- Task 4: Core feature frontend (25min)
- Task 5: Sponsor A integration (20min)

### Hour 2-3: Second Feature
- Task 6: Feature 2 (30min)
- Task 7: Sponsor B integration (20min)

**CUTOFF CHECK at Hour 3:**
If not past Task 6: DROP Feature 2. Focus on polishing Feature 1.

### Hour 3-4: Integration & Polish
- Task 8: E2E smoke test (15min)
- Task 9: Polish (20min)

### Hour 4+: Demo Prep (MANDATORY)
- Task 10: Demo prep and pitch

**Hard stop coding: {time} — Start demo prep no matter what.**
```

### Step 6: Build Sponsor Integration Order

Sponsor integrations should be separate, committable tasks:

```markdown
## Sponsor Integration Order
1. {Sponsor with lowest effort + highest judge impact} — Do first
2. {Next sponsor} — Do after core feature works
3. {Stretch sponsor} — Only if ahead of schedule
```

### Step 7: Validate Against Time Budget

```
Total task time: {sum}
Available build time: {Y} hours
Buffer: {Y - sum} hours

Status: {OK — buffer exists / TIGHT — consider cutting / OVER — must cut}
```

If over budget, suggest cuts:
> "Tasks total {sum} but you only have {Y} hours. Cut Task {N} — move to stretch. Or simplify Task {M} to a basic version."

### Step 8: Summary

```
Tasks: {count} ({total estimated time})
Critical path: {hours}h
Parallelisable: {count} tasks
Hard stop for demo prep: {time}
Sponsor integrations: {count} separate tasks

Vault updated:
- 03-planning/task-breakdown.md ✓
- 03-planning/team-allocation.md ✓ (teams only)

Next: Run `setup-checklist` to get everything ready before coding starts.
```

## Key Principles

- **30-minute task limit.** If a task takes longer than 30 minutes, it's too big. Split it.
- **Sponsor integrations are separate tasks.** Each gets its own commit. Judges review git history.
- **Reserve demo prep time.** Build it into the schedule. It's non-negotiable.
- **Build cutoff points.** If behind at hour X, cut Y. Pre-decide this — don't decide under pressure.
- **E2E testing before polish.** Verify everything works end-to-end before making it pretty.
- **Each task should be testable.** "Done" means you can verify it works, not just that code was written.
- **Critical path awareness.** Know which tasks block everything and protect those time estimates.

## Next Skill

→ `setup-checklist` — Get API keys, boilerplate, and deployment ready before coding starts.
