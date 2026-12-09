// Ep 1 · Q3: only PROCESS events on that host
dataset = learnwithpg_lab
| filter agent_hostname = "WS-FIN-01" and event_type = "PROCESS"
