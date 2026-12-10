// R01 · Q10: * wildcard inside =
dataset = learnwithpg_lab
| filter dst_domain = "*.example.org"
| fields event_id, agent_hostname, event_type, dst_domain
