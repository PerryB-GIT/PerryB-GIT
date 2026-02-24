# Support Forge SE Agent & Toolkit Revamp — Implementation Plan

> **For Claude:** REQUIRED SUB-SKILL: Use superpowers:executing-plans to implement this plan task-by-task.

**Goal:** Build a unified `support-forge-se` agent with 5 modes, a revamped multi-OS install toolkit, and an objection handling library that enables a new SE hire to run full client engagements end-to-end.

**Architecture:** Single unified skill file (`support-forge-se`) with mode-based routing, supported by three companion skills (`se-prep`, `se-install`, `se-followup`) and a standalone objection library. Multi-agent worktrees handle parallel build streams, coordinated by a PM agent via handoff files.

**Tech Stack:** Claude Code skills (Markdown), Bash install scripts (Windows/Mac/Chromebook), Git worktrees, Fathom API (transcript pull), Gmail MCP (follow-up emails), Google Calendar MCP (scheduling)

**Design Doc:** `docs/plans/2026-02-24-support-forge-se-agent-design.md`

---

## Worktree Setup

Before starting, create isolated worktrees for each stream:

```bash
git worktree add .trees/se-agent-core -b se-agent-core
git worktree add .trees/se-toolkit-install -b se-toolkit-install
git worktree add .trees/se-toolkit-prep-followup -b se-toolkit-prep-followup
git worktree add .trees/se-objection-library -b se-objection-library
git worktree add .trees/se-qa -b se-qa
```

Each task below specifies which worktree it runs in.

---

## Task 1: Scaffold the unified SE agent skeleton

**Worktree:** `se-agent-core`
**Files:**
- Create: `skills/support-forge-se/skill.md`
- Create: `skills/support-forge-se/HANDOFF.md`

**Step 1: Create the skill directory**
```bash
mkdir -p .trees/se-agent-core/skills/support-forge-se
```

**Step 2: Write the skill skeleton**

Create `skills/support-forge-se/skill.md`:
```markdown
---
name: support-forge-se
description: Unified Sales Engineer agent for Support Forge. Handles pre-sales discovery, technical scoping, objection handling, client onboarding, and session delivery. Use for any client engagement from first contact through ongoing training sessions.
---

# Support Forge SE Agent

## Mode Detection

Identify the current mode from context or ask:
- "discovery" — pre-sales, first contact with a prospect
- "scoping" — post-discovery, building proposal
- "objection-handling" — triggered automatically by keywords
- "onboarding" — post-sale, first install session
- "session-delivery" — ongoing training sessions

State the active mode at the start of every response.

---

## MODE: DISCOVERY
[stub — Task 2]

## MODE: SCOPING
[stub — Task 3]

## MODE: OBJECTION HANDLING
[stub — Task 5]

## MODE: ONBOARDING
[stub — Task 6]

## MODE: SESSION DELIVERY
[stub — Task 7]
```

**Step 3: Verify file exists**
```bash
cat .trees/se-agent-core/skills/support-forge-se/skill.md
```
Expected: file contents printed without error

**Step 4: Commit**
```bash
cd .trees/se-agent-core
git add skills/support-forge-se/skill.md
git commit -m "feat: scaffold support-forge-se agent skeleton"
```

---

## Task 2: Build Discovery mode

**Worktree:** `se-agent-core`
**Files:**
- Modify: `skills/support-forge-se/skill.md` — replace discovery stub

**Step 1: Write the discovery mode section**

Replace the `## MODE: DISCOVERY` stub with:
```markdown
## MODE: DISCOVERY

### On Activation
1. Ask for prospect name, company, industry, and size if not already known
2. Run prospect research — search for recent news, funding, tech stack, key personnel
3. Generate a Prospect Brief (see template below)
4. Generate discovery questions tailored to their industry and size

### Prospect Brief Template
```
PROSPECT BRIEF
==============
Company: [name]
Industry: [industry]
Size: [headcount/revenue if known]
Key contacts: [names and roles]
Recent news: [1-2 relevant items]
Tech stack signals: [any known tools — CRM, email, cloud]
Likely pain points: [based on industry + size]
Relevant Support Forge use cases: [2-3 specific examples]
```

### Discovery Questions (generate 5-8 tailored to prospect)
Core areas to cover:
- Current AI usage ("Have you experimented with any AI tools so far?")
- Pain points by role ("What takes up the most manual time in your week?")
- Tech environment ("Are you on Google Workspace or Microsoft 365?")
- Security posture ("Do you have an IT or security team we should loop in?")
- Decision process ("Who else would be involved in a decision like this?")
- Timeline and urgency ("Is there a driver behind looking at this now?")

### Value Props to Weave In
- Local, private, not a chat window — connects to your actual tools
- Customizable by role — not one-size-fits-all
- Builds institutional knowledge over time
- Works alongside existing tools (Gmail, Slack, Sheets, Salesforce)
```

**Step 2: Verify edit looks correct**
```bash
grep -n "DISCOVERY" .trees/se-agent-core/skills/support-forge-se/skill.md
```
Expected: line numbers with DISCOVERY content visible

**Step 3: Commit**
```bash
cd .trees/se-agent-core
git add skills/support-forge-se/skill.md
git commit -m "feat: add discovery mode to SE agent"
```

---

## Task 3: Build Scoping mode

**Worktree:** `se-agent-core`
**Files:**
- Modify: `skills/support-forge-se/skill.md` — replace scoping stub

**Step 1: Write the scoping mode section**

Replace `## MODE: SCOPING` stub with:
```markdown
## MODE: SCOPING

### On Activation
1. Confirm discovery is complete — if not, switch to discovery mode first
2. Run technical environment assessment (see questionnaire below)
3. Map integration requirements
4. Identify risks and blockers
5. Generate scope document and proposal outline

### Tech Environment Assessment
```
TECH ENVIRONMENT QUESTIONNAIRE
===============================
OS mix: [ ] Windows [ ] Mac [ ] Chromebook [ ] Mixed [ ] Corporate-managed
Email platform: [ ] Google Workspace [ ] Microsoft 365 [ ] Other
CRM: [ ] Salesforce [ ] HubSpot [ ] Other [ ] None
Cloud: [ ] AWS [ ] Google Cloud [ ] Azure [ ] None
VPN in use: [ ] Yes [ ] No [ ] Sometimes
IT/security team: [ ] Yes — separate team [ ] Yes — same as admin [ ] No
Device management (MDM): [ ] Yes [ ] No
```

### Integration Priority Map
Tier 1 (immediate): Gmail, Calendar, Drive, GitHub
Tier 2 (session 2-3): Slack, Teams, Sheets
Tier 3 (advanced): Salesforce, AWS, Google Cloud, Vertex AI, Gemini

### Risk Flags — Escalate These
- Corporate-managed machines → requires IT session before group install
- Active VPN policy → flag for IT briefing
- HIPAA/regulated data → additional compliance steps required
- No IT contact identified → request one before proceeding
- Mixed OS group → plan for extended install time or split sessions

### Scope Document Output
Generate a 1-page scope doc including:
- Proposed phases and session count
- Integration targets by tier
- Identified risks and mitigation
- Pricing structure recommendation
- Next steps and decision ask
```

**Step 2: Commit**
```bash
cd .trees/se-agent-core
git add skills/support-forge-se/skill.md
git commit -m "feat: add scoping mode to SE agent"
```

---

## Task 4: Build se-install scripts — Windows

**Worktree:** `se-toolkit-install`
**Files:**
- Create: `skills/se-install/windows-install.sh`
- Create: `skills/se-install/skill.md`

**Step 1: Create directory**
```bash
mkdir -p .trees/se-toolkit-install/skills/se-install
```

**Step 2: Write Windows installer**

Create `skills/se-install/windows-install.sh`:
```bash
#!/usr/bin/env bash
# Support Forge — Windows Claude Code Installer
# Run in Git Bash as standard user (not admin)

set -e

echo "============================================"
echo " Support Forge Claude Code Installer"
echo " Platform: Windows (Git Bash)"
echo "============================================"

# VPN Check
echo "[CHECK] Checking for active VPN..."
if ip route | grep -q "tun\|vpn\|wg0"; then
  echo "[WARN] VPN detected. This may block npm and GitHub."
  echo "       Please disconnect VPN and re-run this script."
  exit 1
fi
echo "[OK] No VPN detected."

# Node.js Check
echo "[CHECK] Checking for Node.js..."
if ! command -v node &> /dev/null; then
  echo "[INSTALL] Node.js not found. Downloading LTS installer..."
  curl -o /tmp/node-installer.msi https://nodejs.org/dist/lts/node-v20-x64.msi
  echo "[ACTION REQUIRED] Run the downloaded installer at /tmp/node-installer.msi"
  echo "                  Then re-run this script."
  exit 1
fi
echo "[OK] Node.js $(node --version) found."

# GitHub CLI Check
echo "[CHECK] Checking for GitHub CLI..."
if ! command -v gh &> /dev/null; then
  echo "[INSTALL] Installing GitHub CLI via winget..."
  winget install --id GitHub.cli -e --source winget || {
    echo "[WARN] winget failed. Please install GitHub CLI manually from https://cli.github.com"
    exit 1
  }
fi
echo "[OK] GitHub CLI $(gh --version | head -1) found."

# Claude Code Install
echo "[INSTALL] Installing Claude Code..."
npm install -g @anthropic-ai/claude-code
echo "[OK] Claude Code installed."

# GitHub Auth
echo "[AUTH] Authenticating GitHub CLI..."
gh auth login --web
echo "[OK] GitHub authenticated."

# Repo Clone
echo "[SETUP] Cloning Support Forge toolkit repo..."
read -p "Paste the GitHub repo URL: " REPO_URL
gh repo clone "$REPO_URL" ~/claude-toolkit
echo "[OK] Repo cloned to ~/claude-toolkit."

# Install Skills
echo "[SETUP] Installing skills..."
cp -r ~/claude-toolkit/skills/* ~/.claude/skills/ 2>/dev/null || mkdir -p ~/.claude/skills && cp -r ~/claude-toolkit/skills/* ~/.claude/skills/
echo "[OK] Skills installed."

echo ""
echo "============================================"
echo " Installation complete."
echo " Open a new Git Bash window and type: claude"
echo "============================================"
```

**Step 3: Make executable**
```bash
chmod +x .trees/se-toolkit-install/skills/se-install/windows-install.sh
```

**Step 4: Commit**
```bash
cd .trees/se-toolkit-install
git add skills/se-install/windows-install.sh
git commit -m "feat: add Windows Claude Code installer script"
```

---

## Task 5: Build se-install scripts — Mac

**Worktree:** `se-toolkit-install`
**Files:**
- Create: `skills/se-install/mac-install.sh`

**Step 1: Write Mac installer**

Create `skills/se-install/mac-install.sh`:
```bash
#!/usr/bin/env bash
# Support Forge — Mac Claude Code Installer
# Run in Terminal

set -e

echo "============================================"
echo " Support Forge Claude Code Installer"
echo " Platform: macOS"
echo "============================================"

# VPN Check
echo "[CHECK] Checking for active VPN..."
if scutil --nc list | grep -q "Connected"; then
  echo "[WARN] VPN may be active. This can block npm and GitHub."
  echo "       Please disconnect VPN and re-run this script."
  read -p "Continue anyway? (y/n): " CONTINUE
  [[ "$CONTINUE" != "y" ]] && exit 1
fi
echo "[OK] VPN check passed."

# Homebrew
echo "[CHECK] Checking for Homebrew..."
if ! command -v brew &> /dev/null; then
  echo "[INSTALL] Installing Homebrew..."
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
fi
echo "[OK] Homebrew $(brew --version | head -1) found."

# Node.js
echo "[CHECK] Checking for Node.js..."
if ! command -v node &> /dev/null; then
  echo "[INSTALL] Installing Node.js via Homebrew..."
  brew install node
fi
echo "[OK] Node.js $(node --version) found."

# Git
echo "[CHECK] Checking for Git..."
if ! command -v git &> /dev/null; then
  echo "[INSTALL] Installing Git via Homebrew..."
  brew install git
fi
echo "[OK] Git $(git --version) found."

# GitHub CLI
echo "[CHECK] Checking for GitHub CLI..."
if ! command -v gh &> /dev/null; then
  echo "[INSTALL] Installing GitHub CLI via Homebrew..."
  brew install gh
fi
echo "[OK] GitHub CLI found."

# Claude Code
echo "[INSTALL] Installing Claude Code..."
npm install -g @anthropic-ai/claude-code
echo "[OK] Claude Code installed."

# GitHub Auth
echo "[AUTH] Authenticating GitHub CLI..."
gh auth login --web
echo "[OK] GitHub authenticated."

# Repo Clone
echo "[SETUP] Cloning Support Forge toolkit repo..."
read -p "Paste the GitHub repo URL: " REPO_URL
gh repo clone "$REPO_URL" ~/claude-toolkit
echo "[OK] Repo cloned to ~/claude-toolkit."

# Install Skills
echo "[SETUP] Installing skills..."
mkdir -p ~/.claude/skills
cp -r ~/claude-toolkit/skills/* ~/.claude/skills/
echo "[OK] Skills installed."

echo ""
echo "============================================"
echo " Installation complete."
echo " Open a new Terminal window and type: claude"
echo "============================================"
```

**Step 2: Make executable and commit**
```bash
chmod +x .trees/se-toolkit-install/skills/se-install/mac-install.sh
cd .trees/se-toolkit-install
git add skills/se-install/mac-install.sh
git commit -m "feat: add Mac Claude Code installer script with Homebrew"
```

---

## Task 6: Build se-install scripts — Chromebook

**Worktree:** `se-toolkit-install`
**Files:**
- Create: `skills/se-install/chromebook-install.sh`
- Create: `skills/se-install/chromebook-prereq-guide.md`

**Step 1: Write Chromebook prereq guide**

Create `skills/se-install/chromebook-prereq-guide.md`:
```markdown
# Chromebook Setup Guide — Before Your Session

You must complete these steps BEFORE the session. They cannot be done during the group install.

## Step 1: Enable Linux (Crostini)
1. Open Settings
2. Search for "Linux"
3. Click "Turn on" next to Linux development environment
4. Follow the setup wizard (takes 5-10 minutes)
5. When complete, you will see a Terminal app

## Step 2: Open Linux Terminal
- Search for "Terminal" in your app launcher
- This is where all installation commands will run

## Step 3: Check your RAM
In Terminal, run: `free -h`
- If available RAM is less than 2GB, please notify Perry before the session
- Older Chromebooks may have performance limitations

You are now ready for the session installer.
```

**Step 2: Write Chromebook installer**

Create `skills/se-install/chromebook-install.sh`:
```bash
#!/usr/bin/env bash
# Support Forge — Chromebook (Linux/Crostini) Claude Code Installer
# Run in Linux Terminal app

set -e

echo "============================================"
echo " Support Forge Claude Code Installer"
echo " Platform: Chromebook (Linux)"
echo "============================================"

# RAM Check
echo "[CHECK] Checking available RAM..."
AVAILABLE_RAM=$(free -m | awk 'NR==2{print $7}')
if [ "$AVAILABLE_RAM" -lt 1500 ]; then
  echo "[WARN] Low available RAM: ${AVAILABLE_RAM}MB"
  echo "       Performance may be limited. Notify your SE before continuing."
  read -p "Continue anyway? (y/n): " CONTINUE
  [[ "$CONTINUE" != "y" ]] && exit 1
fi
echo "[OK] RAM check passed (${AVAILABLE_RAM}MB available)."

# Update apt
echo "[SETUP] Updating package list..."
sudo apt update -y

# Git
echo "[CHECK] Checking for Git..."
if ! command -v git &> /dev/null; then
  echo "[INSTALL] Installing Git..."
  sudo apt install -y git
fi
echo "[OK] Git found."

# nvm + Node.js
echo "[INSTALL] Installing nvm and Node.js..."
if ! command -v nvm &> /dev/null; then
  curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.39.0/install.sh | bash
  export NVM_DIR="$HOME/.nvm"
  [ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
fi
nvm install --lts
nvm use --lts
echo "[OK] Node.js $(node --version) installed."

# GitHub CLI
echo "[INSTALL] Installing GitHub CLI..."
type -p curl >/dev/null || sudo apt install curl -y
curl -fsSL https://cli.github.com/packages/githubcli-archive-keyring.gpg | sudo dd of=/usr/share/keyrings/githubcli-archive-keyring.gpg
sudo chmod go+r /usr/share/keyrings/githubcli-archive-keyring.gpg
echo "deb [arch=$(dpkg --print-architecture) signed-by=/usr/share/keyrings/githubcli-archive-keyring.gpg] https://cli.github.com/packages stable main" | sudo tee /etc/apt/sources.list.d/github-cli.list > /dev/null
sudo apt update && sudo apt install gh -y
echo "[OK] GitHub CLI installed."

# Claude Code
echo "[INSTALL] Installing Claude Code..."
npm install -g @anthropic-ai/claude-code
echo "[OK] Claude Code installed."

# GitHub Auth
echo "[AUTH] Authenticating GitHub CLI..."
gh auth login --web
echo "[OK] GitHub authenticated."

# Repo Clone
echo "[SETUP] Cloning Support Forge toolkit repo..."
read -p "Paste the GitHub repo URL: " REPO_URL
gh repo clone "$REPO_URL" ~/claude-toolkit
mkdir -p ~/.claude/skills
cp -r ~/claude-toolkit/skills/* ~/.claude/skills/
echo "[OK] Repo cloned and skills installed."

echo ""
echo "============================================"
echo " Installation complete."
echo " Type: claude"
echo "============================================"
```

**Step 3: Commit**
```bash
chmod +x .trees/se-toolkit-install/skills/se-install/chromebook-install.sh
cd .trees/se-toolkit-install
git add skills/se-install/chromebook-install.sh skills/se-install/chromebook-prereq-guide.md
git commit -m "feat: add Chromebook installer and prereq guide"
```

---

## Task 7: Build se-install skill.md (orchestrator)

**Worktree:** `se-toolkit-install`
**Files:**
- Create: `skills/se-install/skill.md`

**Step 1: Write the skill**

Create `skills/se-install/skill.md`:
```markdown
---
name: se-install
description: Claude Code installation orchestrator for Support Forge client sessions. Detects OS, routes to correct installer, handles troubleshooting, and supports group and 1:1 modes. Use during any client onboarding session.
---

# SE Install Orchestrator

## On Activation

1. Ask: "What OS is this machine?" (Windows / Mac / Chromebook / Corporate-managed)
2. Ask: "Is this a group session or 1:1?"
3. Ask: "Is this machine company-issued?"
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

- Paste installer URL or command into the meeting chat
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
```

**Step 2: Commit**
```bash
cd .trees/se-toolkit-install
git add skills/se-install/skill.md
git commit -m "feat: add se-install orchestrator skill"
```

---

## Task 8: Build Objection Handling library

**Worktree:** `se-objection-library`
**Files:**
- Create: `skills/support-forge-se/objections.md`

**Step 1: Write the objection library**

Create `skills/support-forge-se/objections.md`:
```markdown
# Objection Handling Library

## Trigger Detection

Monitor all conversation context for these keywords and auto-surface relevant response:

| Keyword cluster | Category |
|----------------|----------|
| security, data, who can see, privacy, breach, hack | Security & Data Privacy |
| HIPAA, compliance, regulated, PHI, patient | HIPAA / Healthcare |
| IT, legal, approve, policy, governance, team | Governance & IT |
| replace, jobs, automation, redundant | Change Resistance |
| complicated, hard, too much, overwhelming | Complexity |
| budget, cost, ROI, justify, expensive | Cost & ROI |
| ChatGPT, already use, OpenAI, Gemini | Differentiation |

---

## Category 1: Security & Data Privacy

**"Who can see our data?"**
> Claude Code runs as a local instance on your machine. Your prompts and data do not leave your computer to a third-party server. The only connection is to Anthropic's API to process your request — the same way a Google search goes to Google. Anthropic's enterprise data policy explicitly states they do not train on API data.

**"Does this give anyone access to our systems?"**
> No inbound connections are created. The MCP architecture is outbound-only — Claude makes requests on your behalf using credentials you provide, exactly like you would manually. No one can connect to your machine through this tool. To allow remote access you would need Telnet or SSH enabled, which this does not do.

**"What if my API key gets stolen?"**
> API keys are scoped to specific permissions, have configurable expiration (we recommend 30-90 day rotation), and every API call is logged in your provider's audit trail. Even if a key were compromised, an attacker could only do what that key permits — not access your machine or other systems.

**"Is this HIPAA compliant?" (Healthcare clients)**
> Local deployment means PHI never leaves your machine to a third-party AI training system. For full HIPAA compliance you will also need: a BAA with Anthropic (available on enterprise tier), audit logging enabled, and access controls on the machine itself. We can walk through those steps — none of them are blockers to getting started.

---

## Category 2: Governance & IT

**"Our IT/security team needs to approve this"**
> Absolutely — we want them at the table early, not after the fact. Here is a pre-written briefing you can send them: [generate IT briefing doc from client context]. The key points: local install, no new inbound ports, API tokens are user-scoped with expiration, and all access is auditable through existing provider logs.

**IT Briefing Doc Template:**
```
To: [IT/Security Contact]
From: [Client Name]
Re: Claude Code AI Assistant — Technical Overview

We are evaluating Claude Code, a local AI assistant from Anthropic.
Key technical facts for your review:

- Runs locally on each user's machine (no server deployment)
- Outbound API calls only to api.anthropic.com (port 443)
- No inbound connections or new open ports required
- Authentication via user-scoped API tokens (configurable expiration)
- All API calls logged in Anthropic console audit trail
- Does not require admin/elevated privileges to run
- Data does not persist on Anthropic servers (API tier policy)

Requested approvals:
[ ] Allow outbound HTTPS to api.anthropic.com
[ ] Allow outbound HTTPS to api.github.com (for skill updates)
[ ] User-level API token creation in Google Cloud Console

Please contact [Perry Bailes, perry@support-forge.com] with any questions.
```

**"We need legal to review this"**
> Reasonable request. Key facts for legal: no data sharing agreement required for API tier (data is not retained or used for training), standard SaaS terms with Anthropic, IP in outputs belongs to the user per Anthropic's terms. Happy to provide a one-pager for their review.

---

## Category 3: Change Resistance

**"Will this replace our jobs?"**
> The pattern we see consistently is that it eliminates the parts of the job people like least — the manual, repetitive, time-consuming work — and gives people back time for the parts that require human judgment, relationships, and creativity. Ryan is using it to surface insights from email so he can focus on strategy. Hannah is using it to run financial models faster so she can spend more time on analysis. It amplifies what you're already good at.

**Role-specific value props:**
- Clinical/BD (Pam-type): governance research, partner email synthesis, regulatory tracking, literature review
- Finance (Hannah-type): financial modeling, forecast automation, scenario analysis, variance reporting
- IT/Admin (Samad-type): Google Admin automation, API management, MDM workflows, incident documentation
- Project Management (Ryan-type): status synthesis, deadline tracking, stakeholder briefings, meeting prep

**"This is too complicated"**
> That is completely fair feedback and it tells me we need to adjust the approach. Let's slow down. [Switch to 1:1 mode]. The goal is for this to feel like a helpful colleague, not a complex tool. We will take it one step at a time and only add complexity when you are ready for it.

---

## Category 4: Cost & ROI

**"What is the ROI?"**
> Let's calculate it specifically for your role. [Pull use case from discovery mode]. If [use case] currently takes you [X hours/week] and we can reduce that by 50-70%, that is [Y hours/month] returned to higher-value work. At [role seniority] that is worth roughly [$ estimate]. Anthropic's API cost for typical usage is $20-50/month per user. The math is usually very clear.

**"We do not have budget right now"**
> Totally understood. A few options: we can start with a single pilot user (usually the most enthusiastic person in the room) at minimal cost, prove the value internally, and use that to build the business case for the broader rollout. We have done this with other clients and it is often the fastest path to full adoption.

**One-page business case template:**
```
AI ASSISTANT BUSINESS CASE — [Company Name]
============================================
Pilot scope: [N users], [N months]
Monthly cost: $[X] (Anthropic API + Support Forge)

TIME SAVINGS ESTIMATE
---------------------
Role: [Role]
Current manual hours/week on [use case]: [X]
Projected reduction: 50-70%
Hours returned/month: [Y]
Value at fully-loaded cost: $[Z]/month

QUALITATIVE BENEFITS
--------------------
- [Benefit 1 specific to their use case]
- [Benefit 2]
- [Benefit 3]

PROPOSED NEXT STEP
------------------
[Single ask — pilot approval, budget conversation, next session]
```

---

## Category 5: Differentiation

**"We already use ChatGPT"**
> ChatGPT is a great tool for general questions. Claude Code is different in three ways: it runs locally and connects to your actual tools (Gmail, Drive, Sheets, Salesforce) rather than being a standalone chat window; it is customizable by role with skills built specifically for your workflows; and it builds memory over time so it learns how you work. Think of ChatGPT as a smart search engine — this is more like a trained team member who knows your business.
```

**Step 2: Commit**
```bash
cd .trees/se-objection-library
git add skills/support-forge-se/objections.md
git commit -m "feat: add objection handling library with all 5 categories"
```

---

## Task 9: Build se-prep skill

**Worktree:** `se-toolkit-prep-followup`
**Files:**
- Create: `skills/se-prep/skill.md`

**Step 1: Write the skill**

Create `skills/se-prep/skill.md`:
```markdown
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

Anyone who has not confirmed prereqs by 24 hours before session → draft a follow-up nudge email for Perry to send.
```

**Step 2: Commit**
```bash
cd .trees/se-toolkit-prep-followup
git add skills/se-prep/skill.md
git commit -m "feat: add se-prep skill with participant checklist and session brief"
```

---

## Task 10: Build se-followup skill

**Worktree:** `se-toolkit-prep-followup`
**Files:**
- Create: `skills/se-followup/skill.md`

**Step 1: Write the skill**

Create `skills/se-followup/skill.md`:
```markdown
---
name: se-followup
description: Post-session follow-up automation for Support Forge client sessions. Pulls Fathom transcript, extracts action items, drafts recap email, schedules next session, and sends day-3 check-in. Run immediately after every client session.
---

# SE Post-Session Follow-Up

## On Activation

1. Ask for Fathom recording ID or meeting link
2. Pull transcript via Fathom API
3. Run all four outputs below

## Output 1: Action Item Extract

Parse transcript and generate per-person action items:
```
ACTION ITEMS — [Session Date]
==============================
Perry:
□ [Item] — by [date]

[Participant]:
□ [Item] — by [date]
```

## Output 2: Client Recap Email

Send to all participants within 2 hours of session end.

Subject: [Client] AI Workshop Session [N] — Recap and Next Steps

```
[Participants],

Thanks for the session today. Here's a quick recap.

WHAT WE COVERED
---------------
[3-4 bullet highlights from transcript]

Recording and summary: [Fathom share link]

ACTION ITEMS
------------
[Per-person list]

NEXT SESSION
------------
[Date/time if scheduled, or availability ask]

Reach out any time with questions.

Perry Bailes
Support Forge LLC
978-219-9092
perry@support-forge.com
```

## Output 3: Next Session Scheduling

If next session not yet scheduled:
- Draft availability request
- Suggest 3 time slots based on Google Calendar
- Send via Gmail MCP

## Output 4: Day-3 Check-In

Schedule automated send for 3 days after session:

Subject: Quick check-in — [Client] Claude Code

```
Hi [Participant],

Just checking in — how has Claude Code been treating you since our session?

Any questions, issues, or things you want to explore? Happy to help over email or schedule a quick call.

Perry Bailes
Support Forge LLC
```
```

**Step 2: Commit**
```bash
cd .trees/se-toolkit-prep-followup
git add skills/se-followup/skill.md
git commit -m "feat: add se-followup skill with recap, action items, and day-3 check-in"
```

---

## Task 11: Integrate all modes into unified se agent

**Worktree:** `se-agent-core`
**Files:**
- Modify: `skills/support-forge-se/skill.md` — replace remaining stubs with references

**Step 1: Update onboarding and session-delivery stubs**

Replace `## MODE: ONBOARDING` stub:
```markdown
## MODE: ONBOARDING

### On Activation
1. Confirm sale is closed and scope doc is signed
2. Run se-prep skill for Session 1
3. During session: use se-install skill
4. After session: run se-followup skill
5. Surface objections automatically via objection library

### Session 1 Standard Flow
1. Welcome and agenda (5 min)
2. Value prop reinforcement — why we are here (5 min)
3. Install run — se-install skill (30-45 min)
4. First skill demo — show one relevant use case for their role (10 min)
5. Q&A and next steps (10 min)
6. Schedule Session 2 before leaving the call
```

Replace `## MODE: SESSION-DELIVERY` stub:
```markdown
## MODE: SESSION-DELIVERY

### On Activation
1. Run se-prep — pull prior session open items, generate session brief
2. During session: track questions, blockers, and value moments
3. After session: run se-followup — recap email, action items, day-3 check-in

### Value Prop Reinforcement Triggers
- New stakeholder joins → re-run discovery-mode value props for their role
- Someone expresses doubt or frustration → trigger objection-handling
- A win occurs (first automation, first skill used) → capture and surface for future business case
```

**Step 2: Add companion skill references to header**

Add to top of `skill.md` after mode detection:
```markdown
## Companion Skills
- Pre-session: `/se-prep`
- Install: `/se-install`
- Post-session: `/se-followup`
- Objection detail: see `objections.md` (always-on layer)
```

**Step 3: Commit**
```bash
cd .trees/se-agent-core
git add skills/support-forge-se/skill.md
git commit -m "feat: complete unified SE agent with all modes and companion skill references"
```

---

## Task 12: QA Pass

**Worktree:** `se-qa`

**Step 1: Test discovery mode**
Open Claude Code, invoke `/support-forge-se`, state "I'm in discovery mode with a healthcare company, 50 employees, Google Workspace."
Expected: Prospect brief template populated, discovery questions generated, HIPAA value prop surfaced.

**Step 2: Test objection triggers**
In active session, say "Our security team is concerned about who can see our data."
Expected: Objection-handling mode fires automatically with Category 1 response.

**Step 3: Test Windows installer (dry run)**
```bash
bash skills/se-install/windows-install.sh --dry-run 2>&1
```
Expected: All checks run, no actual installs triggered, output readable.

**Step 4: Test Mac installer (dry run)**
```bash
bash skills/se-install/mac-install.sh --dry-run 2>&1
```
Expected: Homebrew check runs, all steps logged.

**Step 5: Test se-prep output**
Invoke `/se-prep`, provide 3 participants (Windows, Mac, Chromebook), one unconfirmed.
Expected: Three OS-specific checklist emails drafted, flag report generated for unconfirmed participant.

**Step 6: Test se-followup output**
Provide a Fathom recording ID.
Expected: Action items extracted per person, recap email drafted, day-3 check-in scheduled.

**Step 7: Commit QA notes**
```bash
cd .trees/se-qa
cat > QA-RESULTS.md << 'EOF'
# QA Results — SE Agent & Toolkit
Date: [DATE]
Tester: [NAME]

| Test | Pass/Fail | Notes |
|------|-----------|-------|
| Discovery mode | | |
| Objection trigger | | |
| Windows installer | | |
| Mac installer | | |
| Chromebook installer | | |
| se-prep | | |
| se-followup | | |
EOF
git add QA-RESULTS.md
git commit -m "qa: add QA results template for SE agent and toolkit"
```

---

## Task 13: Merge all worktrees and deploy

**Step 1: Merge each worktree branch into main**
```bash
git checkout main
git merge se-agent-core --no-ff -m "feat: merge SE agent core"
git merge se-toolkit-install --no-ff -m "feat: merge SE install toolkit"
git merge se-toolkit-prep-followup --no-ff -m "feat: merge se-prep and se-followup skills"
git merge se-objection-library --no-ff -m "feat: merge objection handling library"
git merge se-qa --no-ff -m "qa: merge QA results"
```

**Step 2: Deploy skills to local Claude**
```bash
cp -r skills/support-forge-se ~/.claude/skills/
cp -r skills/se-prep ~/.claude/skills/
cp -r skills/se-install ~/.claude/skills/
cp -r skills/se-followup ~/.claude/skills/
```

**Step 3: Verify skills are available**
Open Claude Code, type `/` and confirm all four skills appear in the list.

**Step 4: Clean up worktrees**
```bash
git worktree remove .trees/se-agent-core
git worktree remove .trees/se-toolkit-install
git worktree remove .trees/se-toolkit-prep-followup
git worktree remove .trees/se-objection-library
git worktree remove .trees/se-qa
```

**Step 5: Final commit**
```bash
git add .
git commit -m "feat: deploy SE agent and toolkit revamp to local Claude skills"
```

---

## Success Criteria

- [ ] `/support-forge-se` launches and correctly identifies mode from context
- [ ] Objection keywords trigger automatic response without being asked
- [ ] Windows, Mac, and Chromebook installers run without error on clean machines
- [ ] Corporate machine detection stops install and generates IT briefing
- [ ] VPN detection fires warning before proceeding
- [ ] `/se-prep` generates correct OS-specific checklist for each participant
- [ ] `/se-followup` pulls Fathom transcript and generates recap email draft
- [ ] A new SE hire can run a full mock engagement using only these skills
