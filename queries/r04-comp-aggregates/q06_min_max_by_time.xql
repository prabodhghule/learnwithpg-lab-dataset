// R04 · Q6: min_by / max_by on time: the first and last account tried
dataset = learnwithpg_lab
| filter event_sub_type = "FAILURE" and action_remote_ip != null
| comp min_by(actor_effective_username, event_timestamp) as first_account,
       max_by(actor_effective_username, event_timestamp) as last_account by action_remote_ip
