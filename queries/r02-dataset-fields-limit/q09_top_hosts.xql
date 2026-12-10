// R02 · Q9: limit after comp + sort = the top N groups
dataset = learnwithpg_lab
| comp count() as events by agent_hostname
| sort desc events
| limit 3
