---
name: linkedin-writeup
description: "Draft a LinkedIn post about your hackathon experience. Leads with the result, shares real learnings, no corporate fluff. Run after retro."
---

# LinkedIn Writeup

Draft a LinkedIn post about the hackathon experience. This is how you turn a hackathon into career capital — visibility, network growth, and proof of execution.

## Trigger

Run after `retro` or whenever you want to write about the hackathon experience.

## Inputs

Read from vault:
- `00-brief/hackathon-overview.md` — Event details
- `02-strategy/chosen-idea.md` — What was built and why
- `04-build/progress-log.md` — The build journey
- `05-pitch/elevator-pitch.md` — The pitch angle
- `06-post/retro.md` — Learnings and results

## Workflow

### Step 1: Gather Details

Ask:
1. What was the result? (Won, placed, participated)
2. Any specific moments you want to highlight?
3. Anyone to tag? (Teammates, sponsors, organisers)
4. Any photos from the event?
5. What's your main takeaway — the one thing you'd tell someone about to do their first hackathon?

### Step 2: Draft the Post

Write to `vault-template/06-post/linkedin-draft.md`:

**Structure:**

```markdown
# LinkedIn Post Draft

## The Post

{Hook — lead with the result or a surprising insight. 1-2 sentences max.}

{The problem you tackled — make it relatable. 2-3 sentences.}

{What you built — brief, focus on impact not tech. 2-3 sentences.}

{Key learnings — the real stuff, not platitudes. 3-5 bullet points.}

{CTA — ask about others' experiences, invite conversation.}

---

## Tags
{@teammates, @sponsors, @organisers, @hackathon}

## Hashtags
#hackathon #{hackathon-name} #buildinpublic {relevant tech hashtags}

## Media
- [ ] Photo from the event
- [ ] Screenshot of the project
- [ ] Demo video link (Loom)
- [ ] Prize photo (if won)
```

**Voice guidelines:**
- Direct and confident, not humble-braggy
- Share real learnings, not "grateful for the opportunity"
- Specific > generic ("we integrated Contextual AI's RAG in 2 hours" > "we used AI")
- No corporate speak. No "leveraging synergies." No "excited to announce."
- Short paragraphs. Line breaks between thoughts. Easy to scan on mobile.

### Step 3: Quality Check

- [ ] Hook grabs attention in the first line
- [ ] Result/outcome is stated clearly
- [ ] Learnings are specific and actionable
- [ ] Tone is authentic, not performative
- [ ] Post is under 1500 characters (LinkedIn sweet spot)
- [ ] Tags are included for visibility
- [ ] CTA invites engagement
- [ ] Would you engage with this post if someone else wrote it?

### Step 4: Output

```
LinkedIn draft ready in 06-post/linkedin-draft.md.

Post it within 48 hours of the hackathon while people are still talking about it.

Tips:
- Post on Tuesday-Thursday morning for best engagement
- Reply to every comment in the first 2 hours
- Share the demo video as a follow-up post if this one does well
```

## Key Principles

- **Lead with the result.** "Won Best Use of X at Y Hackathon" or "Built Z in 24 hours" — hook immediately.
- **Be specific.** Specific details are credible and interesting. Vague claims are neither.
- **Real learnings only.** "I learned that the problem statement matters more than the code" is real. "Grateful for the experience" is filler.
- **No corporate voice.** Write like you talk. Short sentences. Direct.
- **Post quickly.** Within 48 hours. The conversation about the hackathon is happening now.

## This is the Last Skill

You've completed the full hackathon lifecycle. Review the entire vault for a complete record of your hackathon journey.
