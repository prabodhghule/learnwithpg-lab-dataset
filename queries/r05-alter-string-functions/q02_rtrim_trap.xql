// R05 · Q2: the trim trap: rtrim() removes a SET of characters, not a suffix
dataset = learnwithpg_lab
| filter action_process_image_name in ("mmc.exe", "chrome.exe", "msedge.exe", "outlook.exe")
| alter trimmed = rtrim(action_process_image_name, ".exe"),
    replaced = replace(action_process_image_name, ".exe", "")
| fields event_id, action_process_image_name, trimmed, replaced
| sort asc event_id
