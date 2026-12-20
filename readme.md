# Community & Volunteer Event Tracker

A relational SQLite database and future mobile frontend for tracking community events, volunteer sign-ups, logged hours, and event funding—built with data integrity and reporting best practices in mind.

## Project Structure


volunteer-event-tracker/
├── README.md
└── sql/
    ├── 01_schema.sql           # Database schema (tables, keys, constraints)
    ├── 02_seed_data.sql        # Idempotent reset + sample data load
    └── 03_queries_and_dq.sql   # Reporting queries & data quality checks