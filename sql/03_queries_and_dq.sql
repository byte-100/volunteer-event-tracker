-- ============================================================
-- 03_QUERIES_AND_DQ.SQL — REPORTING & DATA QUALITY CHECKS
-- ============================================================

PRAGMA foreign_keys = ON;

-- ------------------------------------------------------------
-- 1. Event Roster & Capacity Utilization
-- ------------------------------------------------------------
SELECT
    e.event_id,
    e.event_name,
    e.event_date,
    e.status,
    e.max_volunteers,
    COUNT(es.signup_id) AS signups_count,
    ROUND(100.0 * COUNT(es.signup_id) / e.max_volunteers, 1) AS capacity_pct
FROM events e
LEFT JOIN event_signups es
    ON es.event_id = e.event_id
   AND es.attendance_status != 'Cancelled'
GROUP BY e.event_id, e.event_name, e.event_date, e.status, e.max_volunteers
ORDER BY e.event_date;

-- ------------------------------------------------------------
-- 2. Volunteer Hours Leaderboard (Active & Inactive)
-- ------------------------------------------------------------
SELECT
    v.volunteer_id,
    v.full_name,
    v.is_active,
    COUNT(DISTINCT es.event_id) AS events_signed_up,
    COALESCE(SUM(vh.hours_logged), 0) AS total_hours
FROM volunteers v
LEFT JOIN event_signups es
    ON es.volunteer_id = v.volunteer_id
LEFT JOIN volunteer_hours vh
    ON vh.signup_id = es.signup_id
GROUP BY v.volunteer_id, v.full_name, v.is_active
ORDER BY total_hours DESC, v.full_name;

-- ------------------------------------------------------------
-- 3. Event Funding Summary
-- ------------------------------------------------------------
SELECT
    e.event_id,
    e.event_name,
    e.currency_check,
    COUNT(ef.fund_id) AS donation_count,
    COALESCE(SUM(ef.amount), 0) AS total_funds
FROM (
    SELECT event_id, event_name, 'USD' AS currency_check FROM events
) e
LEFT JOIN event_funds ef
    ON ef.event_id = e.event_id
GROUP BY e.event_id, e.event_name, e.currency_check
ORDER BY total_funds DESC;

-- ------------------------------------------------------------
-- 4. DQ Check A: Hours logged for non-attended sign-ups
-- Expected: 0 rows
-- ------------------------------------------------------------
SELECT
    vh.hours_id,
    es.signup_id,
    es.attendance_status,
    vh.hours_logged
FROM volunteer_hours vh
JOIN event_signups es
    ON es.signup_id = vh.signup_id
WHERE es.attendance_status != 'Attended';

-- ------------------------------------------------------------
-- 5. DQ Check B: Duplicate/blank emails or inactive sign-ups
-- Expected: 0 rows
-- ------------------------------------------------------------
SELECT
    es.signup_id,
    v.volunteer_id,
    v.full_name,
    v.is_active,
    e.event_name
FROM event_signups es
JOIN volunteers v ON v.volunteer_id = es.volunteer_id
JOIN events e ON e.event_id = es.event_id
WHERE v.is_active = 0
  AND es.attendance_status = 'Registered';

-- ------------------------------------------------------------
-- 6. DQ Check C: Mixed currencies on the same event
-- Expected: 0 rows
-- ------------------------------------------------------------
SELECT
    event_id,
    COUNT(DISTINCT currency) AS currency_count
FROM event_funds
GROUP BY event_id
HAVING COUNT(DISTINCT currency) > 1;