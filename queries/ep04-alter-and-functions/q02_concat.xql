// Ep 4 · Q2: concat() joins text into one field
dataset = learnwithpg_lab
| filter event_type = "LOGIN" and event_sub_type = "SUCCESS"
| alter account = concat(actor_effective_username, "@", lowercase(agent_hostname))
| fields event_timestamp, account
