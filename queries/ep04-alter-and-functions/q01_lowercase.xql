// Ep 4 · Q1: alter creates a new field; lowercase() makes text consistent
dataset = learnwithpg_lab
| filter event_type = "LOGIN" and event_sub_type = "SUCCESS"
| fields event_timestamp, agent_hostname, actor_effective_username
| alter host = lowercase(agent_hostname)
