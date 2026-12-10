// R01 · Q18: not incidr: everything outside private ranges
dataset = learnwithpg_lab
| filter action_remote_ip != null
    and action_remote_ip not incidr "10.0.0.0/8, 172.16.0.0/12, 192.168.0.0/16"
| comp count() as events by action_remote_ip
| sort desc events
