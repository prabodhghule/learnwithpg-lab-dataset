// Ep 6 · Q5: the finale: number every attempt, measure the gap, and keep the machine-speed ones
dataset = learnwithpg_lab
| filter event_type = "LOGIN" and event_sub_type = "FAILURE"
| windowcomp row_number() by action_remote_ip sort asc event_timestamp as attempt
| windowcomp lag(event_timestamp) by action_remote_ip sort asc event_timestamp as previous
| alter gap = timestamp_diff(event_timestamp, previous, "SECOND")
| filter gap <= 5
| fields action_remote_ip, attempt, event_timestamp, actor_effective_username, gap
| sort asc event_timestamp
