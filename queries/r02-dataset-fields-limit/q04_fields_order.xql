// R02 · Q4: fields returns columns in the order you list them
dataset = learnwithpg_lab
| fields event_type, agent_hostname, event_id
| sort asc event_id
| limit 3
