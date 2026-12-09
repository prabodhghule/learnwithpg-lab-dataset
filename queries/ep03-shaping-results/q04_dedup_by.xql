// Ep 3 · Q4: dedup ... by chooses WHICH row is kept. The first process on each machine
dataset = learnwithpg_lab
| filter event_type = "PROCESS"
| fields agent_hostname, event_timestamp, action_process_image_name
| dedup agent_hostname by asc event_timestamp
| sort asc event_timestamp
