---
title: Sponsor Integration Notes
hackathon: Deep Agents Hackathon
---

# Sponsor Integration Notes

## Airbyte (2nd Best Use)

**What they offer:** Open-source data integration platform with 300+ connectors.

**How we used it:** Airbyte connectors formed the ingestion layer — pulling signals from GitHub issues, Hacker News mentions, and Reddit posts into a unified pipeline. Without Airbyte, we'd have written 3 separate scrapers.

**Why judges cared:** We used Airbyte the way it's meant to be used — as a data pipeline — but for a creative use case (product feedback monitoring instead of typical ETL). The connectors saved hours of scraper development.

**Technical detail:** Configured 3 source connectors (GitHub, HN API, Reddit API) feeding into the analysis pipeline.

## Bland AI (2nd Best Use)

**What they offer:** AI voice agent platform — programmatic phone calls with natural conversation.

**How we used it:** When Sift detects a high-severity signal (>8/10), Bland AI's voice agent calls the team with a summary: "Critical issue detected on GitHub — possible data loss bug in production. 3 users affected. Suggested action: investigate immediately."

**Why judges cared:** Voice alerting for critical product issues is genuinely useful. It's not a gimmick — when your database is losing data, you want a phone call, not a Slack notification you might miss.

**Creative angle:** Most teams used Bland for customer service bots. We used it as a real-time engineering alert system.

## Ghost

**What they offer:** Fork simulation patterns.

**How we used it:** The `/agent/simulate?threshold=6.0` endpoint runs what-if scenarios at different severity thresholds without affecting production data. "What would we have caught if the threshold was 6.0 instead of 8.0?"

## Lessons Learned

1. **Each sponsor solved a real problem.** Airbyte replaced 3 custom scrapers. Bland AI replaced a notification system. Neither was forced.
2. **Solo + 5 hours.** Built with Claude Code + GSD framework. The skills/GSD combo is a force multiplier for solo builders.
3. **Winning multiple prizes is possible** when each integration is genuinely deep, not superficial.
