// R05 · Q4: len() finds unusually long command lines
dataset = learnwithpg_lab
| filter event_type = "PROCESS"
| alter cmd_length = len(action_process_image_command_line)
| fields event_id, action_process_image_name, cmd_length
| sort desc cmd_length
| limit 4
