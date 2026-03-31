---
title: Sponsor Integration Notes
hackathon: OpenClaw Hack Day
---

# Sponsor Integration Notes

## Contextual AI (WINNING INTEGRATION)

**What they offer:** Grounded RAG platform — verifies AI claims against source documents with citations.

**How we used it:** After FriendliAI generated strategic analysis of competitor changes, Contextual AI's `ground_analysis.py` step verified every claim against the actual scraped product data. Each insight got a citation and confidence tag.

**Why judges cared:** It solved a real problem — AI competitive intelligence that isn't hallucinated. The grounding step turned "the AI thinks competitors dropped prices" into "competitors dropped prices [verified: Gymshark leggings $65→$55, source: product page, confidence: high]."

**Creative angle:** Most teams used Contextual AI for document Q&A. We used it as a fact-checker for another AI's output. Non-obvious usage = caught judges' attention.

## Apify
**Used for:** Web scraping non-Shopify competitor stores.
**Fallback:** Free Shopify `/products.json` endpoint for Shopify stores.

## Redis
**Used for:** Snapshot caching and diffing across scans.
**Fallback:** Local JSON file cache.

## FriendliAI
**Used for:** LLM inference (Llama 3.3 70B) for generating strategic analysis.
**Fallback:** Structured markdown report without AI analysis.

## Civic
**Used for:** Human-in-the-loop authorization gate before the agent takes action.
**Fallback:** Manual terminal approval prompt.

## Lesson Learned
**Every sponsor integration has a fallback.** If an API is down during the demo, the skill still works. This is critical for live demos.
