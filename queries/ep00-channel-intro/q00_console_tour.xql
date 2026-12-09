// Ep 0 · Q0: the first query typed in the console tour
dataset = learnwithpg_lab
| fields event_id, agent_hostname, event_type
| sort asc event_id
| limit 3
