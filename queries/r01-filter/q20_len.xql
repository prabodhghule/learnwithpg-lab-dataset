// R01 · Q20: a function inside filter: long command lines
dataset = learnwithpg_lab
| filter event_type = "PROCESS" and len(action_process_image_command_line) > 65
| alter cmd_length = len(action_process_image_command_line)
| fields event_id, agent_hostname, action_process_image_name, cmd_length
| sort desc cmd_length
