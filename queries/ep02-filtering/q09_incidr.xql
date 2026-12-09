// Ep 2 · Q9: not incidr keeps only IPs OUTSIDE a network range (here: external connections)
dataset = learnwithpg_lab
| filter event_type = "NETWORK" and action_remote_ip not incidr "10.0.0.0/8"
| fields event_timestamp, agent_hostname, actor_process_image_name,
         action_remote_ip, action_remote_port, bytes_sent
