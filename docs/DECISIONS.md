# Architecture Decisions

## 001 — Use SQLite for v1 Local Persistence
- **Date:** 2026-12-22
- **Status:** Accepted
- **Why:** Zero server overhead, portable local file (`volunteer_tracker.db`), and teaches real SQL constraints and joins.
- **Trade-off:** Foreign keys are off per connection by default, so `backend/app/db.py` must run `PRAGMA foreign_keys = ON;`.

## 002 — Isolate Python in `backend/.venv` and Mobile in `mobile/`
- **Date:** 2026-12-22
- **Status:** Accepted
- **Why:** Prevents dependency collisions between Homebrew Python, FastAPI tooling, and Expo/Node packages.
- **Trade-off:** Requires activating `source backend/.venv/bin/activate` in each backend terminal session.

## 003 — Phase Rollout: SQL & Python Before Mobile UI
- **Date:** 2026-12-22
- **Status:** Accepted
- **Why:** Stabilizes schema and Pydantic contracts before building React Native screens.
- **Trade-off:** Visible mobile UI arrives later in the roadmap.