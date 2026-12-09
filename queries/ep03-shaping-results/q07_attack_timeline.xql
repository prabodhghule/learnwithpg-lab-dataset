/* Ep 3: the finished hunt
   The attack, in order */
dataset = learnwithpg_lab
| filter event_type = "PROCESS" and agent_hostname in ("WS-FIN-01", "SRV-DC-01")
    and event_timestamp >= "2026-11-30 09:20:00" and event_timestamp < "2026-11-30 09:45:00"
| fields event_timestamp, agent_hostname, actor_process_image_name, action_process_image_name
| sort asc event_timestamp
