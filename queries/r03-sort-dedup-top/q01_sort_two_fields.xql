// R03 · Q1: sort by two fields: host A-Z, then newest first within each host
dataset = learnwithpg_lab
| filter event_sub_type = "FAILURE"
| sort asc agent_hostname, desc event_timestamp
| fields event_id, agent_hostname, event_timestamp, actor_effective_username
