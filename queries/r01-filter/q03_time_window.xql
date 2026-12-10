// R01 · Q3: a time window with >= and < (text is read as UTC)
dataset = learnwithpg_lab
| filter event_timestamp >= "2026-11-30 09:40:00" and event_timestamp < "2026-11-30 09:45:00"
| fields event_id, event_timestamp, agent_hostname, event_type
