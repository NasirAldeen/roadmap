# Routine

## The rule: learn, don't vibe code

AI (Claude) is my **tutor and reviewer**, not the author of my learning projects.

| ✅ OK | ❌ Not OK (for learning projects) |
|---|---|
| "Explain why the borrow checker rejects this" | "Write this function for me" |
| "Give me a hint, not the answer" | Pasting AI code I can't explain line by line |
| "Review my code: what's not idiomatic?" | Skipping the error and asking for a fix right away |
| "Quiz me on what I learned today" | Copying a solution to an exercise |
| Generating boilerplate for things I already know (CI files, configs) | |

**Test:** if I couldn't rewrite it from memory tomorrow, I didn't learn it.
When I'm stuck: struggle for 20 minutes first, then ask for a *hint*.

## Daily (2–3 hours)

| Time | Block | What |
|---|---|---|
| 10 min | **Warm-up** | Run `coach`: shows this week's open checkboxes, today's tracks, what you said was next, and your streak |
| 75–90 min | **Main track** | Deep work on today's track (see weekly rhythm). Phone away |
| 30–45 min | **Second track** | Lighter work: Linux lab exercise, reading, or exercises |
| 15 min | **Log + commit** | Tick finished boxes in ROADMAP.md, then `coach log` (asks 4 questions, commits + pushes) |

**Minimum day** (busy or tired): 20 minutes of anything plus a log entry. Keep the chain going.

## Weekly rhythm

| Day | Main track | Second track |
|---|---|---|
| Mon | 🦀 Rust (reading + exercises) | 🐧 Linux lab |
| Tue | 🦀 Rust → apply to the current project | 💾 OS reading |
| Wed | 🐧 Linux (topic of the week) | 🦀 Rust exercises |
| Thu | 💾 OS dev (from phase 3; before that, Rust) | 🐧 Linux lab |
| Fri | 🔨 **Project day**: build the portfolio project | — |
| Sat | 🔨 Project, or 🌍 open source (from phase 2) | Write a short blog post / note (optional) |
| Sun | **Rest.** 10-minute weekly review only (below) | — |

## Weekly review (Sunday, 10 min)

Run `coach review`. It shows the days logged this week and saves your answers to:
1. What did I finish this week?
2. What was hardest, and do I understand it now?
3. What's next week's goal?

## The daily log

File: `log/YYYY-MM.md`, newest entry at the bottom. Run `coach log` to write today's entry.

```
## 2026-12-15 (Tue)
**Did:** Rust Book ch. 4 (ownership). Set up the roadmap repo.
**Learned:** A move is a shallow copy plus invalidating the source, unlike C++ where the source is left valid-but-unspecified.
**Stuck on:** Why `String` isn't `Copy` but `&str` is.
**Next:** Ch. 5 structs, Rustlings move_semantics.
```

`coach log` offers to commit right after. The local AI (Ollama) drafts the commit message; you accept, edit or cancel.

## Commit habits (for all projects)

- Commit small and often, with messages that say **why**: `fix: handle EINTR in read loop`, not `update`.
- One logical change per commit.
- Every project gets a README: what it is, how to build it, what I learned.
- Prefixes: `feat:`, `fix:`, `docs:`, `refactor:`, `test:`, `log:`.

## The `coach` command

| Command | What it does | Uses AI? |
|---|---|---|
| `coach` | Today's plan: week + phase, open checkboxes, today's tracks, your last "Next:", streak | No |
| `coach log` | Asks Did / Learned / Stuck on / Next, writes the entry, offers to commit | No |
| `coach commit` | Stages everything, local AI drafts a commit message, you accept/edit/cancel, then push | Yes (local) |
| `coach guide` | Chat with a local AI tutor that reads today's plan, your recent log and the notes in `~/company/coach/`; `/bye` to leave | Yes (local) |
| `coach quiz` | 3 questions from your recent log and notes, you answer, AI gives feedback | Yes (local) |
| `coach review` | Sunday review: days logged this week + 3 questions, saved to the log | No |
| `coach new NAME [--lib]` | Starts a Rust project in `~/dev/NAME`: cargo, README template, CI (fmt + clippy + test), MIT license, tutor CLAUDE.md, first commit, optional public GitHub repo, PORTFOLIO.md row | No |
| `coach remind` | Desktop notification if today isn't logged yet; also warns if the last backup is 3+ days old. Runs by itself at **00:00** (systemd user timer `coach-remind.timer`) | No |

**The day ends at 4 AM, not midnight.** Work you log at 1 AM counts toward the evening before, so a late session doesn't break the streak. Change it with `COACH_DAY_START=5 coach`.

Model: `llama3.2:3b` by default (fast). Use another one for a single run: `COACH_MODEL=qwen3:4b coach quiz`.
The local model **can be wrong**, especially when grading quiz answers. Treat it as a prompt to think, not as truth.
