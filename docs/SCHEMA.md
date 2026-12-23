# Database Schema Reference (`volunteer_tracker.db`)

> **Rule:** Update this file after inspecting `volunteer_tracker.db` or changing SQL migrations. Keep step-by-step history in `DEV_LOG.md` and rationale in `DECISIONS.md`.
> **Glossary:** Primary key (PK) = unique ID on a table; foreign key (FK) = column referencing a primary key (PK) in another table.

## Current Tables (Verified 2026-12-22)

| Table | Primary Key (PK) | Columns (`name:TYPE`) | Relationships / Foreign Keys (FKs) |
| :--- | :--- | :--- | :--- |
| `events` | `event_id` | `event_id:INTEGER`, `event_name:TEXT`, `event_date:TEXT`, `location:TEXT`, `max_volunteers:INTEGER`, `status:TEXT` | Parent table for `event_signups` and `event_funds` |
| `volunteers` | `volunteer_id` | `volunteer_id:INTEGER`, `full_name:TEXT`, `email:TEXT`, `is_active:INTEGER` | Parent table for `event_signups` (`is_active`: 0/1) |
| `event_signups` | `signup_id` | `signup_id:INTEGER`, `volunteer_id:INTEGER`, `event_id:INTEGER`, `signup_date:TEXT`, `attendance_status:TEXT` | Child of `volunteers` & `events`; parent of `volunteer_hours` |
| `volunteer_hours` | `hours_id` | `hours_id:INTEGER`, `signup_id:INTEGER`, `hours_logged:REAL`, `logged_date:TEXT` | Child of `event_signups` |
| `event_funds` | `fund_id` | `fund_id:INTEGER`, `event_id:INTEGER`, `donor_name:TEXT`, `amount:REAL`, `currency:TEXT`, `received_date:TEXT` | Child of `events` |

## Column Inspection (`PRAGMA table_info`)

Command (run from repo root with `backend/.venv` active):

```bash
python -c "import sqlite3; conn = sqlite3.connect('volunteer_tracker.db'); tables = [r[0] for r in conn.execute(\"SELECT name FROM sqlite_master WHERE type='table' AND name NOT LIKE 'sqlite_%'\").fetchall()]; print('Tables:', tables); [print('\n--', t, [c[1] + ':' + c[2] for c in conn.execute(f'PRAGMA table_info({t})')]) for t in tables]"
python -c "import sqlite3; conn = sqlite3.connect('volunteer_tracker.db'); [print(t, '->', conn.execute(f'PRAGMA foreign_key_list({t})').fetchall()) for t in ('event_signups', 'volunteer_hours', 'event_funds')]"
```
Raw outputs (verified 2026-12-22):

```text
Tables: ['events', 'volunteers', 'event_signups', 'volunteer_hours', 'event_funds']

-- events ['event_id:INTEGER', 'event_name:TEXT', 'event_date:TEXT', 'location:TEXT', 'max_volunteers:INTEGER', 'status:TEXT']

-- volunteers ['volunteer_id:INTEGER', 'full_name:TEXT', 'email:TEXT', 'is_active:INTEGER']

-- event_signups ['signup_id:INTEGER', 'volunteer_id:INTEGER', 'event_id:INTEGER', 'signup_date:TEXT', 'attendance_status:TEXT']

-- volunteer_hours ['hours_id:INTEGER', 'signup_id:INTEGER', 'hours_logged:REAL', 'logged_date:TEXT']

-- event_funds ['fund_id:INTEGER', 'event_id:INTEGER', 'donor_name:TEXT', 'amount:REAL', 'currency:TEXT', 'received_date:TEXT']

event_signups -> [(0, 0, 'events', 'event_id', 'event_id', 'NO ACTION', 'NO ACTION', 'NONE'), (1, 0, 'volunteers', 'volunteer_id', 'volunteer_id', 'NO ACTION', 'NO ACTION', 'NONE')]
volunteer_hours -> [(0, 0, 'event_signups', 'signup_id', 'signup_id', 'NO ACTION', 'NO ACTION', 'NONE')]
event_funds -> [(0, 0, 'events', 'event_id', 'event_id', 'NO ACTION', 'NO ACTION', 'NONE')]
```