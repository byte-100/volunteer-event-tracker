# Project Context — Volunteer Event Tracker

- **Goal:** Build a production-grade Volunteer Event Tracker over 3–4 months with a disciplined, ground-up learning focus (minimum 1 commit/day baseline, 3–5 atomic commits/day target).
- **Architecture:** Isolated environments — `backend/.venv/` (Python/API) and `mobile/` (Node/TypeScript).
- **Stack:** SQLite (`volunteer_tracker.db`), FastAPI + Pydantic v2, Expo/React Native (TypeScript).
- **Documentation Workflow:** 5-file `docs/` standard (`PROJECT_CONTEXT.md`, `DEV_LOG.md`, `DECISIONS.md`, `SCHEMA.md`, `API_CONTRACT.md`) paired with a Gemini Notebook for daily, weekly, and monthly rollups.
- **Current Phase:** Phase 2: Database inspection, SQL schema truth, and Python DB/model contracts.
- **Working Rules:**
  - Keep `backend/.venv/`, `mobile/node_modules/`, and `volunteer_tracker.db` out of Git.
  - Treat `docs/` as living engineering notes; let Git hold diffs.
  - Only update `SCHEMA.md`, `DECISIONS.md`, or `API_CONTRACT.md` when something actually changes.