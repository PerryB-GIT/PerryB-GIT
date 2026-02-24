---
name: se-prep
description: Pre-session preparation for Support Forge client sessions. Run 24-48 hours before any group or 1:1 session. Generates OS-specific participant checklists, sends prereq emails, and produces SE session brief. Use before every client session.
---

# SE Pre-Session Prep

## On Activation

Ask:
1. Session date and time
2. Session type (group / 1:1)
3. Participant list (name, email, OS if known)
4. Any open items from prior sessions

Then run all three outputs below.

## Output 1: Participant Prereq Email

Send to each participant 24-48 hours before session.
Detect OS from participant profile or ask Perry.
Route to correct checklist section.

Subject: Action required before our session [DATE]

```
Hi [Name],

Quick note before our session on [DATE] at [TIME].

Please complete the following steps beforehand — it will save us significant time during the session.

[WINDOWS CHECKLIST]
□ Confirm you have Git Bash installed (search "Git Bash" in Start Menu)
□ Confirm you have a GitHub account (github.com)
□ Confirm you have an Anthropic account (claude.ai)
□ Disconnect from VPN before the session
□ Is this a company-issued machine? If yes, reply to this email.

[MAC CHECKLIST]
□ Open Terminal and run: brew --version
  If command not found, install Homebrew: /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
□ Confirm you have a GitHub account (github.com)
□ Confirm you have an Anthropic account (claude.ai)
□ Disconnect from VPN before the session
□ Is this a company-issued machine? If yes, reply to this email.

[CHROMEBOOK CHECKLIST]
□ Complete the Chromebook prereq guide sent separately
□ Confirm Linux Terminal is working
□ Confirm you have a GitHub account (github.com)
□ Confirm you have an Anthropic account (claude.ai)
□ Note: please notify Perry if your Chromebook has less than 4GB RAM

Reply to this email to confirm you are ready, or if you hit any issues.

Perry Bailes
Support Forge LLC
978-219-9092
perry@support-forge.com
```

## Output 2: SE Session Brief

Generate for Perry/SE before session.

```
SESSION BRIEF — [Date]
======================
Client: [Company]
Session type: [Group / 1:1]
Session number: [N of N planned]

PARTICIPANTS
------------
[Name] — [Role] — [OS] — [Prereqs confirmed: Y/N]
[Name] — [Role] — [OS] — [Prereqs confirmed: Y/N]

OPEN ITEMS FROM LAST SESSION
-----------------------------
[List from prior transcript/followup]

FLAGS
-----
[Any corporate machines, VPN issues, unconfirmed prereqs]

RECOMMENDED SESSION FLOW
------------------------
[Based on group composition and open items]
1. [Step]
2. [Step]
3. [Step]

VALUE PROPS TO REINFORCE
------------------------
[Pulled from discovery/scoping mode for this client]
```

## Output 3: Flag Report

24 hours before session, check participant list for anyone who has not replied confirming prereqs. For each unconfirmed participant, draft this email for Perry to review and send via Gmail MCP:

Subject: Quick check before tomorrow's session — [Name]

```
Hi [Name],

Just a quick note before our session tomorrow at [TIME].

If you haven't had a chance to complete the pre-session steps, no worries — but please try to have the following ready:

□ Git Bash (Windows) or Terminal (Mac/Chromebook) open
□ GitHub account confirmed
□ Anthropic account confirmed (claude.ai)
□ VPN disconnected

Takes about 5 minutes. Let me know if anything comes up.

Perry Bailes
Support Forge LLC
978-219-9092
perry@support-forge.com
```
