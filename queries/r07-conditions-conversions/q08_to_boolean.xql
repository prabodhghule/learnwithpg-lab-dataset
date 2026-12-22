// R07 · Q8: a true/false flag you can filter on
dataset = learnwithpg_lab
| filter event_type = "PROCESS"
| alter admin_tool = to_boolean(
    if(action_process_image_name in ("psexec.exe", "ntdsutil.exe"), "TRUE", "FALSE"))
| filter admin_tool = true
| fields event_id, action_process_image_name, admin_tool
| sort asc event_id
