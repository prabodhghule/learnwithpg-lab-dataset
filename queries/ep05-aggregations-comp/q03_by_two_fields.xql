// Ep 5 · Q3: group by two fields: one row per host + source pair
dataset = learnwithpg_lab
| filter event_type = "LOGIN" and event_sub_type = "FAILURE"
| comp count() as failures by agent_hostname, action_remote_ip
| sort desc failures
