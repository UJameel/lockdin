---
title: Sift — Chosen Idea
hackathon: Deep Agents Hackathon
---

# Chosen Idea: Sift

## Elevator Pitch
An AI monitoring agent that watches GitHub, Hacker News, and Reddit for product feedback, analyzes severity, and calls you when something's critical.

## Problem Statement
- **Who has this problem:** Early-stage startup teams (engineers, PMs, founders)
- **Why it's painful:** Critical feedback is scattered across platforms. A GitHub issue about data loss sits unread for days while users churn.
- **Why current solutions fail:** Existing monitoring tools are either too broad (alert fatigue) or too narrow (only one platform). None analyze severity or take action.

## Solution
Sift connects to your feedback channels via Airbyte, uses GPT-4o to analyze each signal's severity and urgency, and escalates through the right channel — Slack for low severity, phone call for critical issues.

## Sponsor Integration

| Sponsor | Feature | Why This Sponsor |
|---------|---------|-----------------|
| Airbyte | Data ingestion from 3 platforms | Replaced 3 custom scrapers with maintained connectors |
| Bland AI | Voice alerts for critical issues | Phone calls cut through notification noise |
| Ghost | Fork simulation for threshold testing | Safe experimentation without affecting production |

## Why Judges Would Care
1. **Real problem** — every startup founder has lost sleep over missed feedback
2. **Working E2E demo** — from signal ingestion to phone call, all live
3. **Meaningful sponsor usage** — each tool genuinely enables the solution
4. **Solo build in 5 hours** — demonstrates what's possible with the right tooling (Claude Code + GSD)

## Problem Clarity Score: 9/10
"Your users are telling you your product is broken, but the signal is buried in GitHub issues nobody reads. Sift watches everything and calls you when it matters." — easily explained in 30 seconds.
