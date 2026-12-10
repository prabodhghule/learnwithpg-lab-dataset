// R01 · Q7: not in, an allowlist of known-good programs
dataset = learnwithpg_lab
| filter event_type = "PROCESS"
    and action_process_image_name not in ("chrome.exe", "msedge.exe", "teams.exe",
                                          "outlook.exe", "winword.exe", "excel.exe",
                                          "mmc.exe", "nginx", "rsync", "svchost.exe")
| fields event_id, agent_hostname, action_process_image_name
