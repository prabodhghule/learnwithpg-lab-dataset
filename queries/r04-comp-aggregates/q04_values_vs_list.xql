// R04 · Q4: values = distinct values; list = every value, duplicates included
dataset = learnwithpg_lab
| filter event_sub_type = "FAILURE" and action_remote_ip != null
| comp values(actor_effective_username) as accounts,
       list(actor_effective_username) as every_try by action_remote_ip
