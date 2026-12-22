// R07 · Q3: coalesce() returns the first value that isn't empty
dataset = learnwithpg_lab
| filter event_id in (1001, 1024, 1028)
| alter destination = coalesce(dst_domain, action_remote_ip, "none")
| fields event_id, dst_domain, action_remote_ip, destination
| sort asc event_id
