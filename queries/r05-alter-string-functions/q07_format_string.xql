// R05 · Q7: format_string() fills a template: %s for text, %d for whole numbers
dataset = learnwithpg_lab
| filter event_type = "NETWORK" and bytes_sent > 1000000
| alter alert = format_string("Event %06d: %s sent %d bytes",
    event_id, agent_hostname, bytes_sent)
| fields event_id, alert
| sort asc event_id
