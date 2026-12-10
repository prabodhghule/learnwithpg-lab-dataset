// R01 · Q17: incidr with several ranges
dataset = learnwithpg_lab
| filter action_remote_ip incidr "10.10.1.0/24, 10.10.2.0/24"
| fields event_id, agent_hostname, event_type, action_remote_ip
