---
name: sponsor-research
description: "Research every hackathon sponsor's tools, APIs, and pre-built integrations. Finds MCP servers, Claude skills, and SDKs so you can integrate fast. Run after hackathon-ingest."
---

# Sponsor Research

For each sponsor, research their tools/APIs/SDKs and create an actionable setup guide. This is where you find the shortcuts that save hours during the build.

## Trigger

Run after `hackathon-ingest` when you have a sponsor list. Also runs if the user provides a sponsor list directly.

## Inputs

- Sponsor list from `vault-template/01-sponsors/sponsor-playbook.md` or `00-brief/hackathon-overview.md`
- Or directly from the user

## Workflow

### Step 1: Identify Sponsors

If sponsors aren't already extracted, ask:

> List the hackathon sponsors. Include any that offer prizes, APIs, credits, or tools — even if they seem minor.

### Step 2: Research Each Sponsor

**IMPORTANT: Use web search for every sponsor.** Do NOT rely on training data for:
- API endpoints and signup flows
- Pricing and free tier limits
- SDK versions and install commands
- MCP server availability

For each sponsor, research and write to `vault-template/01-sponsors/sponsor-{name}.md` (use the template from `_sponsor-template.md`):

#### 2a. What They Offer
- API, SDK, MCP server, platform, credits, or combination
- What it actually does (one sentence)

#### 2b. Pre-built Skills & Tooling (CRITICAL)
Search aggressively for existing integrations:

**MCP Servers:**
- Search mcp.so for `{sponsor name}`
- GitHub search: `{sponsor} MCP server`
- npmjs.com: search for `{sponsor} mcp`
- Check awesome-mcp-servers list

**Claude Code Skills:**
- Check OpenClaw skills registry at openclaw.com
- GitHub search: `{sponsor} claude skill`
- Check awesome-claude-code list

**Cursor / Windsurf Rules:**
- GitHub search: `{sponsor} .cursorrules`
- GitHub search: `{sponsor} cursor rules`

**Official AI Integrations:**
- Check sponsor's own GitHub org for AI/LLM tooling
- Check sponsor docs for "AI", "LLM", or "agent" sections

**SDKs & Wrappers:**
- Official SDKs (Python preferred — note install command)
- Community-built wrappers
- Starter kits or hackathon-specific repos from previous events

**If a pre-built MCP or skill exists:** Flag it prominently. This dramatically reduces integration effort.

Example:
```markdown
## Pre-built Skills & Tooling
- **MCP Server:** `@contextual-ai/mcp-server` — install via `npx @contextual-ai/mcp-server`
  - Provides: document search, RAG queries, knowledge base management
  - Source: https://github.com/contextual-ai/mcp-server
- **Claude Skill:** None found
- **Cursor Rules:** None found
- **Official SDK:** `pip install contextual-ai` (Python)
- **Fastest path:** Install MCP server → 3 tool calls to get RAG working
```

#### 2c. Signup & API Key
- Step-by-step signup process
- Where to find the API key after signup
- Whether approval/waitlist is needed (flag prominently if yes)
- Hackathon-specific signup links if available

#### 2d. Quick Start
- Minimal code to verify the integration works
- Link to official quickstart docs

#### 2e. Integration Ideas
- Non-obvious ways to use the tool in a hackathon project
- Creative combinations with other sponsors
- What would impress the sponsor's engineers (who are often judging)

#### 2f. Gotchas
- Free tier rate limits
- Common errors and how to fix them
- Things that waste time (e.g., slow approval processes, flaky APIs)
- Known issues

### Step 3: Build the Playbook

Write to `vault-template/01-sponsors/sponsor-playbook.md`:

```markdown
# Sponsor Playbook

| Sponsor | What They Offer | Pre-built Skills/MCPs | API Key? | Integration Effort | Judge Impact |
|---------|-----------------|----------------------|----------|-------------------|--------------|
| {name}  | {summary}       | {MCP/skill/none}     | Yes/No   | Low/Med/High      | Low/Med/High |
```

**Integration effort ratings:**
- **Low:** Pre-built MCP or skill exists, or excellent SDK with quickstart
- **Medium:** Good SDK but requires custom integration code
- **High:** Raw API only, poor docs, or complex auth flow

**Judge impact ratings:**
- **High:** Sponsor has a dedicated prize category
- **Medium:** Sponsor is prominent but no dedicated prize
- **Low:** Minor sponsor, unlikely to affect judging

### Step 4: Flag Sponsors Requiring Action

Warn about sponsors that need early action:
- Approval/waitlist required — apply NOW
- Credits need to be claimed — do it before the hackathon
- Complex signup process — budget 30min for this

### Step 5: Suggest Creative Combinations

Based on the sponsor landscape, suggest 2-3 non-obvious ways to combine sponsors:

> "Combine {Sponsor A}'s data pipeline with {Sponsor B}'s AI to build something neither could do alone. Judges love seeing sponsors used together creatively."

### Step 6: Summary

```
Sponsors researched: {count}
Pre-built MCPs/skills found: {count} — these are your shortcuts
API keys needed: {list}
Sponsors requiring early action: {list}

Vault updated:
- 01-sponsors/sponsor-{name}.md (×{count}) ✓
- 01-sponsors/sponsor-playbook.md ✓

Next: Run `team-profile` to capture team capabilities.
```

## Key Principles

- **Web search is mandatory.** Training data is stale. Always verify API endpoints, pricing, and signup flows with live search.
- **Find the shortcuts.** An existing MCP server can save 2-3 hours of integration work. Search aggressively.
- **Rate honestly.** Integration effort and judge impact ratings drive strategy. Be accurate, not optimistic.
- **Think like a judge.** Sponsor engineers judge their own prize category. They want to see their tool used in a way that showcases its strengths — not a superficial "we called one endpoint" integration.
- **Flag blockers early.** Approval-gated sponsors have killed hackathon plans. Surface these immediately.

## Next Skill

→ `team-profile` — Capture team composition and capabilities.
