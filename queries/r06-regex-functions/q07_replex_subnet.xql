// R06 · Q7: replex() replaces what the pattern matches: group computers by subnet
dataset = learnwithpg_lab
| alter subnet = replex(agent_ip, "\d+$", "x")
| comp count_distinct(agent_hostname) as computers by subnet
| sort asc subnet
