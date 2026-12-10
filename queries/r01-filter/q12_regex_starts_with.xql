// R01 · Q12: ^ anchors a regex to the start
dataset = learnwithpg_lab
| filter action_process_image_name ~= "^svc"
| fields event_id, agent_hostname, action_process_image_name
