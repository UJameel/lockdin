# Lockdin

**Lock in. Ship. Win.**

A skills-based toolkit that takes hackathon participants from "here's the brief" to "here's our winning demo" through a structured 6-phase workflow. Built as a collection of Claude Code skills that also work with Cursor, Windsurf, Codex, and ChatGPT.

Two hackathons. Two wins. This is the system.

---

## The Problem

Most hackathon teams waste time on the wrong things. They jump into code without understanding the brief. They ignore sponsor tools until the last hour. They build features nobody can demo. They write their pitch 10 minutes before presenting.

No structured workflow exists for hackathon participants. The resources out there are scattered blog posts, generic idea generators, or tools built for organisers — not builders.

## What Lockdin Does

Lockdin is three layers working together:

```
┌─────────────────────────────────────────────────────┐
│                  15 Claude Code Skills               │
│         (the brain — one per workflow step)           │
├─────────────────────────────────────────────────────┤
│              Obsidian Knowledge Vault                 │
│     (the memory — persists context across phases)    │
├─────────────────────────────────────────────────────┤
│               GSD Build Engine                       │
│   (the executor — handles coding with zero drift)    │
└─────────────────────────────────────────────────────┘
```

**6 phases, 15 skills, one system:**

| Phase | Skills | What Happens |
|-------|--------|-------------|
| 1. Intel | `hackathon-ingest` → `sponsor-research` → `team-profile` | Parse the brief, research every sponsor's tools, map team capabilities |
| 2. Strategy | `idea-engine` → `scope-cutter` | Generate and validate ideas against judging criteria, ruthlessly cut to MVP |
| 3. Planning | `task-splitter` → `setup-checklist` | Break MVP into tasks, allocate across team, get API keys and boilerplate ready |
| 4. Build | `build-coach` (+ GSD) | Time-aware coaching during the build, GSD handles execution and context |
| 5. Pitch | `pitch-writer` → `demo-script` → `sponsor-report` | Write the pitch, script the demo click-by-click, document sponsor usage |
| 6. Post | `readme-gen` → `retro` → `linkedin-writeup` | Polish the repo, reflect on learnings, draft the victory post |

Every skill reads from and writes to the Obsidian vault. Context flows forward. Nothing gets lost.

## Quick Start

```bash
# Clone and install skills (one command)
git clone https://github.com/UJameel/lockdin.git && ./lockdin/install.sh

# Copy the vault template for your hackathon
cp -r lockdin/vault-template ~/my-hackathon-vault

# Open the vault in Obsidian, then in Claude Code:
/lockdin-engine
```

That's it. The install script copies all 15 skills to `~/.claude/skills/` so they're available globally in Claude Code. Run `/lockdin-engine` to start the guided workflow, or invoke any skill directly (e.g. `/idea-engine`).

### Other editors

**Cursor / Windsurf** — Copy `.cursorrules` to your project root. Reference individual skills from `skills/` as needed.

**ChatGPT / Codex** — Paste the contents of `chatgpt-system-prompt.md` as your system prompt. It's a condensed version of all 15 skills.

## Skill Reference

| # | Skill | Phase | What It Does |
|---|-------|-------|-------------|
| 1 | `hackathon-ingest` | Intel | Parses hackathon brief into structured data |
| 2 | `sponsor-research` | Intel | Researches sponsor tools, finds MCPs/skills, rates integration effort |
| 3 | `team-profile` | Intel | Captures team capabilities for task allocation |
| 4 | `idea-engine` | Strategy | Generates and validates ideas against judging criteria and sponsors |
| 5 | `scope-cutter` | Strategy | Splits idea into MVP (demo) vs stretch (mention in pitch) |
| 6 | `task-splitter` | Planning | Breaks MVP into tasks with time estimates and assignments |
| 7 | `setup-checklist` | Planning | Pre-flight checklist: API keys, env vars, boilerplate, deployment |
| 8 | `build-coach` | Build | Time-aware advisor that keeps you on track and flags when to stop coding |
| 9 | `pitch-writer` | Pitch | Generates 30s, 3min, and Loom pitch scripts |
| 10 | `demo-script` | Pitch | Click-by-click demo flow with timing and backup plans |
| 11 | `sponsor-report` | Pitch | Documents sponsor tool usage for prize submissions |
| 12 | `readme-gen` | Post | Generates a polished, star-worthy GitHub README |
| 13 | `retro` | Post | Structured retrospective for learning |
| 14 | `linkedin-writeup` | Post | Drafts a LinkedIn post about the hackathon experience |
| 15 | `lockdin-engine` | All | Orchestrator that chains all phases with approval gates |

## Works With

- **Claude Code** — Native skill detection from `skills/` directory
- **Cursor** — Via `.cursorrules` file
- **Windsurf** — Via rules file
- **Codex / ChatGPT** — Via `chatgpt-system-prompt.md` consolidated prompt

## Real Examples

### Hackathon 1: Shopify Competitor Monitor
**Event:** OpenClaw Hack Day (March 2026)
**Result:** Best Use of Contextual AI
**What:** A tool that monitors competitor Shopify stores and surfaces actionable insights using Contextual AI's RAG platform.
**Repo:** [UJameel/shopify-competitor-monitor](https://github.com/UJameel/shopify-competitor-monitor)

### Hackathon 2: Sift
**Event:** Deep Agents Hackathon (RSAC 2026)
**Result:** 2nd Best Use of Bland AI + 2nd Best Use of Airbyte
**What:** An AI-powered tool that sifts through data using voice agents and data pipelines to surface what matters.
**Repo:** [UJameel/Sift](https://github.com/UJameel/Sift)
**Demo:** [Watch on Loom](https://www.loom.com/share/25b3ea2ae37e4857afc8ac96c3f7ecff)

## Built By

**Usman Jameel** — SWE @ [Luca AI](https://www.luca.ai), 2/2 hackathon wins.

- [GitHub](https://github.com/UJameel)
- [LinkedIn](https://www.linkedin.com/in/usmanjameel1/)

## Contributing

Want to improve a skill or add a new one?

1. Fork the repo
2. Skills live in `skills/{skill-name}/SKILL.md`
3. Follow the existing format: YAML frontmatter, step-by-step workflow, vault path references
4. Keep skills under 500 lines
5. Submit a PR

Ideas for new skills: `team-finder`, `sponsor-outreach`, `post-mortem-analyzer`, `hackathon-calendar`.

## License

MIT — use it, fork it, win with it.
