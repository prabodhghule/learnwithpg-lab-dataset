// R09 · Q6: a session summary without transaction: first, last, how many, how long
dataset = learnwithpg_lab
| filter event_type = "LOGIN" and action_remote_ip != null
| comp min(event_timestamp) as first_seen, max(event_timestamp) as last_seen,
    count() as events by action_remote_ip
| alter seconds = timestamp_diff(last_seen, first_seen, "SECOND")
| sort desc events
| limit 1
