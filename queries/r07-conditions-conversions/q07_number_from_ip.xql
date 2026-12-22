// R07 · Q7: cut a number out of text, convert it, then compare it as a number
dataset = learnwithpg_lab
| alter network = to_integer(arrayindex(split(agent_ip, "."), 2))
| filter network >= 2
| comp count() as events by agent_hostname, network
| sort desc events
