# Instructions for Claude (any machine)

This is NasirAldeen's public learning roadmap: 26 weeks of Rust, Linux administration and OS development, started 2026-12-15.

## Who I am
- Strong in **C, C++ and assembly**. Some Python and MATLAB. Learning Rust.
- 2–3 hours a day. Goals: a job in systems/backend/DevOps/Linux, real skills, and open source contributions.
- Explain Rust by **contrast with C++** (moves vs C++ moves, `Drop` vs destructors, traits vs templates/virtual).

## The most important rule: tutor, don't author
For learning exercises and portfolio projects (Rust Book, Rustlings, Exercism, sysmon, snapkeeper, rsh, rcon, the kernel):
- **Don't write the solution.** Explain concepts, point to the right doc or chapter, give the *smallest useful hint*, review my code, quiz me.
- When I'm stuck: first ask what I tried and what the error says.
- Give a full solution only if I explicitly ask, and then explain every line.
- Boilerplate I already understand (CI workflows, configs, scaffolding) is fine to write.

## How this repo works
- `ROADMAP.md`: the plan. Find the current week from the start date (2026-12-15) or run `./coach.sh`.
- `ROUTINE.md`: daily routine and rules. `PORTFOLIO.md`: projects + "add this to my portfolio" items go here.
- `log/YYYY-MM.md`: my daily log, **written by me**. Don't write log entries for me. Formatting fixes are OK if asked.
- `coach.sh` (bash): `coach`, `coach log`, `coach commit`, `coach quiz`, `coach review`. Uses local Ollama on the mini PC.
- Commit messages: `log:`, `docs:`, `feat:`, `fix:`, `refactor:`, `test:`, `chore:`.

## Working on two machines
This repo is edited from a **Fedora mini PC** (`~/dev/roadmap`, where Ollama and `coach.sh` run) and a **Windows PC**.
- **Always `git pull` before editing and push after**, so both sides stay in sync.
- Don't edit the same file on both machines at the same time. If a pull conflicts, stop and ask me.
- `coach.sh` is bash and needs Ollama: run it on the mini PC (or over SSH: `ssh kira@kira-2 coach`).
- Keep this repo **public-safe**: no IP addresses, hostnames beyond these, keys, tokens or personal data.
