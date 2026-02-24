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
1. Check Google Calendar for 3 available 60-minute slots in the next 7-10 business days
2. Draft and send this email via Gmail MCP:

Subject: Next session availability — [Client] AI Workshop

```
Hi [Participants],

Great session today. Let's lock in our next one.

Here are a few times that work on my end — does any of these work for you?

• [Day, Date] at [Time] [Timezone]
• [Day, Date] at [Time] [Timezone]
• [Day, Date] at [Time] [Timezone]

Just reply with your preference or suggest something else if none of these work.

Perry Bailes
Support Forge LLC
978-219-9092
perry@support-forge.com
```

If next session is already scheduled: confirm the date is captured and include it in the NEXT SESSION section of the Output 2 recap email.

## Output 4: Day-3 Check-In

Claude Code cannot schedule future sends natively. To send this check-in on day 3, create a Google Calendar reminder event titled "Send day-3 check-in to [Client]" set for 3 days from today, with this draft in the notes field. Perry reviews and sends manually.

Draft:

Subject: Quick check-in — [Client] Claude Code

```
Hi [Participant],

Just checking in — how has Claude Code been treating you since our session?

Any questions, issues, or things you want to explore? Happy to help over email or schedule a quick call.

Perry Bailes
Support Forge LLC
```
