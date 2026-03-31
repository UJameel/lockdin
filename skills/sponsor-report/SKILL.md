---
name: sponsor-report
description: "Document how each sponsor tool was used for prize category submissions. Frames usage as deliberate and strategic — not superficial. Run after demo-script."
---

# Sponsor Report

Document how each sponsor tool was used, specifically for sponsor prize category submissions. Many hackathons have "Best use of [Sponsor]" categories — this report is how you win those.

## Trigger

Run after `demo-script` or when preparing prize submissions. This is specifically for sponsor-specific prizes.

## Inputs

Read from vault:
- `01-sponsors/sponsor-playbook.md` — Which sponsors were targeted
- `01-sponsors/sponsor-{name}.md` — Detailed sponsor notes
- `04-build/progress-log.md` — What was actually built
- `04-build/decisions.md` — Why certain technical choices were made

## Workflow

### Step 1: Inventory Sponsor Usage

Ask:

> Which sponsors did you actually integrate? For each one, what does it do in your project?

Or read from progress-log and decisions.md.

### Step 2: Write Report for Each Sponsor

Write to `vault-template/05-pitch/sponsor-report.md`:

For each sponsor used:

```markdown
## {Sponsor Name}

### What It Is
{One sentence — what the sponsor's tool does}

### How We Integrated It
{Specific feature or component where it's used}
{What it does in the project — be specific}

### Why We Chose It
{Why this tool over alternatives — genuine reasons}
{What it enables that wouldn't have been possible without it}

### Technical Details
{Code references: file paths, key functions, API endpoints used}
{Which features of the tool were used}
{Any creative or non-obvious usage}

### Impact
{What the project would look like without this tool}
{Specific value it adds to the user experience}
```

### Step 3: Frame the Narrative

For each sponsor report, ensure:

- **Usage is deliberate, not superficial.** "We chose {tool} because {genuine reason}" — not "we used it because they're a sponsor."
- **Technical depth is present.** Sponsor engineers judge their own prize. They want to see you understood and leveraged the tool properly.
- **Creative usage is highlighted.** If you used the tool in a non-obvious way, call it out explicitly.
- **Impact is clear.** What does this sponsor's tool enable that alternatives don't?

### Step 4: Handle Unintegrated Sponsors

For sponsors that were planned but not integrated:

```markdown
## Planned But Not Integrated

### {Sponsor Name}
**What we planned:** {Integration plan from mvp-spec}
**Why it didn't make it:** {Honest reason — time, complexity, scope cut}
**With more time:** {How we would have integrated it}
```

Be honest. Judges respect honesty about scope management more than they respect superficial integrations.

### Step 5: Summary

```
Sponsors integrated: {count}
Sponsors with creative usage: {count}
Sponsors planned but cut: {count}

Vault updated:
- 05-pitch/sponsor-report.md ✓

This report feeds into prize submissions on Devpost and in your pitch.

Next: Run `readme-gen` to create a polished GitHub README.
```

## Key Principles

- **Sponsor engineers judge their own prize.** They know their tool. They can tell if you actually used it or just called one endpoint.
- **Frame usage as strategic.** Explain why you chose it, not just that you used it.
- **Creative usage wins.** Using a data pipeline tool for something other than basic ETL catches attention.
- **Include code references.** Point to specific files and functions. Make it easy for judges to verify.
- **Honest about cuts.** If a sponsor was planned but didn't make it, say so. Don't pretend.

## Next Skill

→ `readme-gen` — Generate a polished GitHub README for the project.
