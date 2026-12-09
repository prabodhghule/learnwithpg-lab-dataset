// Ep 4 · Q6: if() picks a value based on a condition
dataset = learnwithpg_lab
| filter event_type = "NETWORK"
| alter size = if(bytes_sent >= 1000000, "large", "small")
| fields agent_hostname, actor_process_image_name, bytes_sent, size
| sort desc bytes_sent
