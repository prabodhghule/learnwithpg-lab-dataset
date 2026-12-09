// Ep 4 · Q4: coalesce() gives a fallback, so concat never sees a NULL
dataset = learnwithpg_lab
| filter event_type = "NETWORK"
| alter destination = concat(action_remote_ip, " / ", coalesce(dst_domain, "no domain"))
| fields agent_hostname, destination
