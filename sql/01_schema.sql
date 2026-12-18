# ============================================================
# 01_SCHEMA.SQL — COMMUNITY & VOLUNTEER EVENT TRACKER
# ============================================================

# ------------------------------------------------------------
# Turn on Foreign Key enforcement in SQLite
# ------------------------------------------------------------
PRAGMA foreign_keys = ON;

# ------------------------------------------------------------
# Table 1: events (stores volunteer events & capacity)
# ------------------------------------------------------------
CREATE TABLE IF NOT EXISTS events (
    event_id       INTEGER PRIMARY KEY AUTOINCREMENT,
    event_name     TEXT    NOT NULL,
    event_date     TEXT    NOT NULL,
    location       TEXT    NOT NULL,
    max_volunteers INTEGER NOT NULL CHECK (max_volunteers > 0),
    status         TEXT    NOT NULL DEFAULT 'Planned'
                           CHECK (status IN ('Planned', 'Active', 'Completed', 'Cancelled'))
);

# ------------------------------------------------------------
# Table 2: volunteers (stores unique volunteer profiles)
# ------------------------------------------------------------
CREATE TABLE IF NOT EXISTS volunteers (
    volunteer_id INTEGER PRIMARY KEY AUTOINCREMENT,
    full_name    TEXT    NOT NULL,
    email        TEXT    NOT NULL UNIQUE,
    is_active    INTEGER NOT NULL DEFAULT 1 CHECK (is_active IN (0, 1))
);

# ------------------------------------------------------------
# Table 3: event_signups (bridge table: volunteers <-> events)
# ------------------------------------------------------------
CREATE TABLE IF NOT EXISTS event_signups (
    signup_id         INTEGER PRIMARY KEY AUTOINCREMENT,
    volunteer_id      INTEGER NOT NULL,
    event_id          INTEGER NOT NULL,
    signup_date       TEXT    NOT NULL,
    attendance_status TEXT    NOT NULL DEFAULT 'Registered'
                              CHECK (attendance_status IN ('Registered', 'Attended', 'No-Show', 'Cancelled')),
    FOREIGN KEY (volunteer_id) REFERENCES volunteers(volunteer_id),
    FOREIGN KEY (event_id) REFERENCES events(event_id),
    UNIQUE (volunteer_id, event_id)
);
