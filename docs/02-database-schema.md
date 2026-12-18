# Volunteer Event Tracker — Step 2 Schema

## Tables & Columns
* **events:** `event_id` (PK), `event_name`, `event_date`, `location`, `max_volunteers` (`> 0`), `status`
* **volunteers:** `volunteer_id` (PK), `full_name`, `email` (`UNIQUE`), `is_active`
* **event_signups:** `signup_id` (PK), `volunteer_id` (FK -> `volunteers`), `event_id` (FK -> `events`), `signup_date`, `attendance_status` (`UNIQUE(volunteer_id, event_id)`)
* **volunteer_hours:** `hours_id` (PK), `signup_id` (FK -> `event_signups`), `hours_logged` (`> 0` and `<= 24`), `logged_date`
* **event_funds:** `fund_id` (PK), `event_id` (FK -> `events`), `donor_name`, `amount` (`> 0`), `currency`, `received_date`

## Relationships
* **events (1) -> (M) event_signups:** One event has many sign-ups.
* **volunteers (1) -> (M) event_signups:** One volunteer has many sign-ups.
* **event_signups (1) -> (M) volunteer_hours:** One sign-up has many logged hour entries.
* **events (1) -> (M) event_funds:** One event has many donations/funds entries.