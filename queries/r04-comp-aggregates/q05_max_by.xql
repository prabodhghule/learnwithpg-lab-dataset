// R04 · Q5: max_by returns a field from the row with the highest value
dataset = learnwithpg_lab
| filter event_type = "NETWORK"
| comp max_by(agent_hostname, bytes_sent) as biggest_sender, max(bytes_sent) as biggest_bytes
