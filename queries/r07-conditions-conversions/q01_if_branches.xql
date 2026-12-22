// R07 · Q1: if() can take several tests; the first one that is true wins
dataset = learnwithpg_lab
| filter event_type = "NETWORK"
| alter size = if(bytes_sent >= 1000000, "large",
    bytes_sent >= 10000, "medium", "small")
| fields event_id, actor_process_image_name, bytes_sent, size
| sort desc bytes_sent
