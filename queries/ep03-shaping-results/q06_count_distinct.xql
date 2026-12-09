// Ep 3 · Q6: the recommended way: comp count_distinct
dataset = learnwithpg_lab
| filter event_type = "PROCESS"
| fields agent_hostname
| comp count_distinct(agent_hostname) as hosts
