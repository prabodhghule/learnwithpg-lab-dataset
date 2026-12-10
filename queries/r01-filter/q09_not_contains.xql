// R01 · Q9: not in front of contains
dataset = learnwithpg_lab
| filter event_type = "PROCESS" and not action_process_image_command_line contains ".exe"
| fields event_id, agent_hostname, action_process_image_command_line
