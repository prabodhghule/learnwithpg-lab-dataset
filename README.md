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
2. Click **+ Lookup**, name it **`learnwithpg_lab`**, and upload `learnwithpg_lab.json` (lookup uploads take JSON Lines up to 30 MB).
3. Open **Investigation & Response → Search → Query Builder → XQL**, and run:
   ```
   dataset = learnwithpg_lab
   ```
   You should get **50 results**.

Use a lab or test tenant, not a production or customer tenant.

## Lab data vs. real data
The lab keeps things simple to learn on. In real `xdr_data`:
- event types are `ENUM.` values (for example `ENUM.PROCESS`), not plain strings like `"PROCESS"`
- time lives in the `_time` system field, not in a text `event_timestamp`

Each episode ends with a **"Now try it on real data"** version of its query.

## Updates
Rows are only ever **added**, never changed, so every past video keeps matching.

---
Independent learning content. Not affiliated with or endorsed by Palo Alto Networks. Cortex, Cortex XDR and Cortex XSIAM are trademarks of Palo Alto Networks.
