// Ep 6 · Q1: time is stored in UTC; the console shows it in YOUR time zone
dataset = learnwithpg_lab
| filter event_id = 1011
| fields event_id, event_timestamp, actor_effective_username, action_remote_ip
