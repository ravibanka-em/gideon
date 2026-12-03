# Installing Gideon, step by step

About 30–45 minutes in total, most of it answering Gideon's setup questions. Do it on a **computer**, in a
browser: some buttons below don't exist in the phone apps. Labels may differ slightly as GitHub and Claude
update their pages.

**You need:**
- a GitHub account (free is fine);
- a Claude account whose plan includes **Claude Code on the web**. For scheduled runs you also need
  **routines** (check your plan page at claude.ai → Settings → Billing). Without routines Gideon still works:
  you open a session when you need it.

---

## Part A: make your own private copy on GitHub (about 3 minutes)

1. Go to **github.com** and sign in. Check the avatar in the top-right corner: it should be the account you
   want Gideon to live in.
2. Open the Gideon starter page: **https://github.com/ravibanka-em/gideon**
3. Near the top right of the page, next to the green **Code** button, click the green **Use this template**
   button, then **Create a new repository**.
   - The button only exists on this page (not on your profile, dashboard or the "New repository" page).
4. Fill in the form:
   - **Owner:** your account.
   - **Repository name:** e.g. `gideon` (or the name you'll give your assistant).
   - **Include all branches:** leave it unticked.
   - Choose **Private**. Your copy will hold your memory, so keep it private.
5. Click **Create repository**. You're now on your own copy: `github.com/<your-username>/gideon`.

**Can't see "Use this template"?**
- You're on the phone app, or not signed in: use a computer browser and sign in.
- **Fallback that always works:**
  1. Go to **github.com/new/import**.
  2. In "Your old repository's clone URL", paste `https://github.com/ravibanka-em/gideon`.
  3. Choose your account as owner, give it a name, select **Private**, and click **Begin import**.
- Don't use **Fork**: a fork of a public repository can't be made private.

---

## Part B: connect Claude to your copy (about 3 minutes)

6. Go to **claude.ai** and sign in. Open **claude.ai/code**.
7. If you haven't connected GitHub before, click **Connect GitHub** (or the repository picker → **Add
   repositories / Configure GitHub**). This opens GitHub to install the **Claude** GitHub app.
8. On GitHub's screen:
   - choose your account;
   - choose **Only select repositories** and pick **your copy** (e.g. `gideon`);
   - click **Install** (or **Save** if the app was already installed).
9. Back in claude.ai/code, open the repository picker: your copy should now be listed. If not, refresh the page.

---

## Part C: connect the tools you want Gideon to use (optional, about 2 minutes each)

10. In claude.ai: **Settings → Connectors** (or **Customize → Connectors**).
11. Connect the accounts you want Gideon to use, e.g. your email, calendar, notes or tasks app, or a chat app.
    Connect only accounts that are yours.
12. You can skip this completely: Gideon works with just its memory files, and you can add tools later. Setup
    asks which ones to use.

---

## Part D: let Gideon set itself up (about 20–30 minutes)

13. In **claude.ai/code**, start a **new session**: pick **your copy** in the repository picker and the
    default environment, then open the session.
14. Type: **set me up**
15. Gideon asks one question at a time:
    - **11 required questions first:** its name and purpose, about you, its jobs, who can instruct it, where it
      keeps memory (★ files in your repo), which connections to use, how you talk, when it runs, what it must
      always ask you first, **your token plan**, and anything else it needs;
    - **then up to 30 choices**, each with options and a ★ recommended answer: style, noise level, calls,
      days off, sub-agents, dry run, trial, self-updates and nine choices about token use.
    Reply with a number, ✅ for the recommended answer, your own words, "skip" (choices only) or "use your
    defaults for the rest" (choices only). Say "pause setup" to stop and continue later in a new session.
16. Gideon writes **your blueprint** (`docs/my-blueprint.md`) and shows you a summary, with every assumed
    answer marked. Ask for changes, then say **set yourself up**.
17. Gideon fills in its config and memory, writes your routine prompts into `docs/routines/`, commits to your
    repo, and sends you the steps for Part E. Until you say **go live**, every run is a dry run: it reads and
    proposes but sends nothing.

---

## Part E: create the scheduled routines (about 5 minutes; skip if you chose "on demand only")

18. Go to **claude.ai/code/routines** and click **New routine**. Do this once for each routine in your
    blueprint (e.g. "Gideon run", "Gideon weekly digest").
19. For each, copy from the matching file in `docs/routines/` (Gideon also sends them to you):
    - **Name** and **Prompt** (paste exactly);
    - **Repository:** your copy;
    - **Schedule** and **time zone**;
    - **Model** (as chosen in your token plan);
    - **Connectors:** tick only the ones listed for that routine; untick everything else.
20. Save. When all are created, tell Gideon **routines done** in your session.
21. Gideon checks what it can see and asks you to press **Run now** once on each routine (these are dry runs).
    It reads the results and fixes anything wrong.
22. If you chose a dry run on last week's data, Gideon shows you what it would have done. When you're happy,
    say **go live**.

---

## Part F: start using it

23. **Talking to Gideon:** in the channel you chose. With the default (the Claude app), open a session on your
    copy at claude.ai/code and type; scheduled runs post their summary in their own session and send you a
    push notification.
24. **From day one it learns:** say "from now on…" for new duties or preferences; it turns your edits into
    proposed rules, and repeated tasks into playbooks.
25. **Each week** the digest shows what it learned, your token use against your plan, and suggestions to
    approve.
26. **Useful phrases:** "pause" · "change my settings" · "dry run" · "build an agent for …" · "merge it" ·
    "update yourself".

---

## Troubleshooting

| Problem | Fix |
|---|---|
| My copy isn't in the repository picker | Part B, step 8: add the repository to the Claude GitHub app, then refresh |
| Gideon can't save its memory (push refused) | Make sure the Claude GitHub app has access to your copy (step 8) |
| A routine runs but can't use a tool | Tick that connector on the routine (Part E, step 19), then press Run now |
| I want fewer runs or a lower budget | Say "change my settings" → token plan |
| A run says it couldn't save memory | It saved to the `memory-pending` branch; fix the GitHub app access (step 8) and the next run merges it |
| I want to start over | Say "change my settings" for specific answers, or create a fresh copy (Part A) |
