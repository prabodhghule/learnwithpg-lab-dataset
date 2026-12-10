// R01 · Q4: = on text ignores case by default
dataset = learnwithpg_lab
| filter event_type = "login" and event_sub_type = "success"
| fields event_id, agent_hostname, actor_effective_username, event_type, event_sub_type
