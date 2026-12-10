// R01 · Q21: in (subquery): network events from hosts that ran encoded PowerShell
dataset = learnwithpg_lab
| filter event_type = "NETWORK" and agent_hostname in (
    dataset = learnwithpg_lab
    | filter action_process_image_command_line contains "-enc"
    | fields agent_hostname
  )
| fields event_id, agent_hostname, action_remote_ip, action_remote_port, bytes_sent
