// R06 · Q2: regextract() returns an ARRAY with every match; arrayindex() picks one
dataset = learnwithpg_lab
| filter action_process_image_name in ("psexec.exe", "curl.exe")
| alter hits = regextract(action_process_image_command_line, "[a-z]+\.exe")
| alter first_hit = arrayindex(hits, 0)
| fields event_id, hits, first_hit
| sort asc event_id
