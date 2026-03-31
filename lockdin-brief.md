# LOCKDIN — Claude Code Build Brief

> **What this is:** A complete spec for Claude Code to build the `lockdin` repository — an open-source hackathon winning toolkit that combines custom skills, an Obsidian knowledge vault, and GSD for build execution.
>
> **Tagline:** Lock in. Ship. Win.
>
> **Repo:** `github.com/UJameel/lockdin`

---

## Project Overview

Lockdin is a skills-based toolkit that takes hackathon participants from "here's the brief" to "here's our winning demo" through a structured 6-phase workflow. It's built as a collection of Claude Code skills that also work with Cursor, Windsurf, Codex, and ChatGPT.

### The Three Layers

1. **Lockdin skills** (the brain) — 15 custom SKILL.md files covering every phase of a hackathon
2. **Obsidian vault** (the memory) — A pre-structured knowledge graph that persists context across all phases
3. **GSD integration** (the build engine) — Hands off to Get Shit Done for the actual coding phase, solving context rot during fast builds

### Why This Exists

- Two hackathons, two wins (by the author — me, Usman Jameel)
- No tool exists that covers the full participant journey end-to-end
- Existing resources are scattered blog posts, generic idea generators, or organiser-side tools
- The skills format is gaining massive traction (planning-with-files has 13k+ stars)

---

## Repository Structure

Build this exact structure:

```
lockdin/
├── README.md
├── LICENSE                        # MIT
├── CLAUDE.md                      # Root instructions for Claude Code
├── .cursorrules                   # Same core content as CLAUDE.md, Cursor-compatible
├── chatgpt-system-prompt.md       # Consolidated prompt for ChatGPT/Codex users
│
├── skills/
│   ├── hackathon-ingest/
│   │   └── SKILL.md
│   ├── sponsor-research/
│   │   └── SKILL.md
│   ├── team-profile/
│   │   └── SKILL.md
│   ├── idea-engine/
│   │   └── SKILL.md
│   ├── scope-cutter/
│   │   └── SKILL.md
│   ├── task-splitter/
│   │   └── SKILL.md
│   ├── setup-checklist/
│   │   └── SKILL.md
│   ├── build-coach/
│   │   └── SKILL.md
│   ├── pitch-writer/
│   │   └── SKILL.md
│   ├── demo-script/
│   │   └── SKILL.md
│   ├── sponsor-report/
│   │   └── SKILL.md
│   ├── readme-gen/
│   │   └── SKILL.md
│   ├── retro/
│   │   └── SKILL.md
│   ├── linkedin-writeup/
│   │   └── SKILL.md
│   └── lockdin-engine/
│       └── SKILL.md               # Orchestrator that chains all phases
│
├── vault-template/                 # Pre-structured Obsidian vault
│   ├── .obsidian/
│   │   └── app.json               # Minimal config
│   ├── 00-brief/
│   │   ├── hackathon-overview.md
│   │   ├── judging-criteria.md
│   │   └── timeline.md
│   ├── 01-sponsors/
│   │   ├── _sponsor-template.md
│   │   └── sponsor-playbook.md
│   ├── 02-strategy/
│   │   ├── idea-candidates.md
│   │   ├── chosen-idea.md
│   │   └── mvp-spec.md
│   ├── 03-planning/
│   │   ├── task-breakdown.md
│   │   ├── team-allocation.md
│   │   └── setup-checklist.md
│   ├── 04-build/
│   │   ├── progress-log.md
│   │   ├── decisions.md
│   │   └── debug-notes.md
│   ├── 05-pitch/
│   │   ├── elevator-pitch.md
│   │   ├── 3min-demo-script.md
│   │   ├── loom-script.md
│   │   └── sponsor-report.md
│   └── 06-post/
│       ├── retro.md
│       └── linkedin-draft.md
│
├── gsd-config/
│   ├── hackathon-profile.json      # GSD balanced profile tuned for speed
│   └── HACKATHON-RULES.md          # GSD rules for hackathon context
│
├── templates/
│   ├── hackathon-brief-example.md  # Example of a parsed brief
│   └── demo-script-template.md     # Demo script structure
│
└── examples/
    └── rsac-2026-phishguard/       # Real worked example
        ├── brief.md
        ├── sponsors.md
        ├── chosen-idea.md
        └── pitch.md
```

---

## Skill Specifications

Each SKILL.md must follow this format:
- YAML frontmatter with `name` and `description` (description should be "pushy" for triggering)
- Markdown body under 500 lines
- Clear step-by-step workflow
- References to vault paths where outputs are written
- References to other skills in the chain where relevant

### Phase 1: Intel Gathering

#### 1. hackathon-ingest

**Purpose:** Parse a hackathon brief (pasted text, Devpost URL content, or PDF) and extract structured data.

**Inputs:** Raw hackathon brief text from user

**Outputs (written to vault `00-brief/`):**
- `hackathon-overview.md` — Name, dates, format (in-person/virtual/hybrid), team size limits, duration
- `judging-criteria.md` — Each criterion with weight/priority if stated, what judges actually care about
- `timeline.md` — Key deadlines, submission format, demo length, any pre-hackathon events

**Key behaviour:**
- Ask clarifying questions if the brief is ambiguous
- Infer unstated criteria from the hackathon type (e.g. sponsor hackathons weight sponsor tool usage heavily)
- Flag if demo length, submission format, or team rules are missing — prompt user to find out
- Output a "hackathon profile" summary at the end: type (sponsor-driven, theme-driven, open), competitive intensity estimate, key constraints

#### 2. sponsor-research

**Purpose:** For each sponsor, research their tools/APIs/SDKs and create an actionable setup guide.

**Inputs:** Sponsor list (from hackathon-ingest or user-provided)

**Outputs (written to vault `01-sponsors/`):**
- One `sponsor-{name}.md` per sponsor containing:
  - What the sponsor offers (API, SDK, MCP, platform, credits)
  - Signup URL and process (step-by-step)
  - Whether an API key is needed and how to get it
  - Free tier limitations and gotchas
  - Quickstart docs link
  - Example integration patterns
  - Known issues or common mistakes
- `sponsor-playbook.md` — Consolidated quick-reference table of all sponsors with columns: name, what they offer, pre-built skills/MCPs available (with install commands), API key needed (y/n), integration effort, judge impact

**Key behaviour:**
- This skill MUST instruct the user to use web search to verify sponsor details in real-time — do NOT rely on training data for API endpoints, signup flows, or pricing
- Flag sponsors that require approval/waitlist (common at hackathons)
- **Skills & tooling discovery (critical):** For each sponsor, actively search for:
  - MCP servers (check mcp.so, GitHub search `{sponsor} MCP server`, npmjs.com, the awesome-mcp-servers list)
  - Claude Code skills (check OpenClaw skills registry at openclaw.com, GitHub search `{sponsor} claude skill`, the awesome-claude-code list)
  - Cursor rules / Windsurf rules (GitHub search `{sponsor} .cursorrules`)
  - Official AI integrations (check sponsor's own GitHub org for any AI/LLM tooling)
  - SDKs with AI-friendly patterns (well-typed Python SDKs that agents can use easily)
  - Community-built wrappers, starter kits, or hackathon-specific repos from previous events
  - Note the install command (e.g. `npx skills add org/skill-name`, `claude mcp add`, npm package name)
- If a pre-built skill or MCP server exists, this dramatically reduces integration effort — flag it prominently in the sponsor notes and playbook
- Rate each sponsor by "integration effort" (low/medium/high) and "judge impact" (how much using this sponsor matters for prizes) — pre-existing skills/MCPs should shift the effort rating toward "low"
- Suggest creative/non-obvious ways to use each sponsor tool — this is where hackathon winners differentiate

#### 3. team-profile

**Purpose:** Capture team composition and capabilities to inform task allocation and idea generation.

**Inputs:** Interactive Q&A with user

**Outputs (written to vault, referenced by other skills):**
- Team size (solo / 2 / 3-4 / 5+)
- Each member's name, primary skill (frontend, backend, ML, design, product), experience level
- Tools each person uses (Claude Code, Cursor, Codex, Windsurf, Copilot, etc.)
- Languages/frameworks they're comfortable with
- Time zone and availability (if distributed)
- Any domain expertise relevant to the hackathon theme

**Key behaviour:**
- For solo builders, skip the team allocation questions and note "solo mode" — this changes behaviour in task-splitter and build-coach
- Keep it fast — 5-8 questions max, don't interview them to death
- Output a capability matrix that other skills can reference

### Phase 2: Strategy

#### 4. idea-engine

**Purpose:** Generate, validate, and rank hackathon project ideas. The crown jewel skill.

**Two modes:**

**Mode A — Validate:** User has a rough idea. The skill:
1. Reads judging criteria from vault
2. Scores the idea against each criterion
3. Checks sponsor coverage — which sponsors does it use? Which are missing?
4. Assesses feasibility given team profile and hackathon duration
5. Identifies the core problem being solved and pressure-tests clarity
6. Either validates with suggestions to strengthen, or pushes back with specific reasons and alternatives

**Mode B — Generate:** User has no idea. The skill:
1. Asks 3-5 targeted questions: What domain excites you? What problems have you seen recently? Any technologies you want to use? What's your team strongest at?
2. Cross-references: sponsor tools available, judging criteria, team capabilities, hackathon theme
3. Generates 3-5 ranked project ideas, each with:
   - One-sentence elevator pitch
   - Problem statement (who has this problem, why current solutions fail)
   - Which sponsors it integrates (and how)
   - Estimated complexity (can you build an MVP in time?)
   - Why judges would care
   - "Problem clarity score" — can you explain this to a non-technical judge in 30 seconds?

**Outputs (written to vault `02-strategy/`):**
- `idea-candidates.md` — All ideas considered with scores
- `chosen-idea.md` — The selected idea with full detail

**Key behaviour:**
- ALWAYS prioritise problem-first thinking over tech-first thinking
- Encode this principle: "The problem statement wins hackathons, not the code"
- Push users toward ideas that solve real problems for real people, not "AI wrapper for X"
- Favour ideas that use sponsors in non-obvious ways (this catches judges' eyes)
- Consider: can this be demoed compellingly in 3 minutes?

#### 5. scope-cutter

**Purpose:** Ruthlessly split the chosen idea into MVP (what you demo) vs stretch (what you mention as "with more time").

**Inputs:** Chosen idea from vault `02-strategy/chosen-idea.md`, team profile, hackathon duration

**Outputs (written to vault `02-strategy/`):**
- `mvp-spec.md` containing:
  - Core features (2-3 max) that constitute the demo
  - The "one thing" the demo must show working
  - Explicit list of what is OUT of scope for the hackathon
  - "With more time" section — stretch goals, future roadmap (this goes into the pitch)
  - Technical approach: key technologies, architecture sketch, data flow
  - Sponsor integration points mapped to specific features

**Key behaviour:**
- Be genuinely ruthless — most hackathon teams try to build too much
- Apply the rule: "If you can't demo it in 3 minutes, it's not MVP"
- Every feature in MVP must be demoable, not just "working in the backend"
- The "with more time" list should be impressive but realistic — judges love seeing you thought ahead
- Flag any feature that requires data/infrastructure that won't be available at the hackathon

### Phase 3: Planning

#### 6. task-splitter

**Purpose:** Break the MVP spec into tasks and allocate across the team and timeline.

**Inputs:** MVP spec from vault, team profile, hackathon duration

**Outputs (written to vault `03-planning/`):**
- `task-breakdown.md` — Ordered list of tasks with:
  - Task name and description
  - Estimated time
  - Dependencies (what must be done first)
  - Who it's assigned to (for teams) or priority order (for solo)
  - Which sponsor integration this task covers (if any)
- `team-allocation.md` — Visual allocation showing who does what when (for teams)

**Key behaviour:**
- For solo builders: output a prioritised timeline with hard cutoff points ("if you're not past task 5 by hour 8, cut features X and Y")
- For teams: allocate by capability matrix, minimise dependencies between people, identify the critical path
- Always reserve the last 20-25% of time for demo prep, pitch writing, and polish — build this into the schedule explicitly
- Include integration points where different people's work connects
- Flag parallelisable tasks vs sequential ones

#### 7. setup-checklist

**Purpose:** Generate a pre-flight checklist so the team is ready to write code from minute one.

**Inputs:** Sponsor playbook from vault, MVP spec, team tools

**Outputs (written to vault `03-planning/`):**
- `setup-checklist.md` — Checklist covering:
  - Git repo created with appropriate .gitignore
  - API keys obtained for each sponsor (with links to signup pages from sponsor research)
  - .env file template with all required variables
  - Dependencies to install
  - Boilerplate/starter code to scaffold
  - Deployment target set up (Vercel, Railway, etc.)
  - Communication channel set up (if team)
  - Demo recording tool ready (OBS, Loom, etc.)

**Key behaviour:**
- Reference the sponsor research notes in the vault for accurate signup URLs
- Generate a `.env.example` file content
- Suggest boilerplate repos or starter templates relevant to the tech stack
- Include a "smoke test" step — verify each API key works before the clock starts

### Phase 4: Build

#### 8. build-coach

**Purpose:** Time-aware advisor during the build phase. Check in periodically and keep the team on track.

**Inputs:** Task breakdown from vault, current time/progress update from user

**Outputs (written to vault `04-build/`):**
- Updates to `progress-log.md`
- Architecture decisions to `decisions.md`
- Debug notes to `debug-notes.md`

**Key behaviour:**
- When the user checks in, assess: are they on track vs the timeline?
- If behind: suggest what to cut (reference the scope-cutter's stretch list)
- If ahead: suggest what stretch goal to tackle
- Track sponsor integration status — "you haven't integrated Sponsor X yet, here's the quickstart from your vault notes"
- Flag when it's time to stop coding and start demo prep (usually 20-25% time remaining)
- Encourage atomic git commits with clear messages (good for judges reviewing code)
- If using GSD: this skill works alongside GSD's execution, providing hackathon-specific awareness that GSD doesn't have

**GSD Integration:**
- The task-breakdown.md from Phase 3 serves as the roadmap for `/gsd:new-project`
- Include instructions for how to initialise GSD with the hackathon profile from `gsd-config/`
- GSD handles the actual task execution, context management, and verification
- build-coach handles the hackathon-specific layer: time pressure, sponsor tracking, scope decisions

### Phase 5: Demo & Pitch

#### 9. pitch-writer

**Purpose:** Generate pitch scripts at three lengths, all rooted in the problem statement.

**Inputs:** Chosen idea, MVP spec, sponsor report, build progress — all from vault

**Outputs (written to vault `05-pitch/`):**
- `elevator-pitch.md` — 30-second pitch (problem → solution → why it matters)
- `3min-demo-script.md` — Structured 3-minute script:
  1. Hook / problem statement (30s)
  2. Solution overview (30s)
  3. Live demo (90s)
  4. Technical depth / sponsor usage (20s)
  5. Impact + "with more time" (10s)
- `loom-script.md` — Longer narrated demo script for video submissions

**Key behaviour:**
- Lead with the PROBLEM, not the technology
- The first 30 seconds must hook judges who've seen 50 demos that day
- Include specific "say this" and "show this" cues in the demo script
- Reference actual features built (read from build progress in vault)
- Include sponsor callouts naturally ("we used [Sponsor X] to handle [specific thing] because...")
- The "with more time" section should come from scope-cutter's stretch goals

#### 10. demo-script

**Purpose:** Generate the actual click-by-click demo flow — what to show on screen.

**Inputs:** Built project state, MVP spec

**Outputs (written to vault `05-pitch/`):**
- Appended to or separate from the pitch scripts
- Step-by-step: "Open the app → click X → show Y → explain Z"
- Timing per step
- Backup plan if something breaks during demo
- What to have pre-loaded / pre-configured

**Key behaviour:**
- Optimise for judges who are tired — the first 30 seconds must be visually impressive
- Include a "wow moment" — the single most impressive thing the project does
- Suggest what to have open in tabs before starting
- Include recovery steps: "if the API call fails, show this fallback"
- For Loom recordings: suggest camera position, screen layout, narration pacing

#### 11. sponsor-report

**Purpose:** Document how each sponsor tool was used, for sponsor-specific prize categories.

**Inputs:** Sponsor playbook, build progress, decisions log — all from vault

**Outputs (written to vault `05-pitch/`):**
- `sponsor-report.md` — For each sponsor used:
  - What the tool is
  - How it was integrated (specific feature/component)
  - Why it was chosen over alternatives
  - What it enabled that wouldn't have been possible without it
  - Code references (file paths, key functions)

**Key behaviour:**
- This is specifically for sponsor prize submissions — many hackathons have "Best use of [Sponsor]" categories
- Frame each sponsor's usage as deliberate and strategic, not superficial
- Include enough technical detail to impress sponsor engineers who may be judging
- If a sponsor was planned but not integrated, note it honestly in "with more time"

### Phase 6: Post-Hackathon

#### 12. readme-gen

**Purpose:** Generate a polished GitHub README for the hackathon project.

**Inputs:** All vault content

**Outputs:** README.md content (user copies to their project repo)

**Key behaviour:**
- Structure: Problem → Solution → Demo (video embed or GIF) → Architecture → Tech Stack → Setup → Team
- Include badges (tech stack, license)
- Reference sponsor tools prominently
- Make it star-worthy — this is the project's public face
- Include a "Built at [Hackathon Name]" section with any prizes won

#### 13. retro

**Purpose:** Structured retrospective for learning.

**Inputs:** All vault content, user reflection

**Outputs (written to vault `06-post/`):**
- `retro.md`:
  - What went well
  - What didn't go well
  - What to do differently next time
  - Key learnings (technical and strategic)
  - Time management assessment
  - Sponsor integration assessment

#### 14. linkedin-writeup

**Purpose:** Draft a LinkedIn post about the hackathon experience.

**Inputs:** All vault content, retro

**Outputs (written to vault `06-post/`):**
- `linkedin-draft.md` — A post following the structure and voice guidelines from Usman's linkedin-post skill (if available), or a solid default template:
  - Hook with the result/outcome
  - The problem tackled
  - What was built
  - Key learnings
  - CTA asking about others' hackathon experiences

### Orchestrator

#### 15. lockdin-engine

**Purpose:** Chain all 6 phases with human-in-the-loop approval at each gate.

**Behaviour:**
1. Ask which phase to start from (default: Phase 1)
2. Run each skill in the phase sequentially
3. After each phase, present a summary and ask for approval to continue
4. At the Phase 3 → Phase 4 boundary, offer GSD handoff: "Ready to start building. Want to initialise GSD with your task breakdown?"
5. Track overall progress
6. Can be re-entered at any phase (e.g. user comes back after building and wants to run Phase 5)

---

## Vault Template Details

Each file in `vault-template/` should have:
- YAML frontmatter with `title`, `phase`, `status` (empty/in-progress/complete)
- A brief description of what goes in the file
- Placeholder sections that the skills fill in
- Obsidian-style `[[wikilinks]]` to related files where appropriate

Example `vault-template/01-sponsors/_sponsor-template.md`:
```markdown
---
title: "Sponsor: {NAME}"
phase: 1-intel
status: empty
---

# {Sponsor Name}

## What they offer
<!-- API / SDK / MCP / Platform / Credits -->

## Pre-built Skills & Tooling
<!-- MCP server: name, install command, source URL -->
<!-- Claude Code skill: name, install command, source URL -->
<!-- Cursor rules: repo URL -->
<!-- Official AI integrations: links -->
<!-- Community wrappers or starter kits: links -->
<!-- If nothing found, note "None found — raw API integration required" -->

## Signup & API Key
<!-- Step-by-step signup process -->
<!-- API key location -->

## Pre-built Tooling
<!-- MCP server: name, install command, what it provides -->
<!-- Claude Code skill: name, install command -->
<!-- Cursor rules: repo link -->
<!-- Official SDK: package name, language -->
<!-- Community wrappers: links -->
<!-- Fastest integration path: e.g. "install MCP → 3 tool calls" -->

## Quick Start
<!-- Minimal code to get started -->
<!-- Link to official quickstart -->

## Integration Ideas
<!-- Non-obvious ways to use this in a hackathon project -->

## Gotchas
<!-- Free tier limits, common errors, things that waste time -->

## Links
- Docs: 
- GitHub: 
- MCP Server (if exists): 

## Related
- [[sponsor-playbook]]
- [[chosen-idea]]
```

---

## GSD Config Details

`gsd-config/hackathon-profile.json`:
```json
{
  "granularity": "coarse",
  "git": {
    "commits": "atomic",
    "isolation": "none"
  },
  "workflow": {
    "discuss_phase": "brief",
    "research_phase": "skip",
    "plan_phase": "standard",
    "verify_phase": "quick"
  },
  "notes": "Hackathon mode — speed over thoroughness. Plans should be atomic (max 3 tasks each). Verify quickly — working demo beats perfect code. Reference the Obsidian vault at ../vault-template/ for project context, sponsor docs, and architecture decisions."
}
```

`gsd-config/HACKATHON-RULES.md`:
```markdown
# Hackathon GSD Rules

## Time is the constraint
- Every task must be completable in under 30 minutes
- If a task takes longer than estimated, flag it — the build-coach skill can help decide whether to cut scope
- Prefer working ugly over perfect broken

## Sponsor integration
- Check the Obsidian vault at `01-sponsors/` for API docs and setup guides before implementing
- Each sponsor integration should be a separate task with its own commit

## Demo-readiness
- Every feature must be demoable, not just functional
- Include a manual smoke test in verification: "can I show this to a judge?"
- Happy path first, error handling second

## Git hygiene
- Atomic commits with clear messages
- Judges may review git history — make it tell a story
```

---

## CLAUDE.md (Root)

```markdown
# Lockdin — Hackathon Winning Toolkit

This repository contains skills for winning hackathons. Each skill in `skills/` handles a specific phase of the hackathon lifecycle.

## Quick Start
1. Copy `vault-template/` to create your hackathon's Obsidian vault
2. Run the `lockdin-engine` skill to start the guided workflow
3. Or run individual skills directly (e.g. `idea-engine` if you just need help with ideation)

## Skill Chain
Phase 1 (Intel): hackathon-ingest → sponsor-research → team-profile
Phase 2 (Strategy): idea-engine → scope-cutter  
Phase 3 (Planning): task-splitter → setup-checklist
Phase 4 (Build): build-coach (+ GSD for execution)
Phase 5 (Pitch): pitch-writer → demo-script → sponsor-report
Phase 6 (Post): readme-gen → retro → linkedin-writeup

## Vault
All skills read from and write to the Obsidian vault. The vault is the shared memory across all phases.

## GSD Integration
For the build phase, install GSD (`npx get-shit-done-cc --claude --local`) and use the config in `gsd-config/` for hackathon-optimised settings.
```

---

## README.md Spec

The README should be compelling and well-structured. Include:

1. **Hero section** — Name, tagline ("Lock in. Ship. Win."), one-paragraph description
2. **The problem** — Most hackathon teams waste time on the wrong things. No structured workflow exists for participants.
3. **What Lockdin does** — 6-phase workflow from brief to victory post
4. **Quick start** — Clone, copy vault, run engine
5. **Architecture diagram** — Text-based diagram showing the three layers (skills → Obsidian → GSD)
6. **Skill reference table** — All 15 skills with one-line descriptions
7. **Works with** — Claude Code, Cursor, Windsurf, Codex, ChatGPT (with system prompt)
8. **Built by** — Usman Jameel, SWE @ Luca AI, 2/2 hackathon wins. Links to LinkedIn and GitHub.
9. **Examples** — Link to the RSAC PhishGuard worked example
10. **Contributing** — How to add skills, improve existing ones
11. **License** — MIT

Tone: Direct, confident, zero fluff. Match Usman's voice — practical, specific, no corporate speak.

---

## Key Principles for All Skills

1. **Write to the vault.** Every skill that produces output must write it as markdown to the appropriate vault directory. This is how context persists across phases.
2. **Read from the vault.** Skills in later phases should reference earlier outputs via vault paths, not ask the user to re-provide information.
3. **Be opinionated.** These skills encode hackathon-winning strategy. They should push back on bad ideas, enforce scope discipline, and prioritise demo-readiness.
4. **Speed over perfection.** This is a hackathon toolkit. Every instruction should reflect time pressure. No lengthy ceremonies.
5. **Problem-first.** The recurring theme across all skills: the problem you're solving matters more than the technology you're using.
6. **Sponsor awareness.** Sponsor tool usage is a consistent thread — from research through build through pitch. Multiple skills reference the sponsor playbook.
7. **Cross-tool compatible.** Skills are markdown files. They work in Claude Code natively, in Cursor as rules, and can be consolidated into a system prompt for ChatGPT.

---

## What to Build First

Suggested build order:
1. Repository structure (all directories and empty files)
2. README.md
3. CLAUDE.md and .cursorrules
4. Vault template (all placeholder files with frontmatter)
5. hackathon-ingest skill (the entry point)
6. sponsor-research skill
7. idea-engine skill (the crown jewel — spend the most time here)
8. scope-cutter skill
9. task-splitter and setup-checklist
10. build-coach skill (with GSD integration notes)
11. pitch-writer and demo-script skills
12. sponsor-report skill
13. readme-gen, retro, linkedin-writeup skills
14. lockdin-engine orchestrator
15. GSD config files
16. chatgpt-system-prompt.md (consolidated version)
17. RSAC PhishGuard example (populate from Usman's real experience)
18. Final review and polish

---

## Author Context

This is being built by Usman Jameel (@UJameel on GitHub). Key context for the build:
- SWE at Luca AI (5-person AI startup)
- Won at both hackathons attended (OpenClaw hackathon, RSAC 2026 Deep Agents)
- Built extensive Claude Code skill systems before (LinkedIn content engine with 10+ skills)
- Uses Python exclusively (not Golang)
- Skill files mount at `/mnt/skills/[public|user]/[skill-name]/SKILL.md` in Claude Code
- Values: direct, no fluff, practical, specific
- This repo will be posted on LinkedIn and submitted to GitHub marketplace