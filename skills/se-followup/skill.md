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
