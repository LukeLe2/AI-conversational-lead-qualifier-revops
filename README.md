# AI Conversational Lead Qualifier & CRM Escalation

## Executive Summary
- **Business Context:** Sales reps waste time on repetitive back-and-forth before a prospect is actually ready to discuss rates and next steps.
- **Strategic Logic:** Let a **Claude** agent connected to the CRM handle the full discovery conversation on its own, iteratively tuning its replies from real inbound messages so humans only step in to quote rates and close.
- **Tech Stack:** Claude Agent (plain-text instructions), CRM automation, SQL (iteration & conversion tracking).
- **Simulated Impact:** -68% rep pre-qualification time, `< 30s` first response, and +21% handoff-to-rate-quote conversion.

## How It Works
- **Autonomous Discovery:** Claude replies to inbound leads in the CRM, answers standard objections, and keeps the thread moving.
- **Iterative Tuning:** After reviewing real incoming messages and drop-offs, the wording is adjusted directly in plain text—no JSON config or custom app code required.
- **Rate-Quote Handoff:** The CRM notifies the rep only when the prospect is qualified and ready for the rate and next steps.

## Agent Prompt (Plain Text)
Reply naturally to inbound CRM leads, confirm intent and timeline, and handle common objections. Never quote binding rates on your own. Once the lead is qualified or asks for the rate and next steps, flag the CRM thread for human takeover. Update these lines whenever new objections appear in incoming messages.

## Impact Measurement (`prompt_optimization_analysis.sql`)
Tracks reply rates, rate-quote handoffs, and closes across `v1.0`, `v1.1`, and `v1.2` to confirm each wording adjustment lifts conversion.
