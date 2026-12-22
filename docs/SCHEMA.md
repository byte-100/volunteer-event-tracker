# Database Schema (`volunteer_tracker.db`)

> **Rule:** Update this file after inspecting `volunteer_tracker.db` or changing `sql/001_schema.sql`.

## Inspection Command (Run from Repo Root with `.venv` Active)
```bash
python -c "import sqlite3; conn = sqlite3.connect('volunteer_tracker.db'); tables = [r[0] for r in conn.execute(\"SELECT name FROM sqlite_master WHERE type='table' AND name NOT LIKE 'sqlite_%'\").fetchall()]; print('Tables:', tables); [print('\n--', t, [c[1] + ':' + c[2] for c in conn.execute(f'PRAGMA table_info({t})')]) for t in tables]"