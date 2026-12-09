// Ep 2 · Q6: * is a wildcard inside a text value
dataset = learnwithpg_lab
| filter action_process_image_name = "svc*"
| fields event_timestamp, agent_hostname, action_process_image_name,
         action_process_image_command_line
