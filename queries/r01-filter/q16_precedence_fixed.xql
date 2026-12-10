// R01 · Q16: brackets say what you mean
dataset = learnwithpg_lab
| filter (event_sub_type = "FAILURE" or event_sub_type = "SUCCESS")
    and agent_hostname = "SRV-WEB-01"
| fields event_id, agent_hostname, actor_effective_username, event_sub_type
| sort asc event_id
