---
name: setup-checklist
description: "Generate a pre-flight checklist so you're ready to code from minute one. API keys, env vars, boilerplate, deployment — all sorted before the clock starts. Run after task-splitter."
---

# Setup Checklist

Generate a pre-flight checklist so the team is ready to write code from minute one. Every minute spent on setup during the hackathon is a minute not spent building.

## Trigger

Run after `task-splitter` or before the hackathon starts. This is the last planning step before code.

## Inputs

Read from vault:
- `01-sponsors/sponsor-playbook.md` — Sponsor signup URLs and API key instructions
- `01-sponsors/sponsor-{name}.md` — Detailed setup guides per sponsor
- `02-strategy/mvp-spec.md` — Tech stack and architecture
- `03-planning/task-breakdown.md` — What needs to be built
- Team profile — Tools each person uses

## Workflow

### Step 1: Generate Checklist

Write to `vault-template/03-planning/setup-checklist.md`:

```markdown
# Setup Checklist

## Before the Hackathon

### Git & Repo
- [ ] Create GitHub repo with .gitignore for {tech stack}
- [ ] All team members have push access
- [ ] Branch strategy decided (main only for hackathons — keep it simple)
- [ ] README.md template in place

### API Keys & Accounts
```

For each sponsor from the playbook:

```markdown
#### {Sponsor Name}
- [ ] Account created at {signup URL from sponsor research}
- [ ] API key obtained — save as `{ENV_VAR_NAME}`
- [ ] Free tier limits noted: {limits from sponsor research}
- [ ] Smoke test: {minimal API call to verify key works}
```

```markdown
### Dependencies & Boilerplate
- [ ] {Framework} project scaffolded (`{init command}`)
- [ ] Core dependencies installed:
  - `{package}` — {purpose}
  - `{package}` — {purpose}
- [ ] Sponsor SDKs installed:
  - `{package}` — {sponsor name}
- [ ] MCP servers configured (if using Claude Code):
  - `{mcp server}` — {sponsor name}

### Environment
- [ ] `.env` file created from template below
- [ ] `.env` added to `.gitignore`
- [ ] All team members have a copy of `.env`

### Deployment
- [ ] Deployment target set up ({Vercel/Railway/Fly.io/etc.})
- [ ] Deploy pipeline tested with hello world
- [ ] Custom domain configured (if needed)
- [ ] Environment variables set in deployment platform

### Communication & Tools
- [ ] Team communication channel set up (Discord/Slack)
- [ ] Screen recording tool ready (Loom/OBS) for video submissions
- [ ] Obsidian vault copied from template and opened
```

### Step 2: Generate .env Template

```markdown
## .env Template

Copy this to `.env` and fill in values:

\`\`\`bash
# {Sponsor A}
{SPONSOR_A}_API_KEY=
{SPONSOR_A}_BASE_URL={url from sponsor research}

# {Sponsor B}
{SPONSOR_B}_API_KEY=
{SPONSOR_B}_SECRET=

# App
DATABASE_URL=
PORT=3000
NODE_ENV=development
\`\`\`
```

### Step 3: Suggest Boilerplate

Based on the tech stack in mvp-spec.md:

```markdown
## Starter Code

### Option A: {Framework} starter
\`\`\`bash
{scaffolding command}
\`\`\`

### Recommended structure:
\`\`\`
project/
├── src/
│   ├── {main entry}
│   ├── api/          # API routes
│   ├── services/     # Business logic
│   └── utils/        # Helpers
├── .env
├── .gitignore
└── README.md
\`\`\`
```

If relevant starter repos or templates exist, link them:
> "Consider starting from {repo URL} — it already has {feature} set up."

### Step 4: Smoke Tests

```markdown
## Smoke Tests

Run these BEFORE the hackathon starts to verify everything works:

### {Sponsor A}
\`\`\`python
# Quick test — should return 200
import requests
resp = requests.get("{api_url}/health", headers={"Authorization": f"Bearer {api_key}"})
print(resp.status_code)  # Should be 200
\`\`\`

### {Sponsor B}
\`\`\`python
# Quick test — should return data
from {sdk} import Client
client = Client(api_key="{key}")
result = client.ping()
print(result)  # Should not error
\`\`\`

### Deployment
\`\`\`bash
# Verify deployment works
curl https://{your-app}.vercel.app/health
\`\`\`
```

### Step 5: Summary

```
Checklist items: {count}
API keys needed: {count}
Dependencies to install: {count}
Smoke tests to run: {count}

Vault updated:
- 03-planning/setup-checklist.md ✓

All pre-flight checks done? You're ready to build.

Next: Start coding! Run `build-coach` for time-aware coaching during the build.
For GSD users: Initialize GSD with `gsd-config/hackathon-profile.json` for optimised build execution.
```

## Key Principles

- **Do setup BEFORE the hackathon.** Every minute counts. API keys, accounts, and boilerplate should be ready to go.
- **Smoke test everything.** API keys expire, free tiers have limits, SDKs have breaking changes. Verify before the clock starts.
- **Generate the .env template.** Don't rely on memory for environment variable names.
- **Reference sponsor research.** The signup URLs and quickstart guides are already in the vault. Point to them.
- **Keep boilerplate minimal.** Scaffold the project structure but don't over-engineer it. This is a hackathon.

## Next Skill

→ `build-coach` — Time-aware advisor during the build phase.
