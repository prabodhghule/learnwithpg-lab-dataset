// Ep 4 · Q7: the finale: label every process start, keep the risky ones, write a readable alert
dataset = learnwithpg_lab
| filter event_type = "PROCESS"
| alter risk = if(action_process_image_command_line contains "-enc", "high",
    action_process_image_name in ("rundll32.exe", "psexec.exe", "psexesvc.exe", "ntdsutil.exe"), "high",
    actor_process_image_name in ("powershell.exe", "svchost32.exe", "psexesvc.exe", "cmd.exe"), "medium", "low")
| filter risk != "low"
| alter alert = concat(risk, ": ", lowercase(agent_hostname), " ran ", action_process_image_name)
| fields event_timestamp, alert
| sort asc event_timestamp
