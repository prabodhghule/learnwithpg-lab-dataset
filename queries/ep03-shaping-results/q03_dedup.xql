// Ep 3 · Q3: dedup keeps one row per value. Which machines started a process?
dataset = learnwithpg_lab
| filter event_type = "PROCESS"
| fields agent_hostname
| dedup agent_hostname
| sort asc agent_hostname
