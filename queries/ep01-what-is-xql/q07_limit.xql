// Ep 1 · Q7: limit caps how many rows come back
// No sort before it, so WHICH 3 rows you get is not guaranteed (sort comes in Episode 3)
dataset = learnwithpg_lab
| filter agent_hostname = "WS-FIN-01" and event_type = "PROCESS"
| limit 3
