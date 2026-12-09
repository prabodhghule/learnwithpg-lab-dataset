# The story inside learnwithpg_lab

**Date:** 30 Nov 2026 (UTC). **Org:** the fictional LEARNWITHPG domain.

| Host | Who | Role |
|------|-----|------|
| WS-FIN-01 | priya.sharma | Finance laptop (patient zero) |
| WS-HR-02 | rahul.verma | HR laptop (noise) |
| WS-IT-03 | anita.desai | IT admin laptop (legit admin PowerShell) |
| SRV-DC-01 | — | Domain controller |
| SRV-WEB-01 | — | Linux web server (SSH password guessing) |
| LNX-APP-01 | svc_backup | Linux app server (backup jobs) |

**Attack chain (spoiler for Episode 12):**
1. 09:20: Priya opens `Invoice_Nov2026.docm` from Outlook. `winword.exe` starts `powershell.exe -enc …`.
2. 09:20: PowerShell contacts `cdn-update.example.net` (203.0.113.50) and drops `C:\Users\Public\svchost32.exe`.
3. 09:25: `rundll32.exe comsvcs.dll, MiniDump` dumps LSASS, a credential theft technique.
4. 09:31: `psexec.exe` uses anita.desai's credentials to reach SRV-DC-01.
5. 09:33–09:40: `ntdsutil` copies the AD database, and `tar` packs it.
6. 09:42: `curl.exe` uploads about 70 MB to `files-share.example.org` (198.51.100.77).

**Side story:** at 09:12, 192.0.2.15 tries 8 SSH logins against SRV-WEB-01 in 28 seconds. All of them fail.

**False-positive traps:** anita.desai's `powershell.exe Get-ADUser` is legitimate admin work. rahul.verma's single failed logon is a typo.
