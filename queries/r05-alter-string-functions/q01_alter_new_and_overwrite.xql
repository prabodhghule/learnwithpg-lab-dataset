// R05 · Q1: one alter can add a new field and overwrite an existing one
dataset = learnwithpg_lab
| filter event_type = "LOGIN" and event_sub_type = "SUCCESS"
| fields event_id, agent_hostname, actor_effective_username
| alter agent_hostname = lowercase(agent_hostname), source = "lab"
| sort asc event_id
