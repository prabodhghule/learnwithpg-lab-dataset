// R06 · Q8: capital-letter patterns still match by default (tested in a tenant; the docs say otherwise)
dataset = learnwithpg_lab
| filter event_id = 1006
| alter found = arrayindex(regextract(action_process_image_command_line, "TEAMS\.EXE"), 0),
    renamed = replex(agent_hostname, "ws", "PC")
| fields agent_hostname, found, renamed
