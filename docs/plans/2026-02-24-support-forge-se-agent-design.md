# Support Forge SE Agent & Toolkit Revamp — Design Document
**Date:** 2026-02-24
**Author:** Perry Bailes / Support Forge LLC
**Status:** Approved — Ready for Implementation Planning

---

## Overview

Build a unified Sales Engineer (SE) agent (`support-forge-se`) and revamp the AI toolkit to support consistent, scalable pre-sales and post-sales delivery. The system must be operable by a future SE hire with zero handholding from Perry, and eventually self-serviceable by clients like Eyam Health.

**North star:** Close deals faster. Deliver sessions consistently.

---

## Goals

- Eliminate improvisation on security, governance, and objection questions during sales and delivery
- Make group onboarding sessions succeed the first time regardless of OS or machine type
- Create a workflow a new SE hire can pick up and run end-to-end
- Build toward client self-service for new team member onboarding

---

## Agent Architecture

### Name: `support-forge-se`
**Type:** Unified skill with 5 modes + always-on objection layer
**Invocation:** `/support-forge-se` or auto-detected by context

### Modes

| Mode | Trigger | Primary Job |
|------|---------|-------------|
| `discovery` | Pre-sales, first contact | Research prospect, build profile, generate discovery questions, surface industry-specific use cases |
| `scoping` | Post-discovery, pre-proposal | Assess tech environment, map integrations, identify risks, produce scope doc |
| `objection-handling` | Always-on, trigger-based | Security, governance, data privacy, cost, change resistance — fires automatically on keyword detection |
| `onboarding` | Post-sale, session 1+ | Pre-session checklist, install sequencing, troubleshooting trees, live session support |
| `session-delivery` | Ongoing sessions | Session prep, recap generation, value prop reinforcement, scheduling, between-session follow-up |

### Objection Handling — Always-On Layer

Monitors all conversation context for trigger keywords and surfaces relevant responses automatically. Does not wait to be asked.

**Trigger keywords:** security, data, who can see, privacy, HIPAA, legal, IT, compliance, replace, job, complicated, budget, ROI, justify, ChatGPT, already use

**Category 1: Security & Data Privacy**
- Local instance architecture — no cloud storage of prompts
- MCP traffic model — only user-initiated, no inbound access
- API key security — token expiration, rotation policy, audit logging, scoped permissions
- HIPAA framing for healthcare clients — local deployment, no PHI leaving machine, additional compliance steps

**Category 2: Governance & IT**
- Pre-written IT briefing doc template
- Security risk assessment outline
- Recommended approval workflow (Ryan/Samad model — loop in security team early, get Ryan's sign-off)
- Legal data processing summary — no vendor data sharing, configurable retention, IP ownership

**Category 3: Change Resistance**
- Job displacement reframe — augmentation talking points, role-specific value props
  - Clinical/BD (Pam): governance research, AstraZeneca email synthesis, regulatory tracking
  - Finance (Hannah): financial modeling, forecast automation
  - IT/Admin (Samad): Google Admin automation, API management, MDM workflows
- Complexity trigger — switches to simplified onboarding path, offers 1:1 vs. group session
- ChatGPT differentiation — local, customizable, connected to real tools, not a chat window

**Category 4: Cost & ROI**
- Time-savings estimator — auto-populated from discovery mode (role + use case)
- Phased rollout option for budget-constrained clients
- One-page business case template — auto-filled with client context

### Value Proposition Layer

Value props are not pre-sales only. They resurface at trigger points throughout the full lifecycle:
- **Pre-sales:** Close the deal
- **Mid-session:** When friction, skepticism, or a new stakeholder appears (e.g., security team joining late)
- **Between sessions:** Reinforce progress, surface wins, build momentum toward Session 2+

---

## Toolkit Revamp

The toolkit is rebuilt around three phases — before, during, and after every session.

### Phase 1: Pre-Session (`se-prep`)

Runs 24-48 hours before any session. Sends OS-specific checklist to participants and generates session brief for the SE.

**Participant OS Detection**
Pre-session questionnaire asks participants to identify their OS. Correct checklist is sent automatically.

**Windows Prerequisites**
- Git Bash
- Node.js (LTS)
- GitHub CLI (`gh`)
- Claude Code (`npm install -g @anthropic-ai/claude-code`)
- GitHub account + repo access confirmed

**Mac Prerequisites**
- Homebrew (installed first — foundation for all subsequent installs)
- Node.js via Homebrew (`brew install node`)
- Git via Homebrew (`brew install git`)
- GitHub CLI via Homebrew (`brew install gh`)
- Claude Code via npm
- GitHub account + repo access confirmed

**Chromebook Prerequisites**
- Linux (Crostini) environment enabled — flagged as manual step requiring user action before session
- Node.js via nvm (more reliable than apt on Chromebook)
- Git, GitHub CLI, Claude Code
- Warning: Chromebook support has known limitations (RAM constraints on older models, no native Windows paths)
- Recommendation: schedule 1:1 rather than including in group session

**Corporate-Managed Machine Protocol**
- Pre-session questionnaire asks "Is this a company-issued device?"
- If yes: flag immediately, surface IT approval request template, recommend scheduling a separate IT-involved session
- Prevents one locked-down machine from derailing a group session

**VPN Protocol**
- Pre-session email instructs participants to disconnect VPN before install
- Installer includes VPN detection step — warns if VPN is active and could block GitHub, npm, or Anthropic API
- SE agent has canned IT pushback talking points for VPN policy conflicts

**SE Session Brief (auto-generated)**
- Who is attending, roles, known use cases
- Open items from prior sessions
- Participants who have not confirmed prerequisites (flagged for outreach before session)
- Recommended session flow based on group composition

### Phase 2: In-Session (`se-install`)

Rebuilt install flow replacing manual walk-through.

- Single-command installer handling full stack in sequence (OS-detected, auto-branching)
- Consolidated human-in-the-loop prompts — one approval screen instead of multiple
- Troubleshooting trees built in — agent diagnoses and self-heals errors rather than stopping
- **Group mode:** Perry/SE stays at front, participants run async install, agent monitors and flags blockers
- **1:1 mode:** Hands-on, screen-share focused, slower pace with more explanation

### Phase 3: Post-Session (`se-followup`)

Runs automatically after every session.

- Pulls Fathom transcript, extracts action items per person
- Drafts follow-up email (participant-facing recap: what we did, what's next, open items)
- Schedules next session prompt
- Day-3 between-session check-in email — brief, asks if anything broke or questions came up

---

## Multi-Agent Collaboration & Worktrees

This system is designed to run multiple agent instances concurrently using git worktrees for isolation. This enables parallel workstreams without state conflicts.

### Worktree Strategy

Each major workstream gets its own isolated worktree branch:

| Worktree Branch | Agent Instance | Job |
|----------------|----------------|-----|
| `se-agent-core` | Instance 1 | Builds and tests the unified `support-forge-se` skill |
| `se-toolkit-install` | Instance 2 | Rebuilds `se-install` scripts for all four OS environments |
| `se-toolkit-prep-followup` | Instance 3 | Builds `se-prep` and `se-followup` skills |
| `se-objection-library` | Instance 4 | Builds and populates the objection handling knowledge base |
| `se-qa` | Instance 5 | QA pass — runs test scripts against all other branches |

Worktrees are created under `.claude/worktrees/` or `.trees/` and cleaned up after merge.

### Collaborative Agent Model

Agents do not share state directly. Coordination happens through:
- **Shared design doc** (this file) — single source of truth all instances reference
- **Git commits** — each instance commits its work to its worktree branch; the orchestrating agent (Perry or a PM agent) reviews and merges
- **Handoff files** — each instance writes a `HANDOFF.md` to its worktree root describing what it built, what's tested, and what's pending before the next agent picks up

### Orchestration

A lightweight PM agent (`sc:pm`) coordinates the worktree instances:
- Assigns tasks to instances
- Monitors completion via handoff files
- Sequences merges (install scripts must be complete before QA agent runs)
- Surfaces blockers to Perry

---

## QA Plan

### Layer 1: Agent QA
- Each mode gets a test script covering happy path and edge cases
- Objection handling stress-tested with real Eyam scenarios (Pam data privacy, Samad security, VPN, corporate machine)
- Value prop triggers tested across all five modes

### Layer 2: Toolkit QA
- Fresh machine testing on all four environments (Windows, Mac, Chromebook, corporate-managed)
- Clean slate install (no prerequisites) and partial install scenarios
- VPN-active and VPN-off for each OS
- Group session simulation with 3-5 concurrent users

### Layer 3: SE Hire Readiness
- New SE hire can run full discovery-to-close cycle using only the agent
- Mock client engagement end-to-end — no Perry input
- Pass criteria: proposal generated, objections handled, session delivered, recap sent

### Layer 4: Client Self-Service Readiness
- Client can onboard a new team member using toolkit alone
- Tested by someone unfamiliar attempting solo install using only pre-session guide
- Pass criteria: Claude Code running, repo cloned, first skill invoked — no support call needed

---

## Rollout Sequence

1. `se-install` — fixes most immediate pain (group sessions)
2. Objection handling library — directly impacts sales velocity
3. `se-prep` and `se-followup` — wraps session experience
4. Integrate all modes into unified `support-forge-se` agent
5. Full QA pass across all layers
6. Deploy to PerryB-GIT repo
7. Document for SE hire onboarding

---

## Success Criteria (90 days)

- Security/governance objections handled without Perry improvising
- Proposals generated same-day after discovery call
- Group install sessions complete with zero mid-session derailments
- A new SE hire can run a full engagement end-to-end using only this system
