// R05 · Q8: all together: a clean, safe alert line for a report
dataset = learnwithpg_lab
| filter action_process_image_command_line contains "https://"
| alter tool = uppercase(replace(action_process_image_name, ".exe", "")),
    team = arrayindex(split(agent_hostname, "-"), 1),
    safe_cmd = replace(action_process_image_command_line, "https://", "hxxps://")
| alter alert = format_string("[%s] %s: %s", team, tool, safe_cmd)
| fields event_id, alert
| sort asc event_id
