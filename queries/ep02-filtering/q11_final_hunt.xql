/* Ep 2: the finished hunt
   "Encoded PowerShell, on any machine" */
dataset = learnwithpg_lab
| filter event_type = "PROCESS"
    and action_process_image_name = "powershell.exe"
    and action_process_image_command_line ~= "(?i)\s-e(nc|ncodedcommand)?\s"
| fields agent_hostname, actor_effective_username, actor_process_image_name,
         action_process_image_command_line
