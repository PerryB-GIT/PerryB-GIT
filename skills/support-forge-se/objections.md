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

→ Next step: Offer to share the Anthropic Enterprise Data Policy or the IT briefing doc.

**"Does this give anyone access to our systems?"**
> No inbound connections are created. The MCP architecture is outbound-only — Claude makes requests on your behalf using credentials you provide, exactly like you would manually. No one can connect to your machine through this tool. To allow remote access you would need Telnet or SSH enabled, which this does not do.

**"What if my API key gets stolen?"**
> API keys are scoped to specific permissions, have configurable expiration (we recommend 30-90 day rotation), and every API call is logged in your provider's audit trail. Even if a key were compromised, an attacker could only do what that key permits — not access your machine or other systems.

**"Is this HIPAA compliant?" (Healthcare clients)**
> Local deployment means PHI never leaves your machine to a third-party AI training system. For full HIPAA compliance you will also need: a BAA with Anthropic (available on enterprise tier), audit logging enabled, and access controls on the machine itself. We can walk through those steps — none of them are blockers to getting started.

---

## Category 2: Governance & IT

**"Our IT/security team needs to approve this"**
> Absolutely — we want them at the table early, not after the fact. Here is a pre-written briefing you can send them. The key points: local install, no new inbound ports, API tokens are user-scoped with expiration, and all access is auditable through existing provider logs.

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

Please contact Perry Bailes, perry@support-forge.com with any questions.
```

**Security Risk Assessment Outline**
When IT/security asks for a formal risk assessment, offer this structure:

```
SECURITY RISK ASSESSMENT OUTLINE
=================================
1. Asset inventory — which user machines and accounts will have Claude Code installed
2. Data flow — outbound API calls to api.anthropic.com only (port 443), no inbound connections
3. Credential management — API keys stored locally, user-scoped, expiration policy defined
4. Access controls — each user installs independently; no shared credentials
5. Audit trail — all API calls logged in Anthropic console; review monthly
6. Incident response — compromised key: revoke immediately in Anthropic console, rotate, audit logs
7. Residual risk — low; no server deployment, no inbound ports, no PHI transmission to third party
```
Offer to walk their security team through this outline on a call.

**Recommended Approval Sequence (tested at Eyam Health):**
1. Share IT briefing doc with Samad (IT/Admin) first — he can validate technical claims
2. Samad escalates to Ryan (security lead) with his recommendation
3. Request 30-minute call with Ryan + Samad before group install session
4. Outcome: security sign-off in writing before any group deployment

**"We need legal to review this"**
> Reasonable request. Key facts for legal: no data sharing agreement required for API tier (data is not retained or used for training), standard SaaS terms with Anthropic, IP in outputs belongs to the user per Anthropic's terms. Happy to provide a one-pager for their review.

→ Next step: Offer to generate the legal data processing summary (see template below) or send the IT briefing doc.

---

## Category 3: Change Resistance

**"Will this replace our jobs?"**
> The pattern we see consistently is that it eliminates the parts of the job people like least — the manual, repetitive, time-consuming work — and gives people back time for the parts that require human judgment, relationships, and creativity. It amplifies what you're already good at.

**Role-specific value props:**
- Clinical/BD: governance research, partner email synthesis, regulatory tracking, literature review
- Finance: financial modeling, forecast automation, scenario analysis, variance reporting
- IT/Admin: Google Admin automation, API management, MDM workflows, incident documentation
- Project Management: status synthesis, deadline tracking, stakeholder briefings, meeting prep

Role-specific examples to use when relevant:
- **Pam (Clinical/BD):** "Claude handles governance research, drafts AstraZeneca emails, tracks regulatory changes — so you focus on relationships and judgment calls."
- **Hannah (Finance):** "Claude builds financial models and automates forecast reports — you validate and apply your expertise."
- **Samad (IT/Admin):** "Claude automates Google Admin tasks, manages API workflows, handles MDM scripts — you focus on architecture and decisions."

**"This is too complicated"**
> That is completely fair feedback and it tells me we need to adjust the approach. Let's slow down. The goal is for this to feel like a helpful colleague, not a complex tool. We will take it one step at a time and only add complexity when you are ready for it.

**Simplified path options:**
- 1:1 session — 45-min hands-on screen-share, slower pace, focused on their machine
- Group session — proceed with the group but pair them with a buddy for the install steps
Ask: "Would it help to do a quick 1:1 session before we regroup?"

→ Next step: Ask "Would a 1:1 session work better for you before the group?" If yes — flag for Perry to schedule a solo session before the next group.

---

## Category 4: Cost & ROI

**"What is the ROI?"**
> Let's calculate it specifically for your role. If a task currently takes you X hours/week and we can reduce that by 50-70%, that is significant time returned to higher-value work. Anthropic's API cost for typical usage is $20-50/month per user. The math is usually very clear.

→ Next step: Ask "What role should we run the estimate for?" then offer to populate the business case template.

**"We do not have budget right now"**
> Totally understood. We can start with a single pilot user at minimal cost, prove the value internally, and use that to build the business case for the broader rollout. This is often the fastest path to full adoption.

Before presenting, populate all [bracketed placeholders] with what you know from discovery mode context. If a field is unknown, ask the user for it rather than leaving it blank.

**One-page business case template:**
```
AI ASSISTANT BUSINESS CASE — [Company Name]
============================================
Pilot scope: [N users], [N months]
Monthly cost: $[X] (Anthropic API + Support Forge)

[Pull the role and use case from discovery context if available. If not known, ask: "What role should I run this estimate for?"]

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
