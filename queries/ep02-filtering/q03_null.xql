// Ep 2 · Q3: = null finds the rows where a field is empty
dataset = learnwithpg_lab
| filter actor_process_image_name = null
| fields event_id, event_type, agent_hostname, actor_effective_username
