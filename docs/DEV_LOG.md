# Dev Log — Volunteer Event Tracker
# Rule: One short entry per coding session (3–5 lines max). Put the newest entry at the top.



## Template 
- **Built:** 
- **Learned:** 
- **Stuck / Fixed:** 
- **Commits:** 
- **Next:** 

## 2026-12-23 (Phase 2 - in progress)
- **Built:** 
Created backend/app/__init__.py (empty package marker) and backend/app/db.py (SQLite connection factory with get_db_path() and get_connection()). Verified the connection against volunteer_tracker.db with a Python smoke test confirming DB path, PRAGMA foreign_keys = ON (FK: 1), and sqlite3.Row (Row: Row).
- **Learned:** 
__init__.py is just a folder marker so Python treats backend/app as an importable package—it does not hold connection logic.
SQLite has no separate boolean storage class; booleans are stored as integers (1 for true, 0 for false).
backend/.venv is the Python toolkit for the backend API, while mobile/ uses Node.js/npm in a separate terminal tab (never source .../bin/activate for mobile/).
Running a smoke test does not insert rows or alter the database schema, so docs/SCHEMA.md does not need to change.
- **Stuck / Fixed:** 
After relaunching the VS Code terminal, the shell reset and caused confusion over whether to run the db.py test inside (.venv) or mobile/. Confirmed via pwd and which python that the backend tab was at /Users/rayr/volunteer-event-tracker with backend/.venv/bin/python active, stayed in that backend tab, and ran the smoke test cleanly.
- **Commits:** 
suggested message: Add SQLite connection factory (backend/app/db.py) and package marker (make sure backend/.venv/, mobile/node_modules/, and volunteer_tracker.db are not staged).
- **Next:** 
create backend/app/models.py and define Pydantic request/response models (including converting SQLite 0/1 integers to clean bool values), then Step 6 — freeze backend/requirements.txt from (.venv).


## 2026-12-22 (Phase 1 Complete / Phase 2 Prep)
- **Built:** Finalized repo layout, verified `backend/.venv` isolation, and initialized the 5 `docs/*.md` files.
- **Learned:** `.md` files in `docs/` are living engineering notes and acts as a daily/weekly/monthly secretary.
- **Stuck / Fixed:** Clarified that append commands run at the repo root, not inside `mobile/`.
- **Commits:** `docs: add starter engineering logs and project context`
- **Next:** Inspect `volunteer_tracker.db` tables with `sqlite_master` command (one liner) and with `PRAGMA table_info`.
- **Verified Foreign Keys:** Ran `PRAGMA foreign_key_list` on `event_signups` (2 links: `events`, `volunteers`), `volunteer_hours` (1 link: `event_signups`), and `event_funds` (1 link: `events`). All use `NO ACTION` on update/delete.



