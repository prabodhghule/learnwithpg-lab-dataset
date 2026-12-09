// Ep 1 · Q6: pick a group of fields with *, then drop one with "fields -"
dataset = learnwithpg_lab
| filter agent_hostname = "WS-FIN-01" and event_type = "PROCESS"
| fields event_timestamp, action_process_image_*
| fields - action_process_image_sha256
