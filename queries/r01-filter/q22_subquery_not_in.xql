// R01 · Q22: not in (subquery): failed logins from addresses that never logged in
dataset = learnwithpg_lab
| filter event_sub_type = "FAILURE" and action_remote_ip != null
    and action_remote_ip not in (
      dataset = learnwithpg_lab
      | filter event_sub_type = "SUCCESS" and action_remote_ip != null
      | fields action_remote_ip
    )
| comp count() as failures, count_distinct(actor_effective_username) as accounts by action_remote_ip
