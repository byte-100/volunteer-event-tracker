from __future__ import annotations

import os
import sqlite3
from pathlib import Path

REPO_ROOT = Path(__file__).resolve().parents[2]
DEFAULT_DB_PATH = REPO_ROOT / "volunteer_tracker.db"


def get_db_path() -> Path:
    override = os.getenv("VOLUNTEER_TRACKER_DB")
    return Path(override).expanduser().resolve() if override else DEFAULT_DB_PATH


def get_connection(db_path: Path | str | None = None) -> sqlite3.Connection:
    target = Path(db_path).expanduser().resolve() if db_path else get_db_path()
    conn = sqlite3.connect(target)
    conn.row_factory = sqlite3.Row
    conn.execute("PRAGMA foreign_keys = ON;")
    return conn