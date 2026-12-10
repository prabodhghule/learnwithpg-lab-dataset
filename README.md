# LearnwithPG lab dataset · Series 1: Cortex XQL

The sample logs used in every episode of the **LearnwithPG Cortex XQL** video series on YouTube. Upload them to your own **lab** tenant and every query from the videos returns exactly the results shown on screen.

**Everything here is invented.** 50 events from one fictional morning (30 Nov 2026) at a made-up company. IP addresses come from documentation ranges (RFC 5737) and private ranges, domains are `example.*`, and no real organisation's data is included.

## Files
| File | What it is |
|------|------------|
| `learnwithpg_lab.json` | **Upload this one.** JSON Lines, one event per line |
| `learnwithpg_lab.csv` | The same data, to open in Excel |
| `SCHEMA.md` | Every field, its type and meaning |
| `queries/` | Every query from every episode, ready to paste |
| `STORY.md` | ⚠️ Spoiler: the attack hidden in the data (solved step by step across the series) |

## Upload it to your lab tenant (Cortex XSIAM)
1. Go to **Settings → Configurations → Data Management → Dataset Management**.
2. Click **+ Lookup**, name it **`learnwithpg_lab`**, and upload `learnwithpg_lab.json`.
3. **Run this setup query once.** A lookup upload stores numbers as text and empty values as `""`. This query restores real numbers and real NULLs, so your results match the videos exactly:
   ```
   dataset = learnwithpg_lab
   | alter event_id = to_integer(event_id), bytes_sent = to_integer(bytes_sent), action_remote_port = to_integer(action_remote_port)
   | alter agent_hostname = if(agent_hostname != "", agent_hostname),
           agent_os_type = if(agent_os_type != "", agent_os_type),
           agent_ip = if(agent_ip != "", agent_ip),
           event_type = if(event_type != "", event_type),
           event_sub_type = if(event_sub_type != "", event_sub_type),
           actor_effective_username = if(actor_effective_username != "", actor_effective_username),
           actor_process_image_name = if(actor_process_image_name != "", actor_process_image_name),
           action_process_image_name = if(action_process_image_name != "", action_process_image_name),
           action_process_image_command_line = if(action_process_image_command_line != "", action_process_image_command_line),
           action_process_image_sha256 = if(action_process_image_sha256 != "", action_process_image_sha256),
           action_remote_ip = if(action_remote_ip != "", action_remote_ip),
           dst_domain = if(dst_domain != "", dst_domain),
           action_file_path = if(action_file_path != "", action_file_path),
           logon_type = if(logon_type != "", logon_type)
   | target type=lookup learnwithpg_lab
   ```
4. Check it, in **Investigation & Response → XQL Search**:
   - `dataset = learnwithpg_lab` → **50 results**, and `bytes_sent` shows **#** (a number) in the Fields panel
   - `dataset = learnwithpg_lab | filter actor_process_image_name = null` → **7 results**

Use a lab or test tenant, not a production or customer tenant. Times are stored in UTC; the console shows them in your own time zone.

## Lab data vs. real data
The lab keeps things simple to learn on. In real `xdr_data`:
- event types are `ENUM.` values (for example `ENUM.PROCESS`), not plain strings like `"PROCESS"`
- time lives in the `_time` system field, not in a text `event_timestamp`

Each episode ends with a **"Now try it on real data"** version of its query.

## Updates
Rows are only ever **added**, never changed, so every past video keeps matching.

---
Independent learning content. Not affiliated with or endorsed by Palo Alto Networks. Cortex, Cortex XDR and Cortex XSIAM are trademarks of Palo Alto Networks.
