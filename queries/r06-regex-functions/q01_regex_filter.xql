// R06 · Q1: ~= keeps rows where the pattern matches anywhere; \\ means one real backslash
dataset = learnwithpg_lab
| filter action_process_image_command_line ~= "C:\\(Temp|Users\\Public)"
| fields event_id, action_process_image_name
| sort asc event_id
