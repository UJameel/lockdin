---
name: demo-script
description: "Script the exact click-by-click demo flow — what to show, when to show it, and what to do when things break. Optimised for tired judges. Run after pitch-writer."
---

# Demo Script

Generate the actual click-by-click demo flow — what to show on screen, in what order, with timing. This is the execution plan for the demo itself.

## Trigger

Run after `pitch-writer` or when finalising demo prep. Can also run standalone for demo rehearsal.

## Inputs

Read from vault:
- `05-pitch/3min-demo-script.md` — The pitch narrative
- `02-strategy/mvp-spec.md` — What was planned
- `04-build/progress-log.md` — What was actually built

## Workflow

### Step 1: Inventory Working Features

Ask:

> What's actually working right now? Be honest — I need to know what to include and what to skip.

Or read from progress-log if available.

### Step 2: Design the Demo Flow

Optimise for judges who are tired:

**Principle:** The first 30 seconds must be visually impressive. Front-load the wow moment.

```markdown
# Demo Flow

## Pre-Demo Setup
Open these tabs BEFORE your name is called:
1. {App URL — main page, logged in}
2. {App URL — the page that shows the wow moment, pre-loaded}
3. {Backup — local version if deployment fails}
4. {GitHub repo — open to README, in case asked}

## Screen Setup
- Browser: full screen, bookmarks bar hidden
- Font size: increased for visibility (Cmd+/Ctrl+ 2-3 times)
- Dark mode: {on/off — pick whichever shows content better}
- Notifications: OFF

## The Flow

### 0:00 - Start
**TAB:** {Tab 1 — main page}
**ACTION:** {What's visible — don't start with a blank form}

### 0:15 - First Interaction
**ACTION:** {Click/type — be specific}
**EXPECT:** {What appears on screen}
**IF FAILS:** {What to do — see Recovery section}

### 0:35 - The Wow Moment
**ACTION:** {The most impressive thing the project does}
**EXPECT:** {The result that makes judges lean forward}
**PAUSE:** Let the result land. Don't rush past it.

### 1:00 - Feature 2
**ACTION:** {Demonstrate the second feature}
**EXPECT:** {Result}

### 1:30 - Feature 3 (if applicable)
**ACTION:** {Demonstrate}
**EXPECT:** {Result}

### 2:00 - Sponsor Callout
**ACTION:** {Show where sponsor tools are used — can be in the UI or a brief code view}
**SAY:** "This is powered by {Sponsor} — {why we chose it}"

### 2:30 - Wrap Up
**ACTION:** {Return to main screen or show summary}
**SAY:** "With more time: {stretch goals}"
```

### Step 3: Identify the Wow Moment

Every demo needs one moment that makes judges react. Identify it:

```markdown
## The Wow Moment

**What:** {Specific action and result}
**When:** {Timestamp in the demo}
**Why it's impressive:** {What judges will think}
**Setup required:** {Any data or state needed for it to work}

Make sure this moment:
- Is visually obvious (not a console log)
- Happens in the first 60 seconds
- Can be understood without technical context
- Works reliably (test it 5 times)
```

### Step 4: Write Recovery Plans

Things break during demos. Plan for it:

```markdown
## Recovery Plans

| If This Breaks | Do This |
|----------------|---------|
| App won't load | Switch to Tab 3 (local backup) |
| API call fails | "Let me show the pre-recorded version" — have a screenshot or short clip |
| Data looks wrong | "Let me refresh" — if still wrong, skip to next feature |
| Demo data missing | Have pre-seeded data ready. Never demo with empty state. |
| Everything breaks | Walk judges through screenshots on your phone. Show the code. Explain what it does. |
```

General recovery rules:
- Never say "sorry" or "this usually works"
- Say "let me show you this instead" and move on
- Have screenshots of every key screen on your phone as last resort
- If the whole app is down, show the GitHub repo and walk through the code

### Step 5: Pre-Seeded Data

List all data that needs to exist before the demo starts:

```markdown
## Pre-Seeded Data

Before the demo, ensure:
- [ ] {User account exists and is logged in}
- [ ] {Sample data loaded — specific examples}
- [ ] {API calls have been made recently so results are cached / warm}
- [ ] {Any generated content is pre-generated}

Test the full demo path once before presenting.
```

### Step 6: Loom/Video Recording Tips

If recording a video submission:

```markdown
## Recording Tips

- Record in 1920x1080
- Use Loom's drawing tools to highlight key areas
- Camera: bottom-left, small circle — on for intro/outro, off during demo
- Record 2 takes minimum — use the better one
- Slight pause between sections (easier to watch)
- If something breaks during recording, stop and restart — don't fumble through
- Export at highest quality
- Watch it back: would you keep watching if you were a judge?
```

### Step 7: Summary

```
Demo flow: {count} steps, {total time}
Wow moment: {what it is} at {timestamp}
Recovery plans: {count} scenarios covered
Pre-seeded data: {count} items to set up

Vault updated:
- Demo flow added to 05-pitch/3min-demo-script.md ✓

REHEARSE THE DEMO AT LEAST TWICE. Seriously.

Next: Run `sponsor-report` to document sponsor usage for prize submissions.
```

## Key Principles

- **First 30 seconds are everything.** Tired judges decide in the first 30 seconds whether to pay attention. Front-load the impressive stuff.
- **Always have a backup.** Things break in live demos. Plan for it.
- **Pre-seed everything.** Never demo with empty state. Never demo a signup flow.
- **Test the full path.** Run through the exact demo flow end-to-end before presenting. E2E testing isn't optional.
- **Let the wow moment land.** Don't rush past your best feature. Pause. Let judges react.
- **Rehearse out loud.** Reading the script silently is different from saying it. Practice both.

## Next Skill

→ `sponsor-report` — Document sponsor tool usage for prize submissions.
