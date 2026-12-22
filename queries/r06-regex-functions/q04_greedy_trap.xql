// R06 · Q4: the greedy trap: .+ runs to the LAST backslash; [^\\]+ stops at the first one
dataset = learnwithpg_lab
| filter event_id in (1006, 1022)
| alter greedy = arrayindex(
    regextract(action_process_image_command_line, "Users\\(.+)\\[a-z]"), 0),
  precise = arrayindex(
    regextract(action_process_image_command_line, "Users\\([^\\]+)"), 0)
| fields event_id, greedy, precise
| sort asc event_id
