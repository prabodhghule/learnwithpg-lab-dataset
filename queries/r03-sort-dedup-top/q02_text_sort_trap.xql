// R03 · Q2: numbers stored as text sort as text
dataset = learnwithpg_lab
| filter event_type = "NETWORK"
| alter bytes_text = to_string(bytes_sent)
| sort desc bytes_text
| fields event_id, agent_hostname, bytes_text
