# Community & Volunteer Event Tracker — Requirements

### Business Requirements
* **BR-01:** Manage events (date, location, capacity, status).
* **BR-02:** Track volunteer sign-ups with no duplicates or overbooking.
* **BR-03:** Log positive volunteer hours tied to valid registrations.
* **BR-04:** Track positive, dated donations tied to valid events.
* **BR-05:** Report event totals and flag bad or orphaned data.

### User Stories & Acceptance Criteria
1. **Events:** Create/update events (`max_volunteers > 0`, required name/date/status).
2. **Sign-Ups:** Register volunteers (unique active volunteer + event pair).
3. **Hours:** Log shift hours (`0 < hours <= 24`, valid registration).
4. **Funds:** Record event donations (`amount > 0`, valid event).
5. **Reporting/DQ:** Summarize all events (`LEFT JOIN`) and flag negatives, duplicates, and orphans. No newline at end of file