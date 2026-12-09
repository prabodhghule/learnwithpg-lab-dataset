// Ep 1 · Q4: show only the columns an analyst needs
dataset = learnwithpg_lab
| filter agent_hostname = "WS-FIN-01" and event_type = "PROCESS"
| fields event_timestamp, actor_process_image_name,
         action_process_image_name, action_process_image_command_line
