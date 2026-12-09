// Ep 0 · Q1: teaser: which machine sent the most data out?
dataset = learnwithpg_lab
| filter event_type = "NETWORK"
| fields agent_hostname, actor_process_image_name, action_remote_ip, bytes_sent
| sort desc bytes_sent
| limit 1
