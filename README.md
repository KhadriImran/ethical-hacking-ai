# Ethical Hacking with AI — Student Cloud Lab

A browser-based lab for the short-term **Ethical Hacking with AI** workshop
by Avanteia. Every student gets an **identical Linux terminal** in their
browser with all tools pre-installed — no Linux install needed on the lab PC,
works on slow machines, same commands for all 30 students.

## 3 Rules (read first)
1. Only use these on your **own** computer/phone/accounts — or the practice targets we give you.
2. Camera/phishing tools (CamPhish, Zphisher) are shown on **your own** test device/account only. Never on another person.
3. Learning = allowed. Attacking someone without permission = a crime (IT Act, 2000).

---

## How a student starts (one time, ~2 minutes)
1. Make a free account at **https://github.com** (skip if you already have one).
2. Open this repository and click the green **`< > Code`** button.
3. Go to the **Codespaces** tab → **Create codespace on main**.
4. Wait ~1–2 min while it builds. You now have a full Linux terminal **in your browser**.
5. In the terminal, run `cd ~/hacklab` and start following the portal.

> Each student's Codespace is private to them and runs on GitHub's free tier
> (60 hours/month). Close the browser tab when done; **stop** the codespace from
> github.com/codespaces to save hours.

## What's pre-installed
`nmap` · `whatweb` · `theHarvester` · `httrack` · `steghide` · `cmatrix` ·
`hollywood` · `sl` · `tshark` · Docker (for Juice Shop) · CamPhish · Zphisher ·
`garak` · `pentestgpt` (needs an API key).

## Tools that are NOT in the cloud terminal
These need a real desktop or are websites — the portal explains each:
- **Wireshark (GUI)** → use `tshark` on a sample capture in the cloud, or teacher demos the GUI locally.
- **Burp Suite / Brave+Tor** → download on a local machine (teacher demo).
- **HaveIBeenPwned, OSINT Framework, Shodan, Google Dorks, Darknet Diaries, AI Copilot, 2FA** → just open in any browser tab.

## For the teacher
- Make this a **public** repo so students can create codespaces from it without a fork.
- Files live in `.devcontainer/` — the `Dockerfile` controls exactly which tools everyone gets. Change it in one place and every new codespace is updated.
- The student portal page link goes here: **<paste portal URL>**
