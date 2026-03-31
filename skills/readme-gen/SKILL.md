---
name: readme-gen
description: "Generate a polished, star-worthy GitHub README for your hackathon project. Problem → Solution → Demo → Architecture → Setup. Run after the hackathon."
---

# README Generator

Generate a polished GitHub README for the hackathon project. This is the project's public face — it should be compelling enough to earn stars and impress anyone who finds the repo.

## Trigger

Run after the hackathon or when preparing the project for public visibility.

## Inputs

Read from vault:
- `02-strategy/chosen-idea.md` — Problem and solution
- `02-strategy/mvp-spec.md` — Architecture and tech stack
- `01-sponsors/sponsor-playbook.md` — Sponsor tools used
- `04-build/decisions.md` — Key technical decisions
- `05-pitch/elevator-pitch.md` — Pitch angle
- `05-pitch/sponsor-report.md` — Sponsor integration details
- Team profile

## Workflow

### Step 1: Gather Project Details

Ask for anything not in the vault:
- Demo video URL (Loom, YouTube)
- Screenshots or GIF of the app
- Any prizes won
- Hackathon name and date

### Step 2: Generate README

Structure:

```markdown
# {Project Name}

> {Elevator pitch — one sentence}

{2-3 sentence description expanding on what it does and who it helps}

**Built at [{Hackathon Name}]({event URL})** {| {Prize won} if applicable}

## The Problem

{Problem statement — same angle as the pitch. Make the reader feel it.}

## What {Project Name} Does

{Solution description with key features}

### Key Features
- **{Feature 1}:** {What it does}
- **{Feature 2}:** {What it does}
- **{Feature 3}:** {What it does}

## Demo

{Video embed or GIF}

[Watch the demo →]({demo URL})

## Architecture

\`\`\`
{Text-based architecture diagram showing main components and data flow}
\`\`\`

## Tech Stack

| Technology | Purpose |
|-----------|---------|
| {tech} | {what it's used for} |
| {sponsor tool} | {what it's used for} — {Sponsor Name} |

## Getting Started

### Prerequisites
- {Language/runtime} {version}
- API keys for: {list}

### Setup
\`\`\`bash
git clone {repo URL}
cd {project}
{install command}
cp .env.example .env
# Add your API keys to .env
{run command}
\`\`\`

## Team

| Name | Role | Links |
|------|------|-------|
| {name} | {role} | [GitHub]({url}) · [LinkedIn]({url}) |

**Built at {Hackathon Name}** ({date})

## License

MIT
```

### Step 3: Add Badges

Add relevant badges at the top:

```markdown
![Python](https://img.shields.io/badge/Python-3.11-blue)
![License](https://img.shields.io/badge/License-MIT-green)
![Built at](https://img.shields.io/badge/Built%20at-{Hackathon}-orange)
```

### Step 4: Quality Check

- [ ] Problem statement is clear and compelling
- [ ] Demo link or video is included
- [ ] Architecture diagram is readable
- [ ] Setup instructions are complete and tested
- [ ] Sponsor tools are prominently referenced
- [ ] Team section with links
- [ ] Hackathon and prize mentioned
- [ ] No typos or broken links
- [ ] Would you star this repo based on the README alone?

### Step 5: Output

Provide the full README content for the user to copy to their project repo.

```
README generated. Copy this to your project's README.md.

Quality check:
- Problem statement: ✓
- Demo link: {✓/✗ — remind if missing}
- Architecture diagram: ✓
- Setup instructions: ✓
- Sponsor references: ✓

Next: Run `retro` for a structured retrospective.
```

## Key Principles

- **Problem first.** The README opens with the problem, not the tech stack.
- **Demo is mandatory.** A README without a demo link is a README nobody watches. Nag the user to add one.
- **Star-worthy.** Would a random developer finding this repo be impressed? That's the bar.
- **Sponsor visibility.** Mention sponsor tools in the tech stack table. Good for the sponsors, good for the project.
- **Setup must work.** If someone clones the repo and follows the instructions, it should work. Test the steps.

## Next Skill

→ `retro` — Structured retrospective for learning.
