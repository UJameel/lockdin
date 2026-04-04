<!-- LOCKDIN -->
<div align="center">

```
██╗      ██████╗  ██████╗██╗  ██╗███████╗██████╗     ██╗███╗   ██╗
██║     ██╔═══██╗██╔════╝██║ ██╔╝██╔════╝██╔══██╗    ██║████╗  ██║
██║     ██║   ██║██║     █████╔╝ █████╗  ██║  ██║    ██║██╔██╗ ██║
██║     ██║   ██║██║     ██╔═██╗ ██╔══╝  ██║  ██║    ██║██║╚██╗██║
███████╗╚██████╔╝╚██████╗██║  ██╗███████╗██████╔╝    ██║██║ ╚████║
╚══════╝ ╚═════╝  ╚═════╝╚═╝  ╚═╝╚══════╝╚═════╝     ╚═╝╚═╝  ╚═══╝
```

**The hackathon operating system. Built by winners, for winners.**

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![Skills](https://img.shields.io/badge/Skills-15-blueviolet)](./skills)
[![Claude Code](https://img.shields.io/badge/Claude_Code-Native-orange)](https://claude.ai/code)
[![Hackathons Won](https://img.shields.io/badge/Hackathons_Won-2%2F2-brightgreen)](./examples)
[![PRs Welcome](https://img.shields.io/badge/PRs-Welcome-blue)](./CONTRIBUTING.md)
[![Works With](https://img.shields.io/badge/Also_Works_With-Cursor_%7C_Windsurf_%7C_ChatGPT-lightgrey)](#works-with)

[Quick Start](#quick-start) · [How It Works](#how-it-works) · [Skill Reference](#skill-reference) · [Real Results](#real-results) · [Contributing](#contributing)

</div>

---

> *Most teams waste the first 3 hours of a hackathon. Lockdin skips all of that.*

Two hackathons. Two wins. This is the system that made it happen — a structured, AI-powered workflow that takes you from "here's the brief" to "here's our winning demo" without the usual chaos.

---

## The Problem

Most hackathon teams fail in the same ways:

- **They jump into code** without properly parsing the brief or understanding judging criteria
- **They ignore sponsor tools** until 30 minutes before the deadline — then scramble to bolt them on
- **They build features nobody can demo** because scope was never ruthlessly cut
- **They write the pitch in the car** on the way to the presentation room

No structured workflow exists for hackathon *participants*. Every resource out there is either a scattered blog post, a generic idea generator, or a tool built for organisers — not builders.

Lockdin fixes this.

---

## How It Works

Three layers, working in concert:

```
┌──────────────────────────────────────────────────────────────────────┐
│                        15 Claude Code Skills                          │
│              one skill per workflow step — chained together           │
├──────────────────────────────────────────────────────────────────────┤
│                     Obsidian Knowledge Vault                          │
│          shared memory that persists context across all phases        │
├──────────────────────────────────────────────────────────────────────┤
│                         GSD Build Engine                              │
│           execution layer that keeps you on-task during the build     │
└──────────────────────────────────────────────────────────────────────┘
```

### The 6-Phase Workflow

| Phase | Skills | What Happens |
|-------|--------|--------------|
| **1. Intel** | `hackathon-ingest` → `sponsor-research` → `team-profile` | Parse the brief, research every sponsor's tools, map your team's capabilities |
| **2. Strategy** | `idea-engine` → `scope-cutter` | Generate winning ideas validated against judging criteria, ruthlessly cut to MVP |
| **3. Planning** | `task-splitter` → `setup-checklist` | Break MVP into timed tasks, allocate across team, pre-flight everything |
| **4. Build** | `build-coach` + GSD | Time-aware coaching during the build — GSD handles execution and context drift |
| **5. Pitch** | `pitch-writer` → `demo-script` → `sponsor-report` | Write the pitch, script every demo click, document sponsor tool usage |
| **6. Post** | `readme-gen` → `retro` → `linkedin-writeup` | Polish the repo, capture learnings, draft the victory post |

Every skill reads from and writes to the Obsidian vault. **Context flows forward. Nothing gets lost.**

---

## Quick Start

```bash
# Clone and install in one command
git clone https://github.com/UJameel/lockdin.git && cd lockdin && ./install.sh
```

The install script copies all 15 skills to `~/.claude/skills/` — they're available globally in Claude Code immediately.

```bash
# Set up your hackathon vault
cp -r vault-template ~/my-hackathon-vault

# Open the vault in Obsidian, then fire up the engine
/lockdin-engine
```

That's it. The engine guides you through every phase with approval gates. Or jump directly to any phase you need.

### Jump to a Specific Phase

```
# Already have a brief? Skip Intel.
"Run lockdin-engine from phase 2"

# Just need pitch help?
/pitch-writer

# Just need to cut scope?
/scope-cutter
```

### Other Editors

| Editor | Setup |
|--------|-------|
| **Cursor / Windsurf** | Copy `.cursorrules` to your project root |
| **ChatGPT / Codex** | Paste `chatgpt-system-prompt.md` as your system prompt |
| **Claude Code** | Native — skills are auto-detected from `~/.claude/skills/` |

---

## Skill Reference

| # | Skill | Phase | What It Does |
|---|-------|-------|--------------|
| 1 | `hackathon-ingest` | Intel | Parses the hackathon brief into structured data — timeline, judging criteria, format |
| 2 | `sponsor-research` | Intel | Researches every sponsor's tools, finds pre-built MCPs/SDKs, rates integration effort |
| 3 | `team-profile` | Intel | Captures team capabilities to enable smart task allocation downstream |
| 4 | `idea-engine` | Strategy | Generates and validates ideas against judging criteria, team skills, and sponsor tools |
| 5 | `scope-cutter` | Strategy | Splits idea into MVP (must demo) vs stretch (mention in pitch) — ruthlessly |
| 6 | `task-splitter` | Planning | Breaks MVP into tasks with time estimates, dependencies, and team assignments |
| 7 | `setup-checklist` | Planning | Pre-flight: API keys, env vars, boilerplate, deployment, all resolved before a line of code |
| 8 | `build-coach` | Build | Time-aware advisor — checks in periodically, flags scope creep, tells you when to stop |
| 9 | `pitch-writer` | Pitch | Generates 30-second, 3-minute, and Loom pitch scripts tailored to judging criteria |
| 10 | `demo-script` | Pitch | Click-by-click demo flow with exact timing and backup plans for live failures |
| 11 | `sponsor-report` | Pitch | Documents sponsor tool usage for prize submissions — what you used and why it mattered |
| 12 | `readme-gen` | Post | Generates a polished, star-worthy README for your project repo |
| 13 | `retro` | Post | Structured retrospective — what worked, what didn't, what to do differently next time |
| 14 | `linkedin-writeup` | Post | Drafts the LinkedIn victory post while the win is still fresh |
| 15 | `lockdin-engine` | All | Orchestrator that chains all phases with approval gates — the entry point |

---

## Works With

<div align="center">

| Tool | Support | How |
|------|---------|-----|
| **Claude Code** | Native | Skills auto-detected from `~/.claude/skills/` |
| **Cursor** | Full | Via `.cursorrules` |
| **Windsurf** | Full | Via rules file |
| **ChatGPT** | Consolidated | Via `chatgpt-system-prompt.md` |
| **Codex** | Consolidated | Via `chatgpt-system-prompt.md` |

</div>

---

## Real Results

### Hackathon 1 — Shopify Competitor Monitor

> **Event:** OpenClaw Hack Day · March 2026  
> **Result:** 🥇 Best Use of Contextual AI  
> **What we built:** A tool that monitors competitor Shopify stores and surfaces actionable insights using Contextual AI's RAG platform.

Lockdin phases used: All 6. The sponsor-research skill surfaced the Contextual AI MCP before the hackathon started — we walked in with the integration half-done.

**Repo:** [UJameel/shopify-competitor-monitor](https://github.com/UJameel/shopify-competitor-monitor)

---

### Hackathon 2 — Sift

> **Event:** Deep Agents Hackathon · RSAC 2026  
> **Result:** 🥈 2nd Best Use of Bland AI + 🥈 2nd Best Use of Airbyte  
> **What we built:** An AI-powered tool that sifts through data using voice agents and data pipelines to surface what actually matters.

Lockdin phases used: All 6. The scope-cutter skill kept us from building three extra features that would have killed the demo.

**Repo:** [UJameel/Sift](https://github.com/UJameel/Sift) · **Demo:** [Watch on Loom](https://www.loom.com/share/25b3ea2ae37e4857afc8ac96c3f7ecff)

---

## The Vault

Every skill writes to a structured Obsidian vault. After a hackathon, you have a complete record:

```
my-hackathon-vault/
├── 00-brief/           # Parsed brief, judging criteria, timeline
├── 01-sponsors/        # Sponsor research, integration playbooks
├── 02-strategy/        # Idea candidates, chosen idea, MVP spec
├── 03-planning/        # Task breakdown, team allocation, setup checklist
├── 04-build/           # Progress log, decisions made, debug notes
├── 05-pitch/           # Elevator pitch, demo script, Loom script, sponsor report
└── 06-post/            # README draft, retrospective, LinkedIn draft
```

This vault becomes your institutional memory. Run `/retro` and it knows exactly what happened at every phase.

---

## GSD Integration

For the build phase, Lockdin optionally hands off to **GSD** (Get Shit Done) — an execution engine built for Claude Code.

```bash
# Install GSD
npx get-shit-done-cc --claude --local

# Copy the hackathon-optimised config
cp gsd-config/hackathon-profile.json .planning/config.json

# Initialise
/gsd:new-project
```

GSD handles task execution, context management, and commit discipline during the build. `build-coach` handles the hackathon-specific layer: time pressure, scope decisions, and sponsor tracking.

---

## Contributing

Want to improve a skill or add a new phase?

1. Fork the repo
2. Skills live in `skills/{skill-name}/SKILL.md`
3. Follow the existing format: YAML frontmatter → step-by-step workflow → vault path references
4. Keep skills under 500 lines — if it's bigger, split it
5. Test it on a real (or simulated) hackathon brief before submitting
6. Open a PR

### Ideas for New Skills

- `team-finder` — Find and recruit teammates before the event
- `sponsor-outreach` — Email templates for sponsor tool access
- `post-mortem-analyzer` — Deep retrospective with pattern detection across multiple hackathons
- `hackathon-calendar` — Scout and rate upcoming hackathons

---

## Built By

**Usman Jameel** — SWE @ [Luca AI](https://www.luca.ai) · 2 hackathons entered, 2 won.

[![GitHub](https://img.shields.io/badge/GitHub-UJameel-black?logo=github)](https://github.com/UJameel)
[![LinkedIn](https://img.shields.io/badge/LinkedIn-usmanjameel1-blue?logo=linkedin)](https://www.linkedin.com/in/usmanjameel1/)

---

## License

```
MIT License

Copyright (c) 2026 Usman Jameel

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
```

---

<div align="center">

**Lock in. Ship. Win.**

*If this helped you win something, open a PR and add it to [Real Results](#real-results).*

</div>
