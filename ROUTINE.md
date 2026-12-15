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
| 10 min | **Warm-up** | Read yesterday's log entry. Pick today's 1–2 checkboxes from the roadmap |
| 75–90 min | **Main track** | Deep work on today's track (see weekly rhythm). Phone away |
| 30–45 min | **Second track** | Lighter work: Linux lab exercise, reading, or exercises |
| 15 min | **Log + commit** | Write today's log entry, tick the roadmap, commit and push |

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

At the bottom of the month's log, answer:
1. What did I finish this week?
2. What was hardest, and do I understand it now?
3. What's next week's goal?

## The daily log

File: `log/YYYY-MM.md`, newest entry at the bottom. Run `./log.sh` to add today's entry template.

```
## 2026-12-15 (Tue)
**Did:** Rust Book ch. 4 (ownership). Set up the roadmap repo.
**Learned:** A move is a shallow copy plus invalidating the source, unlike C++ where the source is left valid-but-unspecified.
**Stuck on:** Why `String` isn't `Copy` but `&str` is.
**Next:** Ch. 5 structs, Rustlings move_semantics.
```

Then:
```
git add -A && git commit -m "log: 2026-12-15" && git push
```

## Commit habits (for all projects)

- Commit small and often, with messages that say **why**: `fix: handle EINTR in read loop`, not `update`.
- One logical change per commit.
- Every project gets a README: what it is, how to build it, what I learned.
- Prefixes: `feat:`, `fix:`, `docs:`, `refactor:`, `test:`, `log:`.
