// Ep 2 · Q5: contains finds text anywhere inside a value. Encoded PowerShell, on ANY machine
dataset = learnwithpg_lab
| filter action_process_image_command_line contains "-enc"
| fields event_timestamp, agent_hostname, actor_process_image_name,
         action_process_image_command_line
