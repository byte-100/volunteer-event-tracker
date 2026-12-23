# Dev Log — Volunteer Event Tracker
# Rule: One short entry per coding session (3–5 lines max). Put the newest entry at the top.



## Template 
- **Built:** 
- **Learned:** 
- **Stuck / Fixed:** 
- **Commits:** 
- **Next:** 


## 2026-12-22 (Phase 1 Complete / Phase 2 Prep)
- **Built:** Finalized repo layout, verified `backend/.venv` isolation, and initialized the 5 `docs/*.md` files.
- **Learned:** `.md` files in `docs/` are living engineering notes and acts as a daily/weekly/monthly secretary.
- **Stuck / Fixed:** Clarified that append commands run at the repo root, not inside `mobile/`.
- **Commits:** `docs: add starter engineering logs and project context`
- **Next:** Inspect `volunteer_tracker.db` tables with `sqlite_master` and `PRAGMA table_info`.
- **Verified Foreign Keys:** Ran `PRAGMA foreign_key_list` on `event_signups` (2 links: `events`, `volunteers`), `volunteer_hours` (1 link: `event_signups`), and `event_funds` (1 link: `events`). All use `NO ACTION` on update/delete.


