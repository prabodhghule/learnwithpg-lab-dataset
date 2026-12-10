// R04 · Q2: sum, min and max per group
dataset = learnwithpg_lab
| filter event_type = "NETWORK"
| comp sum(bytes_sent) as total, min(bytes_sent) as smallest, max(bytes_sent) as largest,
       count() as connections by agent_hostname
| sort desc total
