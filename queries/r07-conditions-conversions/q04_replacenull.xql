// R07 · Q4: replacenull is a STAGE: it fills the empty values of one field, for every row
dataset = learnwithpg_lab
| filter event_type = "NETWORK"
| fields event_id, action_remote_ip, dst_domain
| replacenull dst_domain = "no domain"
| filter dst_domain = "no domain"
| sort asc event_id
