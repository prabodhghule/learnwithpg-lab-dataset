// R03 · Q4: dedup on two fields keeps one row per combination
dataset = learnwithpg_lab
| filter event_type = "PROCESS"
| fields agent_hostname, actor_effective_username
| dedup agent_hostname, actor_effective_username
| sort asc agent_hostname, asc actor_effective_username
