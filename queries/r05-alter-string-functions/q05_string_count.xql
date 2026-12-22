// R05 · Q5: string_count() counts how often a piece of text appears
dataset = learnwithpg_lab
| filter event_type = "PROCESS"
| alter ntds_count = string_count(action_process_image_command_line, "ntds")
| filter ntds_count > 0
| fields event_id, action_process_image_name, ntds_count
| sort asc event_id
