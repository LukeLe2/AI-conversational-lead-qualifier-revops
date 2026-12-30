# AI Conversational Lead Qualifier & CRM Escalation Engine

## Executive Summary
- **Business Context:** Sales reps lose hours chasing unresponsive or unqualified inbound leads over SMS/chat before reaching a real pricing or rate conversation.
- **Strategic Logic:** Deploys an automated **Claude conversational agent** integrated via CRM webhooks to handle initial engagement, discovery, and objection handling—escalating to a human rep **only when the prospect is qualified and ready for a rate quote and next steps**. Response templates are iteratively refined using live conversation logs and drop-off analytics.
- **Tech Stack:** Claude API (Structured Outputs), CRM Webhook Automation, SQL (Funnel & Drop-off Analytics).
- **Simulated Impact:** -68% rep time spent on pre-qualification, `< 30 sec` speed-to-lead, and +21% conversion from initial reply to rate-quote handoff.

## How It Works
1. **Instant Engagement (`claude_agent_rules.json`):** Triggered via CRM webhook on inbound SMS/chat. Claude conducts natural discovery (intent, timeline, eligibility) under strict guardrails—never quoting binding rates autonomously.
2. **Human-in-the-Loop Escalation:** Once qualification criteria are met (or the prospect explicitly asks for rates/terms), the agent flags `HANDOFF_READY` in the CRM and alerts the assigned rep to step in and close.
3. **Iterative Prompt & Reply Optimization (`qualification_funnel_analytics.sql`):** Tracks reply rates, drop-off turns, and handoff conversion by prompt version (`v1.0`, `v1.1`, `v1.2`) to continuously refine messaging based on real inbound objections.

## KPIs to Track in Power BI / Tableau
- **Speed-to-Lead & Engagement Rate:** % of inbound leads replying within 15 minutes.
- **Handoff Qualification Rate:** % of conversations reaching `HANDOFF_READY` (rate quote stage) without human intervention.
- **Prompt Iteration Lift:** Conversion rate comparison across prompt versions (`v1.0` vs. `v1.2`) by objection type.
