// R03 · Q5: dedup by desc time = the latest event per host (last seen)
dataset = learnwithpg_lab
| fields agent_hostname, event_timestamp, event_type
| dedup agent_hostname by desc event_timestamp
| sort desc event_timestamp
