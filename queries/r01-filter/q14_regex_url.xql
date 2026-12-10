// R01 · Q14: regex for URLs in command lines
dataset = learnwithpg_lab
| filter action_process_image_command_line ~= "https?://"
| fields event_id, agent_hostname, action_process_image_name, action_process_image_command_line
