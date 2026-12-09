// Ep 3 · Q2: sort first, THEN limit = a real "top 3"
dataset = learnwithpg_lab
| filter event_type = "NETWORK"
| fields event_timestamp, agent_hostname, actor_process_image_name, action_remote_ip, bytes_sent
| sort desc bytes_sent
| limit 3
