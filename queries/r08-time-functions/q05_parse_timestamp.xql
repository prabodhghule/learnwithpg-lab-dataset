// R08 · Q5: turn a time somebody told you, in their own zone, into a real timestamp
dataset = learnwithpg_lab
| filter event_timestamp >= parse_timestamp(
    "%d/%m/%Y %H:%M", "30/11/2026 15:12", "Asia/Kolkata")
| fields event_id, agent_hostname, event_type
| sort asc event_id
| limit 4
