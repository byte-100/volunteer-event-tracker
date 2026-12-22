#### `docs/API_CONTRACT.md`
```markdown
# API Contract (FastAPI ↔ Expo)

- **Local Base URL:** `http://127.0.0.1:8000`
- **Interactive Docs:** `http://127.0.0.1:8000/docs`

## `GET /health`
- **Purpose:** Confirm Uvicorn and FastAPI are running.
- **Response (`200 OK`):**
```json
{ "status": "ok" }

