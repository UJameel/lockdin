---
title: "Deep Agents Hackathon — Brief"
hackathon: Deep Agents Hackathon (RSAC 2026)
date: 2026
result: "2nd Best Use of Bland AI, 2nd Best Use of Airbyte"
---

# Deep Agents Hackathon — Sift

## Hackathon Profile
- **Event:** Deep Agents Hackathon (RSAC 2026)
- **Format:** Hackathon
- **Prizes Won:** 2nd Best Use of Bland AI, 2nd Best Use of Airbyte
- **Built:** Solo in ~5 hours using Claude Code + GSD

## The Idea
An AI-powered monitoring agent for product feedback. Sift ingests signals from GitHub issues, Hacker News, and Reddit, analyzes severity, and takes action — from phone alerts to auto-generating PRs.

## Problem Statement
At early-stage startups, critical user feedback gets buried across platforms. A GitHub issue about data loss, a Hacker News thread about a security flaw, a Reddit complaint about broken features — these signals exist but nobody's watching all of them. By the time someone notices, users have already churned.

## Why This Won (2x)
Two sponsor prizes because each integration was genuinely useful, not superficial:
- **Airbyte** — Not just piping data, but using their connectors as the ingestion layer that made the whole system work
- **Bland AI** — Not a gimmick voice call, but a critical alert system for high-severity issues that need immediate attention

## The Architecture
1. **Airbyte** connectors ingest from GitHub issues, HN, Reddit
2. **GPT-4o** analyzes each signal: severity (1-10), category, sentiment
3. **Bland AI** voice agent calls when critical issues detected
4. **Feedback loop** — users add heuristic rules that improve future analysis
5. **PR generation** — reads repo, generates fix, opens GitHub PR automatically
6. **Ghost fork** pattern for what-if simulation at different thresholds

## Key Insight
"Context engineering is the real skill." The agent's effectiveness comes from quality context — past rules, signal metadata, outcome history — not the LLM model itself.

## Demo
https://www.loom.com/share/25b3ea2ae37e4857afc8ac96c3f7ecff
3:32 — Introduction → Analyzing Signals → Feedback Loop → Architecture

## Repo
https://github.com/UJameel/Sift
