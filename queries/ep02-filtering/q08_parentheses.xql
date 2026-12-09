// Ep 2 · Q8: and / or with parentheses. Office apps starting a shell
dataset = learnwithpg_lab
| filter event_type = "PROCESS"
    and (actor_process_image_name = "winword.exe" or actor_process_image_name = "excel.exe")
    and (action_process_image_name = "powershell.exe" or action_process_image_name = "cmd.exe")
| fields event_timestamp, agent_hostname, actor_process_image_name, action_process_image_name
