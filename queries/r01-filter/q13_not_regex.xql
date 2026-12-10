// R01 · Q13: !~= keeps values the regex does not match
dataset = learnwithpg_lab
| filter event_type = "PROCESS" and action_process_image_name !~= "\.exe$"
| fields event_id, agent_hostname, action_process_image_name
