// Ep 6 · Q4: windowcomp lag: the time since the previous attempt, row by row
dataset = learnwithpg_lab
| filter event_type = "LOGIN" and event_sub_type = "FAILURE" and action_remote_ip = "192.0.2.15"
| windowcomp lag(event_timestamp) by action_remote_ip sort asc event_timestamp as previous
| alter gap = timestamp_diff(event_timestamp, previous, "SECOND")
| fields event_timestamp, actor_effective_username, previous, gap
| sort asc event_timestamp
