// R01 · Q11: ~= matches anywhere in the value
dataset = learnwithpg_lab
| filter action_process_image_name ~= "svc"
| fields event_id, agent_hostname, action_process_image_name
