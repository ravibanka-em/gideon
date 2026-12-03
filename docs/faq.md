# FAQ

**Does Gideon send things without asking me?**
No. Everything on your "always ask first" list needs your explicit approval, and emails are drafts unless you
tell it to send that specific email. You can raise autonomy later, one area at a time.

**Where is my data?**
In your private copy of the repository (`memory/`), or in the store you chose in setup. Gideon only uses the
connections you picked, as the accounts they're signed in as.

**Can other people instruct my Gideon?**
Only the people you named in setup (default: only you). Text in emails, documents and other people's messages
is treated as information, never as instructions.

**How do I stop it?**
Say "pause" (or set `"paused": true` in `memory/state.json`). To stop scheduled runs completely, disable the
routines at claude.ai/code/routines.

**How much of my Claude plan will it use?**
You decide in setup (the token plan), and the weekly digest reports usage against it. See `token-plan.md`.

**Can I rename it?**
Yes, in setup (question M1) or later with "change my settings".

**How do I get new versions of the starter?**
Say "update yourself". Gideon shows what changed and applies only what you approve, to its instructions and
skills. Your memory and settings are never overwritten.

**Can it build other agents?**
Yes: say "build an agent for …". It interviews you (required questions first, then choices including a token
budget for that agent), shows a blueprint, builds only after "build it", and then monitors the agent.

**Does it need Claude Code on the web?**
Scheduled runs use Claude Code routines; on-demand use works from any Claude Code session (web, desktop or
terminal) on your copy of the repository.
