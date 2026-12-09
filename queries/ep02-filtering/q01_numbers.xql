// Ep 2 · Q1: numbers need no quotes. Which connections sent more than 1 MB?
dataset = learnwithpg_lab
| filter bytes_sent > 1000000
| fields event_timestamp, agent_hostname, actor_process_image_name,
         action_remote_ip, bytes_sent
