---
name: se-install
description: Claude Code installation orchestrator for Support Forge client sessions. Detects OS, routes to correct installer, handles troubleshooting, and supports group and 1:1 modes. Use during any client onboarding session.
---

# SE Install Orchestrator

## On Activation

1. Ask: "What OS is this machine?" (Windows / Mac / Chromebook / Corporate-managed)
2. Ask: "Is this a group session or 1:1?"
3. Ask: "Is this machine company-issued?"

**If question 3 is "Yes" — stop immediately and route to Corporate Machine Protocol, regardless of OS or session type.**

4. Route to correct installer based on answers

## Routing Logic

| OS | Company-issued | Route |
|----|---------------|-------|
| Windows | No | windows-install.sh |
| Mac | No | mac-install.sh |
| Chromebook | No | chromebook-install.sh (prereq guide first) |
| Any | Yes | Corporate protocol — stop, send IT briefing template |

## Corporate Machine Protocol

Do NOT proceed with install. Instead:
1. Inform the participant their machine requires IT approval
2. Generate IT briefing email (see objection-handling: governance)
3. Schedule a separate IT-involved session
4. Continue group session with remaining participants

## Group Mode

- Paste the raw GitHub URL for the platform-appropriate installer script (`windows-install.sh`, `mac-install.sh`, or `chromebook-install.sh`) into the meeting chat
- Have all participants run simultaneously
- Monitor for error reports in chat
- Common errors and fixes:
  - "npm not found" → Node.js not installed, re-run from Step 1
  - "gh: command not found" → GitHub CLI install failed, run manually
  - "permission denied" → run Git Bash as administrator (Windows)
  - "cannot connect to github.com" → VPN active, disconnect and retry
  - "low disk space" → need 2GB free minimum

## 1:1 Mode

Walk through each step screen-share. Pause at each prompt. Explain what each step does.
