// R01 · Q8: contains ignores case by default
dataset = learnwithpg_lab
| filter action_process_image_command_line contains "system32"
| fields event_id, agent_hostname, action_process_image_command_line
