// R05 · Q3: defang domains so nobody clicks them in a report
dataset = learnwithpg_lab
| filter event_type = "DNS"
| alter safe_domain = replace(dst_domain, ".", "[.]")
| fields event_id, dst_domain, safe_domain
| sort asc event_id
