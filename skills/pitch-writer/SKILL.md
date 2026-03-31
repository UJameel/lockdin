---
name: pitch-writer
description: "Generate pitch scripts at three lengths: 30-second elevator, 3-minute demo, and Loom narration. Leads with the problem, not the tech. Run after building."
---

# Pitch Writer

Generate pitch scripts at three lengths, all rooted in the problem statement. The pitch is where hackathons are won or lost — a great pitch with a good project beats a great project with a bad pitch.

## Trigger

Run after the build phase or when transitioning to demo prep. Reads from the vault to understand what was actually built.

## Inputs

Read from vault:
- `02-strategy/chosen-idea.md` — The problem and solution
- `02-strategy/mvp-spec.md` — What was planned (core features, stretch, "with more time")
- `01-sponsors/sponsor-playbook.md` — Which sponsors were targeted
- `04-build/progress-log.md` — What was actually built
- `04-build/decisions.md` — Key technical decisions
- `05-pitch/sponsor-report.md` — How sponsors were used (if already written)

## Workflow

### Step 1: Assess What Was Built

Compare mvp-spec to progress-log:
- Which core features are working?
- Which sponsors are integrated?
- Any stretch goals completed?
- Anything broken that should be excluded from the demo?

### Step 2: Write the Elevator Pitch (30 seconds)

Write to `vault-template/05-pitch/elevator-pitch.md`:

Structure: **Problem → Solution → Why it matters**

```markdown
# Elevator Pitch

{One sentence about the problem — make the listener feel it.}

{Project name} {solves this by / helps {who} do {what}}.

{One sentence about impact or differentiation — why this matters.}
```

Rules:
- **Lead with the problem.** Not "We built X." Instead: "{Problem} affects {who}. {Project} fixes this by..."
- **No jargon.** A non-technical judge must understand every word.
- **Under 50 words.** If you can't say it in 50 words, you don't understand the problem well enough.

### Step 3: Write the 3-Minute Demo Script

Write to `vault-template/05-pitch/3min-demo-script.md`:

```markdown
# 3-Minute Demo Script

## 1. Hook / Problem Statement (0:00 - 0:30)
**SAY:** "{Problem hook — make judges feel the pain}"
**CONTEXT:** {Why this is a real problem, who has it}

## 2. Solution Overview (0:30 - 1:00)
**SAY:** "{What the project does — one sentence}"
**SHOW:** {Main screen / landing page}
**SAY:** "{Brief explanation of how it works}"

## 3. Live Demo (1:00 - 2:30)
### Step 1: {Action} (0:20)
**DO:** {Specific click / input}
**SAY:** "{Narration}"
**SHOW:** {What appears on screen}

### Step 2: {Action} (0:20)
**DO:** {Specific click / input}
**SAY:** "{Narration}"
**SHOW:** {What appears on screen}

### Step 3: The Wow Moment (0:30)
**DO:** {The most impressive action}
**SAY:** "{Why this is impressive}"
**SHOW:** {The result that makes judges lean forward}

### Step 4: {Action} (0:20)
**DO:** {Specific click / input}
**SAY:** "{Narration}"
**SHOW:** {What appears on screen}

## 4. Technical Depth / Sponsor Usage (2:30 - 2:50)
**SAY:** "Under the hood, we're using {Sponsor A} for {specific thing} and {Sponsor B} for {specific thing}."
**WHY:** "We chose {Sponsor A} because {genuine reason — not 'because it was a sponsor'}."

## 5. Impact + With More Time (2:50 - 3:00)
**SAY:** "With more time, we'd add {stretch goal 1} and {stretch goal 2}."
**CLOSE:** "{Project name} — {tagline or one-sentence summary}."
```

### Step 4: Write the Loom Script

Write to `vault-template/05-pitch/loom-script.md`:

For video submissions (Loom, screen recording):

```markdown
# Loom Script

**Total length target:** 3:00 - 4:00 (check submission rules)
**Recording setup:**
- Screen: 1920x1080
- Camera: bottom-left, small circle
- Audio: clear, no background noise
- Pace: slightly slower than live presentation

## Intro (0:00 - 0:15)
**SAY:** "Hi, I'm {name}. This is {project name}."
**SHOW:** Landing page / title screen

## Problem (0:15 - 0:45)
**SAY:** "{Extended problem statement — you have more time here than live}"
**SHOW:** {Visual of the problem — existing tools, pain points}

## Solution Walkthrough (0:45 - 2:30)
{Same demo flow as 3-minute script but with more narration and context}

## Technical Architecture (2:30 - 3:00)
**SAY:** "Here's how it works..."
**SHOW:** {Architecture diagram or code walkthrough}
**SPONSOR CALLOUTS:** "We integrated {Sponsor} to handle {thing}..."

## Closing (3:00 - 3:30)
**SAY:** "What's next: {stretch goals}. Thanks for watching."
**SHOW:** GitHub repo URL, team names
```

### Step 5: Pitch Quality Check

Verify each pitch against:

- [ ] **Starts with the problem.** Not "We built..." but "The problem is..."
- [ ] **First 30 seconds hook.** Would a tired judge at 4pm stay engaged?
- [ ] **Jargon-free opening.** No "leveraging", "utilizing", "synergizing"
- [ ] **Sponsors mentioned naturally.** Not forced — they genuinely enable the solution
- [ ] **Wow moment identified.** There's one clear moment of "whoa"
- [ ] **"With more time" included.** Shows vision beyond the hackathon
- [ ] **Timing is realistic.** Read it aloud — does it fit in the time limit?
- [ ] **References what was actually built.** Not what was planned — what works right now

### Step 6: Summary

```
Pitches written:
- elevator-pitch.md ✓ (30 seconds)
- 3min-demo-script.md ✓ (3 minutes)
- loom-script.md ✓ (video submission)

Key message: {one-line summary of the pitch angle}
Wow moment: {what it is}
Sponsors called out: {list}

Next: Run `demo-script` for click-by-click demo flow.
```

## Key Principles

- **Problem first. Always.** The problem statement is the pitch. Everything else supports it.
- **The first 30 seconds win or lose.** Judges have seen 50 demos. Hook them immediately.
- **Show, don't tell.** "Let me show you" beats "What we built is" every time.
- **Sponsors should feel natural.** "We used X because it was the best tool for Y" — not "We used X because they're a sponsor."
- **Reference what was built.** Read the progress log. Only mention features that actually work.
- **The "with more time" list is strategic.** Pull from scope-cutter's stretch goals. Make it sound like a real product roadmap.
- **Read it aloud.** If it doesn't sound natural spoken, rewrite it.

## Next Skill

→ `demo-script` — Click-by-click demo flow with timing and backup plans.
