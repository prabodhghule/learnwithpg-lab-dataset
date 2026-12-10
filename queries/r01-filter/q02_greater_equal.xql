// R01 · Q2: >= includes the boundary value
dataset = learnwithpg_lab
| filter bytes_sent >= 1048576
| fields event_id, agent_hostname, action_remote_ip, bytes_sent
