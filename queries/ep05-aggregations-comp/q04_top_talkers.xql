// Ep 5 · Q4: sum, avg and count together: top talkers
dataset = learnwithpg_lab
| filter event_type = "NETWORK"
| comp sum(bytes_sent) as total_bytes, avg(bytes_sent) as avg_bytes,
       count() as connections by agent_hostname
| sort desc total_bytes
