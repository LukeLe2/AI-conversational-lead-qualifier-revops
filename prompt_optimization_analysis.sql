-- ============================================================================
-- AI CONVERSATIONAL QUALIFIER — PROMPT ITERATION IMPACT (SQL)
-- Objective: Compare handoff readiness and close rates across plain-text
--            Claude prompt iterations before human rate-quote takeover.
-- ============================================================================

WITH conversation_funnel AS (
    SELECT
        c.conversation_id,
        c.prompt_version,
        MAX(CASE WHEN m.sender = 'LEAD' THEN 1 ELSE 0 END) AS lead_replied,
        MAX(CASE WHEN c.crm_status = 'HANDOFF_RATE_QUOTE' THEN 1 ELSE 0 END) AS reached_handoff,
        MAX(CASE WHEN c.deal_closed = 1 THEN 1 ELSE 0 END) AS closed_won,
        AVG(CASE WHEN m.sender = 'AI_AGENT' THEN m.latency_seconds END) AS avg_response_sec
    FROM crm_ai_conversations c
    LEFT JOIN crm_ai_messages m
        ON m.conversation_id = c.conversation_id
    GROUP BY c.conversation_id, c.prompt_version
)

SELECT
    prompt_version,
    COUNT(*) AS total_leads,
    ROUND(AVG(lead_replied * 100.0), 1) AS reply_rate_pct,
    ROUND(AVG(reached_handoff * 100.0), 1) AS rate_handoff_pct,
    ROUND(
        SUM(closed_won) * 100.0 / NULLIF(SUM(reached_handoff), 0),
        1
    ) AS post_handoff_close_pct,
    ROUND(AVG(avg_response_sec), 1) AS avg_first_reply_sec
FROM conversation_funnel
GROUP BY prompt_version
ORDER BY prompt_version ASC;
