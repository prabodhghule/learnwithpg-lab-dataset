// R02 · Q8: sort, then limit 1 = the most recent event
dataset = learnwithpg_lab
| sort desc event_timestamp
| limit 1
| fields event_id, event_timestamp, agent_hostname, event_type
