# AI Conversational Lead Qualifier (Claude + CRM Messaging & SQL BI)

## Executive Summary
- **Business Context:** Slow manual first-touch across SMS and web chat loses high-intent leads and burns sales rep hours on unqualified inquiries.
- **Strategic Logic:** Pairs an LLM-powered conversational qualifier (Claude API) with a two-way CRM/SMS messaging layer to capture intent, budget, and state eligibility before routing to a human rep—paired with a SQL analytics layer to audit qualification ROI.
- **Tech Stack:** Claude API (structured JSON qualification output), CRM/SMS Messaging Webhook (vendor-agnostic), SQL (CTEs, funnel conversion, time-to-first-response).
- **Simulated Impact:** Sub-15s speed-to-lead, -45% unqualified rep call volume, and +21% sales-accepted lead (SAL) rate.

## How It Works
1. **Instant Engagement & Qualification:** Incoming lead triggers a two-way SMS/chat flow; Claude extracts structured fields (`intent_tier`, `state_code`, `estimated_budget`, `qualification_status`).
2. **CRM Sync & Handoff:** Qualified leads update the CRM stage and enter the routing queue; low-fit leads receive automated nurture or FAQ deflection.
3. **Funnel & ROI Audit (`qualification_funnel_kpis.sql`):** Computes median speed-to-lead, AI-to-human handoff rate, conversion by qualification tier, and estimated rep hours saved.

## KPIs to Track in Power BI / Tableau
- **Speed-to-Lead (p50 / p90):** Time from lead creation to first conversational reply.
- **Qualification & Handoff Rate:** Share of engaged leads promoted to `QUALIFIED_HANDOFF`.
- **Rep Hours Saved:** `(qualified_conversations * avg_manual_triage_mins) / 60`.
