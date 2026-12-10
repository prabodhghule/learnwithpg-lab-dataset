// R02 · Q7: include broadly, then exclude several fields in a second fields stage
dataset = learnwithpg_lab
| filter event_type = "PROCESS" and agent_hostname = "SRV-DC-01"
| fields event_id, actor_*, action_process_image_*
| fields - actor_effective_username, action_process_image_sha256,
           action_process_image_command_line
