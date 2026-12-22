// R06 · Q3: round brackets choose which part to keep: the domain, not the whole link
dataset = learnwithpg_lab
| filter action_process_image_command_line contains "https://"
| alter domain = arrayindex(
    regextract(action_process_image_command_line, "https://([^/]+)"), 0)
| fields event_id, action_process_image_name, domain
| sort asc event_id
