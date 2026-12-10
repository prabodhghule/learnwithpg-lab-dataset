// R01 · Q6: in with numbers (no quotes)
dataset = learnwithpg_lab
| filter action_remote_port in (445, 873, 8443)
| fields event_id, agent_hostname, action_remote_ip, action_remote_port
