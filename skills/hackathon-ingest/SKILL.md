---
name: hackathon-ingest
description: "Parse any hackathon brief — pasted text, Devpost URL, or PDF — into structured intel. Run this first to build your knowledge base."
---

# Hackathon Ingest

Parse a hackathon brief and extract structured data into your Obsidian vault. This is the entry point — run this before anything else.

## Trigger

Run this skill when you have a hackathon brief to parse. Accepts:
- Pasted text from a hackathon page
- Devpost URL content
- PDF content
- Luma event page content

## Workflow

### Step 1: Receive the Brief

Ask the user for the hackathon brief:

> Paste your hackathon brief, Devpost link content, or event page text. I'll extract everything we need.

If the input is thin or ambiguous, ask clarifying questions. Don't guess — the brief is the foundation.

### Step 2: Extract Core Details

Parse and structure the following into `vault-template/00-brief/hackathon-overview.md`:

**Event details:**
- Hackathon name
- Organiser
- Website / event page URL
- Format: in-person, virtual, or hybrid
- Location (if in-person)

**Rules:**
- Duration (total hours of hacking)
- Team size limits
- Eligibility requirements
- Any pre-hackathon requirements (registration, team formation, etc.)

**Theme:**
- Open, sponsor-driven, theme-driven, or domain-specific
- If theme-driven: what's the theme and how strict is it?

### Step 3: Extract Judging Criteria

Write to `vault-template/00-brief/judging-criteria.md`:

For each criterion:
- Name
- Weight or priority (if stated)
- What judges actually care about (interpret, don't just copy)

**Infer unstated criteria:**
- Sponsor hackathons: sponsor tool usage is always weighted, even if not explicit
- Theme hackathons: alignment with theme matters more than technical complexity
- Open hackathons: innovation and wow factor dominate
- Corporate hackathons: business viability gets extra weight

**Extract prize categories:**
- Main/grand prize
- Sponsor-specific prizes ("Best use of X")
- Special categories (best design, best pitch, most creative, etc.)

### Step 4: Extract Timeline

Write to `vault-template/00-brief/timeline.md`:

- Key deadlines (registration, submission, demo)
- Submission format (GitHub repo, Devpost, video, live demo)
- Demo length (critical — this constrains everything)
- Pre-hackathon events (workshops, sponsor sessions, team formation)
- Any milestone checkpoints during the hackathon

### Step 5: Flag Missing Information

Check for gaps and prompt the user:

**Critical missing info (block until resolved):**
- [ ] Demo length — "How long is the demo? This changes everything about scope."
- [ ] Submission format — "What do you submit? Repo? Video? Live demo?"
- [ ] Team size rules — "Any team size limits?"

**Important missing info (warn but continue):**
- [ ] Judging criteria weights
- [ ] Whether code must be written during the hackathon (vs pre-existing)
- [ ] Whether deployed app is required

### Step 6: Generate Hackathon Profile

Append to `vault-template/00-brief/hackathon-overview.md`:

```markdown
## Hackathon Profile

**Type:** [sponsor-driven / theme-driven / open / domain-specific]
**Competitive intensity:** [low / medium / high] — based on participant count, prize pool, prestige
**Key constraints:**
- Duration: [X hours]
- Demo: [X minutes]
- Team: [size limits]
- Submission: [format]

**Strategic implications:**
- [What this hackathon type means for idea selection]
- [What judges at this type of event prioritise]
- [Common mistakes for this hackathon format]
```

### Step 7: Summary

Output a quick summary:

```
Hackathon: {name}
Format: {format} | Duration: {hours}h | Demo: {minutes}min
Type: {type} | Intensity: {intensity}
Sponsors: {count} identified
Prize categories: {count}

Vault updated:
- 00-brief/hackathon-overview.md ✓
- 00-brief/judging-criteria.md ✓
- 00-brief/timeline.md ✓

Next: Run `sponsor-research` to deep-dive into sponsor tools.
```

## Key Principles

- **Ask, don't guess.** If the brief is ambiguous, ask. The whole workflow depends on this being right.
- **Infer the unstated.** Every hackathon has unwritten rules. A sponsor hackathon means sponsor usage matters even if not in the criteria. Flag these.
- **Flag what's missing.** Missing demo length or submission format can torpedo a team. Surface gaps early.
- **Be fast.** This is intake, not analysis. Structure the data and move on to sponsor-research.

## Next Skill

→ `sponsor-research` — Research each sponsor's tools and create setup guides.
