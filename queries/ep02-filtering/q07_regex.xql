// Ep 2 · Q7: ~= is a regular expression match. Catches -e, -enc and -encodedcommand
dataset = learnwithpg_lab
| filter action_process_image_command_line ~= "(?i)\s-e(nc|ncodedcommand)?\s"
| fields event_timestamp, agent_hostname, action_process_image_name,
         action_process_image_command_line
