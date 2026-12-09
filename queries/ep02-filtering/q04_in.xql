// Ep 2 · Q4: in (...) matches any value in a list
dataset = learnwithpg_lab
| filter action_process_image_name in ("powershell.exe", "cmd.exe", "rundll32.exe", "psexec.exe")
| fields event_timestamp, agent_hostname, actor_process_image_name, action_process_image_name
