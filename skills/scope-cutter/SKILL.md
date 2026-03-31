---
name: scope-cutter
description: "Ruthlessly split your idea into MVP (what you demo) vs stretch (what you mention as future). If you can't demo it in 3 minutes, it's not MVP. Run after idea-engine."
---

# Scope Cutter

Ruthlessly split the chosen idea into MVP (what you demo) and stretch (what you mention as "with more time"). Most hackathon teams try to build too much. This skill exists to stop that.

## The Rule

**If you can't demo it in 3 minutes, it's not MVP.**

Every feature in MVP must be:
1. Buildable in the available time
2. Visible in the demo
3. Understandable by a non-technical judge

If a feature fails any of these, it goes to stretch.

## Trigger

Run after `idea-engine` once you have a chosen idea. Requires the team profile and hackathon duration.

## Inputs

Read from vault:
- `02-strategy/chosen-idea.md` — The selected idea
- `01-sponsors/sponsor-playbook.md` — Sponsor integration points
- `00-brief/hackathon-overview.md` — Duration and constraints
- `00-brief/timeline.md` — Demo length
- Team profile — Capabilities and team size

## Workflow

### Step 1: List Every Feature

Ask:

> List everything you imagine this project doing. Don't filter yourself — dump everything, and I'll help you cut.

If the user already described features in `chosen-idea.md`, start from those.

### Step 2: Classify Each Feature

For each feature, assess:

| Feature | Demoable? | Build Time | Sponsor? | Verdict |
|---------|-----------|------------|----------|---------|
| {feature} | Yes/No | {hours} | {which} | MVP / Stretch / Cut |

**Demoable?** — Can a judge see this working in the demo? Backend-only features are NOT demoable unless they produce visible output.

**Build time** — Estimate hours. Be honest. Add 50% for integration issues.

**Sponsor?** — Does this feature use a sponsor tool? If yes, it gets priority (judges score sponsor usage).

### Step 3: Define the MVP

Write to `vault-template/02-strategy/mvp-spec.md`:

#### The One Thing
The single most important thing the demo must show working. If everything else fails, this must work.

> "The demo must show {specific action} producing {specific result}."

#### Core Features (2-3 max)

```markdown
## Core Features

### 1. {Feature Name}
- What it does: {description}
- Why it's MVP: {reason — demoable, uses sponsor, core to the problem}
- Sponsor integration: {which sponsor, how}
- Estimated build time: {hours}

### 2. {Feature Name}
...

### 3. {Feature Name} (if needed)
...
```

#### Out of Scope
Everything explicitly NOT in the hackathon build:

```markdown
## Out of Scope
- {Feature} — {reason it's cut}
- {Feature} — {reason it's cut}
```

#### With More Time
This goes into the pitch. Judges love seeing you thought ahead:

```markdown
## With More Time
- {Feature} — {why it's valuable, how it extends the MVP}
- {Feature} — {why it's valuable}
- {Feature} — {why it's valuable}
```

Make these impressive but realistic. Don't list impossible features — judges see through it.

### Step 4: Technical Approach

```markdown
## Technical Approach

**Architecture:** {Brief description — keep it simple}
**Key technologies:** {List with purpose for each}
**Data flow:** {How data moves through the system}

## Sponsor Integration Points

| Feature | Sponsor | How It's Used | Integration Path |
|---------|---------|--------------|-----------------|
| {feature} | {sponsor} | {specific use} | {MCP/SDK/API + effort} |
```

### Step 5: Reality Check

Validate the MVP against time budget:

```
Available build time: {X} hours
MVP estimated time: {Y} hours

Feature 1: {time}h
Feature 2: {time}h
Feature 3: {time}h
Integration buffer: {20% of total}h
Demo prep time (reserved): {20-25% of hackathon}h
---
Total: {Y}h

Status: {FITS / TIGHT / OVER BUDGET}
```

If over budget:
> "This MVP won't fit in {X} hours. Cut {feature} — it's the least demoable. Move it to stretch."

If tight:
> "This is tight. If {feature} takes longer than estimated, you have permission to drop it. Here's the fallback plan: {simplified version}."

### Step 6: Define the Demo Story

Preview how the MVP tells a story in the demo:

```markdown
## Demo Story (Preview)

1. **Problem** (30s): Show/describe the problem
2. **Solution** (30s): "Here's what {project} does"
3. **Feature 1** (45s): Show {the one thing} — this is the wow moment
4. **Feature 2** (30s): Show {supporting feature}
5. **Sponsors + future** (25s): "We used {sponsors} because... With more time..."
```

This preview feeds into `pitch-writer` and `demo-script` later.

### Step 7: Summary

```
MVP: {count} core features
The one thing: {what the demo must show}
Build time estimate: {hours}h / {available}h available
Sponsor coverage: {list}
Stretch goals: {count} ready for pitch

Vault updated:
- 02-strategy/mvp-spec.md ✓

Next: Run `task-splitter` to break the MVP into buildable tasks.
```

## Scope Cutting Principles

- **Be genuinely ruthless.** The user will resist cutting. That's normal. Cut anyway.
- **Demoable > functional.** A feature that works in the backend but can't be shown to a judge is worth zero points.
- **2-3 features, done well.** Three polished features beat seven half-finished ones.
- **Sponsor usage is a feature.** If a sponsor has a prize, integrating their tool is effectively a core feature.
- **The "with more time" list is strategic.** It shows judges you have vision beyond the hackathon. Make it good.
- **Flag data/infra requirements.** If a feature needs data that won't be available at the hackathon, it's either stretch or needs mock data.
- **Reserve 20-25% for demo prep.** Build this into the time budget. Teams that code until the last minute give bad demos.

## Next Skill

→ `task-splitter` — Break the MVP into tasks with time estimates and assignments.
