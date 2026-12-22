// R05 · Q6: split() cuts text into an array; arrayindex() picks one piece, counting from 0
dataset = learnwithpg_lab
| dedup agent_hostname by asc event_timestamp
| alter parts = split(agent_hostname, "-")
| alter team = arrayindex(parts, 1)
| fields agent_hostname, parts, team
| sort asc agent_hostname
