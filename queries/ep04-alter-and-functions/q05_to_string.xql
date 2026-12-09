// Ep 4 · Q5: concat() only takes text; to_string() turns a number into text
dataset = learnwithpg_lab
| filter event_type = "NETWORK"
| alter summary = concat(agent_hostname, " sent ", to_string(bytes_sent), " bytes")
| fields summary
