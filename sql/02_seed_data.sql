-- ============================================================
-- 02_SEED_DATA.SQL — SAMPLE DATA FOR EVENT TRACKER
-- ============================================================

PRAGMA foreign_keys = ON;

-- ------------------------------------------------------------
-- Insert sample events (event_id 1, 2, 3)
-- ------------------------------------------------------------
INSERT INTO events (event_name, event_date, location, max_volunteers, status)
VALUES
    ('Park Cleanup Morning', '2027-01-18', 'Branch Brook Park', 25, 'Planned'),
    ('Community Food Pantry', '2027-02-06', 'Downtown Civic Center', 15, 'Active'),
    ('Winter Coat Drive', '2026-12-10', 'Neighborhood Library', 20, 'Completed');

-- ------------------------------------------------------------
-- Insert sample volunteers (volunteer_id 1, 2, 3, 4)
-- ------------------------------------------------------------
INSERT INTO volunteers (full_name, email, is_active)
VALUES
    ('Elena Morales', 'elena.morales@example.com', 1),
    ('Marcus Chen', 'marcus.chen@example.com', 1),
    ('Priya Patel', 'priya.patel@example.com', 1),
    ('Devon Brooks', 'devon.brooks@example.com', 0);

-- ------------------------------------------------------------
-- Insert sample sign-ups (signup_id 1..5)
-- ------------------------------------------------------------
INSERT INTO event_signups (volunteer_id, event_id, signup_date, attendance_status)
VALUES
    (1, 1, '2027-01-05', 'Registered'),
    (2, 1, '2027-01-06', 'Registered'),
    (1, 2, '2027-01-12', 'Attended'),
    (3, 2, '2027-01-14', 'Registered'),
    (2, 3, '2026-11-28', 'Attended');