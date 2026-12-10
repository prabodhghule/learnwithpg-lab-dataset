// R02 · Q6: several wildcards; each group comes back in alphabetical order
dataset = learnwithpg_lab
| filter event_type = "NETWORK"
| fields event_id, actor_*, action_remote_*
