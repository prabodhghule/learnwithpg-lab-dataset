// Ep 4 · Q3: the concat trap: one NULL input makes the whole result NULL
dataset = learnwithpg_lab
| filter event_type = "NETWORK"
| alter destination = concat(action_remote_ip, " / ", dst_domain)
| fields agent_hostname, action_remote_ip, dst_domain, destination
