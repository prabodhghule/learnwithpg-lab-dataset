// Ep 3 · Q1: sort desc puts the biggest first
dataset = learnwithpg_lab
| filter event_type = "NETWORK"
| fields event_timestamp, agent_hostname, actor_process_image_name, action_remote_ip, bytes_sent
| sort desc bytes_sent
