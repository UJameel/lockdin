---
name: idea-engine
description: "Generate, validate, and rank hackathon project ideas. Scores against judging criteria, sponsor coverage, and feasibility. The most important skill in the toolkit — the problem you solve wins hackathons, not the code."
---

# Idea Engine

Generate, validate, and rank hackathon project ideas. This is the crown jewel skill — spend the most time here. A strong idea with mediocre execution beats a mediocre idea with perfect code every time.

## Core Philosophy

**The problem statement wins hackathons, not the code.**

Every decision in this skill flows from one question: "Can you explain the problem you're solving to a non-technical judge in 30 seconds, and make them care?"

If the answer is no, the idea isn't ready.

## Trigger

Run after `team-profile` (or directly if you already know your team and sponsors). Requires judging criteria and sponsor playbook from the vault.

## Inputs

Read from vault:
- `00-brief/judging-criteria.md` — What judges care about
- `00-brief/hackathon-overview.md` — Hackathon type, constraints, theme
- `01-sponsors/sponsor-playbook.md` — Available tools and integration effort
- Team profile (if captured)

## Two Modes

### Mode A: Validate an Existing Idea

The user has a rough idea. Your job is to pressure-test it.

#### Step 1: Hear the Idea

> Tell me your idea. Don't worry about making it perfect — just describe what you want to build and what problem it solves.

#### Step 2: Score Against Judging Criteria

For each criterion from `judging-criteria.md`:

| Criterion | Score (1-5) | Assessment |
|-----------|-------------|------------|
| {criterion} | {score} | {why this score, what would improve it} |

**Overall score:** {average}/5

#### Step 3: Check Sponsor Coverage

| Sponsor | Used? | How | Impact on Judging |
|---------|-------|-----|-------------------|
| {name} | Yes/No | {integration plan} | {High/Med/Low} |

Flag missing sponsor integrations:
> "You're not using {Sponsor X} which has a dedicated prize. Here's how you could integrate it: {suggestion}"

#### Step 4: Assess Feasibility

Given the team profile and hackathon duration:
- Can the MVP be built in time?
- What's the hardest technical challenge?
- What's most likely to go wrong?
- Does the team have the skills for this?

#### Step 5: Pressure-Test the Problem

This is the most important step. Challenge the idea:

- **Who exactly has this problem?** Not "everyone" — be specific.
- **Why do current solutions fail?** If there's no answer, the problem might not be real.
- **Would a judge care about this problem?** Or is it a solution looking for a problem?
- **The 30-second test:** Can you explain this to a tired judge at 4pm who's seen 50 demos? If not, simplify.

#### Step 6: Verdict

One of:
- **VALIDATED** — Strong idea. Here's how to make it stronger: {suggestions}
- **VALIDATED WITH CONCERNS** — Good direction but: {specific issues to address}
- **PIVOT RECOMMENDED** — The idea has fundamental issues: {reasons}. Consider these alternatives: {2-3 alternative directions}

Write the validated/chosen idea to `vault-template/02-strategy/chosen-idea.md`.

---

### Mode B: Generate Ideas from Scratch

The user has no idea. Generate options.

#### Step 1: Quick Discovery (3-5 questions)

Don't interrogate. Ask the questions that actually matter:

1. **What domain excites you?** (or: what problems have you noticed recently?)
2. **Any technologies you're itching to use?** (or: any sponsor tools that caught your eye?)
3. **What's your team strongest at?** (frontend-heavy app, data pipeline, AI/ML, API integration)
4. **How ambitious do you want to be?** (safe and polished vs risky and impressive)
5. **Any hard constraints?** (must use specific sponsor, must relate to theme, etc.)

#### Step 2: Cross-Reference Everything

Before generating ideas, cross-reference:
- Sponsor tools available (from playbook) — which ones have low integration effort?
- Judging criteria — what do judges weight highest?
- Team capabilities — what can this team actually build in time?
- Hackathon theme — how strictly enforced?
- Pre-built MCPs/skills — which sponsors have shortcuts available?

#### Step 3: Generate 3-5 Ranked Ideas

For each idea:

```markdown
### Idea {N}: {Name}

**Elevator pitch:** {One sentence — what it does and who it helps}

**Problem statement:**
- Who has this problem: {specific person/role}
- Why it's painful: {the current experience}
- Why current solutions fail: {gap in the market}

**Sponsor integration:**
| Sponsor | How It's Used | Integration Effort |
|---------|--------------|-------------------|
| {name}  | {specific use} | {Low/Med/High} |

**Feasibility:** {Can you build an MVP in the available time? What's the risk?}

**Why judges would care:** {Map to specific judging criteria}

**Problem clarity score:** {X}/10
Can you explain this to a non-technical judge in 30 seconds? {Yes/No — if no, simplify}

**Demo potential:** {Can this be demoed compellingly in 3 minutes? What's the wow moment?}
```

#### Step 4: Rank and Recommend

Rank ideas by:
1. Problem clarity (can you explain it in 30 seconds?)
2. Judging criteria alignment
3. Sponsor coverage
4. Feasibility given team and time
5. Demo potential (can you make judges go "wow"?)

> My recommendation: Idea {N} because {reason}. It scores highest on problem clarity and judge impact. The demo writes itself — {describe the wow moment}.

#### Step 5: User Selects

Let the user pick. If they pick a lower-ranked idea, don't fight it — help them strengthen it.

Write all ideas to `vault-template/02-strategy/idea-candidates.md`.
Write the chosen idea to `vault-template/02-strategy/chosen-idea.md`.

## Idea Quality Checklist

Before finalising any idea, verify:

- [ ] **Problem is real.** Someone actually has this problem today.
- [ ] **Problem is specific.** Not "help people" — help {who} do {what}.
- [ ] **Solution is demonstrable.** You can show it working in a demo.
- [ ] **Sponsors are used meaningfully.** Not "we called one API endpoint" — the sponsor tool is integral.
- [ ] **30-second test passes.** A tired judge would understand and care.
- [ ] **Feasible in time.** The MVP is buildable by this team in the available hours.
- [ ] **Wow moment exists.** There's one thing in the demo that makes judges lean forward.

## Anti-Patterns to Block

Push back hard on these:

- **"AI wrapper for X"** — Unless the AI does something genuinely novel, judges are tired of wrappers.
- **"We used all 8 sponsors"** — Shallow integration of everything beats deep integration of nothing? No. Use 2-3 sponsors well.
- **Tech-first thinking** — "I want to use {technology}" is not a problem statement. What problem does it solve?
- **Solution without a user** — "It would be cool if..." — cool for whom? Who uses this?
- **Undemoable complexity** — If the most impressive part runs in the backend with no visible output, judges won't see it.
- **Scope creep in disguise** — "It also does X, Y, and Z" — that's 4 products, not 1.

## Key Principles

- **Problem-first, always.** The problem you solve matters more than how you solve it.
- **Sponsor usage should feel natural.** The best sponsor integrations don't feel forced — the tool genuinely enables the solution.
- **Use the host spec.** The hackathon brief, theme, and judging criteria should drive ideation. Reference them explicitly.
- **Think about the demo.** Every idea should have an obvious "show this" moment.
- **Creative > obvious.** Using a data pipeline sponsor for something other than ETL catches judges' eyes.
- **Test your assumptions.** If the idea depends on "users would want this," challenge that assumption.

## Next Skill

→ `scope-cutter` — Split the chosen idea into MVP vs stretch goals.
