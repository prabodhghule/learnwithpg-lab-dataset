// Ep 1 · Q5: rename columns with "as" so the result reads like a story
dataset = learnwithpg_lab
| filter agent_hostname = "WS-FIN-01" and event_type = "PROCESS"
| fields event_timestamp as time,
         actor_process_image_name as parent,
         action_process_image_name as process,
         action_process_image_command_line as command_line
