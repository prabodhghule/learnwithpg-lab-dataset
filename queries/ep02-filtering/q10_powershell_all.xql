// Ep 2 · Q10: every PowerShell start, on every machine
dataset = learnwithpg_lab
| filter event_type = "PROCESS" and action_process_image_name = "powershell.exe"
| fields agent_hostname, actor_effective_username, actor_process_image_name,
         action_process_image_command_line
