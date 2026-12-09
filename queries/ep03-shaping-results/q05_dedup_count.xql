// Ep 3 · Q5: counting unique machines with dedup (works, but the docs call it less efficient)
dataset = learnwithpg_lab
| filter event_type = "PROCESS"
| dedup agent_hostname
| comp count() as hosts
