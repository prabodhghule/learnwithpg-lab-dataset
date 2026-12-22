// R06 · Q6: pull the encoded text out of a PowerShell command
dataset = learnwithpg_lab
| filter action_process_image_command_line ~= "-enc\s"
| alter payload = arrayindex(
    regextract(action_process_image_command_line, "-enc\s(\S+)"), 0)
| alter payload_length = len(payload)
| fields event_id, payload_length, payload
