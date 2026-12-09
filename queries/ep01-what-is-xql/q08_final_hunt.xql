/* Ep 1 · Q8: the finished hunt
   Question: "What programs ran on WS-FIN-01, and who started them?" */
dataset = learnwithpg_lab                                  // 1. where
| filter agent_hostname = "WS-FIN-01"                      // 2. which host
    and event_type = "PROCESS"                             //    which kind of event
| fields event_timestamp as time,                          // 3. which columns
         actor_process_image_name as parent,
         action_process_image_name as process,
         action_process_image_command_line as command_line
| limit 100                                                // 4. safety cap
