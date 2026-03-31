---
name: team-profile
description: "Capture your team's skills, tools, and experience in 5 minutes. Feeds into task allocation and idea generation. Run after sponsor-research."
---

# Team Profile

Capture team composition and capabilities to inform task allocation and idea generation. Fast — 5-8 questions max.

## Trigger

Run after `sponsor-research` or whenever you need to capture team capabilities. Works for solo builders and teams.

## Workflow

### Step 1: Team Size

> How many people on your team? (solo / 2 / 3-4 / 5+)

If **solo**: skip team allocation questions, note "solo mode" — this changes behaviour in `task-splitter` and `build-coach`.

### Step 2: For Each Team Member

Ask these questions (batch them, don't interview one at a time):

> For each person on the team, I need:
> 1. Name
> 2. Primary skill (frontend, backend, ML/AI, design, product, full-stack)
> 3. Languages/frameworks they're strongest in
> 4. What AI coding tool they use (Claude Code, Cursor, Codex, Windsurf, Copilot, none)
> 5. Any domain expertise relevant to this hackathon's theme

For solo builders, simplify:

> Quick profile:
> 1. Primary skill and strongest languages/frameworks
> 2. What AI coding tool do you use?
> 3. Any domain expertise relevant to this hackathon?

### Step 3: Team Dynamics (Teams Only)

> Two quick questions:
> 1. Have you worked together before, or did you form at the hackathon?
> 2. Everyone in the same location and timezone?

### Step 4: Build Capability Matrix

Write to vault (inline in other files that reference it, or as a dedicated section):

```markdown
## Team Capability Matrix

| Member | Primary | Languages | Frameworks | AI Tool | Domain |
|--------|---------|-----------|------------|---------|--------|
| {name} | Backend | Python, Go | FastAPI, Django | Claude Code | Fintech |
| {name} | Frontend | TypeScript | React, Next.js | Cursor | — |

**Team size:** {N}
**Formation:** Pre-formed / Formed at event
**Location:** Co-located / Distributed
**Solo mode:** Yes / No
```

### Step 5: Identify Strengths & Gaps

Assess and note:

**Strengths:**
- What this team can build fast (based on skills)
- Which sponsor tools align with team expertise

**Gaps:**
- Missing capabilities (e.g., no designer, no ML experience)
- Sponsor tools that nobody has experience with

**Recommendations:**
- Idea directions that play to team strengths
- Sponsor integrations to prioritise vs avoid based on team skills
- If solo: what to lean on AI coding tools for vs what to do manually

### Step 6: Summary

```
Team: {size} ({formation})
Strengths: {top capabilities}
Gaps: {missing skills}
AI tools: {list}

Profile captured. This informs idea-engine and task-splitter.

Next: Run `idea-engine` to generate and validate project ideas.
```

## Key Principles

- **Be fast.** 5-8 questions max. This is profiling, not interviewing.
- **Solo mode matters.** Solo builders have different constraints — flag this everywhere it changes behaviour.
- **Skills inform strategy.** A team of backend devs shouldn't plan a design-heavy project. Surface these mismatches.
- **AI tools matter.** A team on Claude Code can leverage skills and MCPs. A team on basic Copilot can't. This affects sponsor integration effort.

## Next Skill

→ `idea-engine` — Generate and validate hackathon project ideas.
