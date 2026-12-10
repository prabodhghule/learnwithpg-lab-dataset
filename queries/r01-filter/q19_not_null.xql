// R01 · Q19: != null keeps rows that have a value
dataset = learnwithpg_lab
| filter dst_domain != null
| fields event_id, agent_hostname, event_type, dst_domain
