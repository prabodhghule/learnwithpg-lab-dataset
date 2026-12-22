// R05 · Q10: wildcard_match() returns true or false; case matters, and the whole value must match
dataset = learnwithpg_lab
| filter event_id = 1002
| alter same_case = wildcard_match(action_process_image_name, "chr?me*"),
    upper_case = wildcard_match(action_process_image_name, "CHR?ME*"),
    no_star = wildcard_match(action_process_image_name, "chr?me")
| fields action_process_image_name, same_case, upper_case, no_star
