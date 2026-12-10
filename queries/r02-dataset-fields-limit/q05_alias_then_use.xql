// R02 · Q5: after as, later stages must use the new name
dataset = learnwithpg_lab
| fields event_id, agent_hostname as host, bytes_sent as bytes
| filter bytes > 1000000
