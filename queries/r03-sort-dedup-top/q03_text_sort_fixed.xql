// R03 · Q3: convert with to_integer() before sorting
dataset = learnwithpg_lab
| filter event_type = "NETWORK"
| alter bytes_text = to_string(bytes_sent)
| alter bytes_number = to_integer(bytes_text)
| sort desc bytes_number
| fields event_id, agent_hostname, bytes_number
