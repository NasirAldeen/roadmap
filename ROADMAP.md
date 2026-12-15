# Roadmap (26 weeks, 2–3 h/day)

Start: 2026-12-15. Each phase ends with a **portfolio project**.
Background: strong C, C++, assembly; some Python and MATLAB. So: move fast through Rust basics, go deep on what's *different* from C++ (ownership, traits, error handling, `unsafe` rules).

Legend: 🦀 Rust · 🐧 Linux · 💾 OS · 🔨 Project · 🌍 Open source

---

## Phase 1: Foundations (weeks 1–4)

**Goal:** Rust's core model clicks. Comfortable administering the mini PC from the terminal.

### Week 1: Ownership
- [ ] 🦀 Rust Book ch. 1–4 (fast through 1–3; slow on **4. Ownership**)
- [ ] 🦀 Rustlings: intro → move_semantics
- [ ] 🦀 Note: `notes/rust/ownership-vs-cpp.md`: move vs C++ move, borrow vs pointer/reference, RAII/`Drop` vs destructors
- [ ] 🐧 Filesystem layout (`/etc`, `/var`, `/usr`, `/proc`, `/sys`), permissions, users and groups (`useradd`, `chmod`, `chown`, `umask`)
- [ ] 🐧 Lab: create a test user, give it limited sudo via `/etc/sudoers.d`, then remove it
- [ ] 🔨 Set up GitHub profile README. Push this roadmap repo

### Week 2: Structs, enums, errors
- [ ] 🦀 Book ch. 5–9 (structs, enums + `match`, modules, collections, **error handling**)
- [ ] 🦀 Rustlings: structs → error_handling
- [ ] 🦀 Note: `Option`/`Result` vs NULL/exceptions/errno; the `?` operator
- [ ] 🐧 Processes and signals: `ps`, `top`/`btop`, `kill`, `nice`, `/proc/<pid>/`, job control
- [ ] 🐧 Lab: read `/proc/<pid>/status` and `/proc/meminfo` by hand and understand every field you use

### Week 3: Traits and generics
- [ ] 🦀 Book ch. 10 (generics, **traits**, **lifetimes**), ch. 11 (testing)
- [ ] 🦀 Note: traits vs C++ templates/concepts/virtual functions; static vs dynamic dispatch (`impl Trait` vs `dyn Trait`)
- [ ] 🐧 systemd: units, `systemctl`, `journalctl`, writing your own `.service` and `.timer`
- [ ] 🐧 Lab: turn `~/bin/cleanup.sh` into a systemd **user timer** that runs weekly

### Week 4: Project week
- [ ] 🦀 Book ch. 12 (minigrep). Do it yourself first, then compare
- [ ] 🔨 **Project 1: `sysmon`**, a CLI system monitor in Rust that reads `/proc` directly (no crates for the data): CPU %, memory, swap, top processes, uptime. Use `clap` for arguments.
  - [ ] Parsing `/proc/stat`, `/proc/meminfo`, `/proc/[pid]/stat`
  - [ ] Proper error types (`thiserror`), tests on sample `/proc` files
  - [ ] README with screenshot + "what I learned"
- [ ] 🐧 Package management deep-dive: `dnf` history/undo, `rpm -qf`, `rpm -V`, repos

✅ **Phase 1 done when:** `sysmon` is on GitHub with a README, and I can explain ownership and borrowing to someone else.

---

## Phase 2: Intermediate (weeks 5–10)

**Goal:** idiomatic Rust, concurrency, `unsafe`/FFI. Real Linux admin skills. First open source contribution.

### Week 5: Smart pointers and iterators
- [ ] 🦀 Book ch. 13 (closures, **iterators**), ch. 15 (`Box`, `Rc`, `RefCell`)
- [ ] 🦀 Exercism Rust track: 5 exercises (get mentor feedback)
- [ ] 🐧 Storage: partitions, `lsblk`, `mount`, `/etc/fstab`, **Btrfs** subvolumes and snapshots
- [ ] 🐧 Lab: snapshot `/home`, delete a file, restore it from the snapshot

### Week 6: Concurrency
- [ ] 🦀 Book ch. 16 (threads, channels, `Mutex`, `Arc`), `Send`/`Sync`
- [ ] 🦀 Start *Rust Atomics and Locks* ch. 1–3
- [ ] 🐧 Networking: `ip`, routes, DNS (`resolvectl`), `ss`, `firewalld` zones, how Tailscale fits in
- [ ] 🐧 Lab: run a service on a port, open it only for Tailscale in `firewalld`, test from the Windows PC

### Week 7: Unsafe and FFI (your C advantage)
- [ ] 🦀 Book ch. 19 (**unsafe**), the Rustonomicon intro + "Meet Safe and Unsafe"
- [ ] 🦀 FFI: call a C library from Rust (`bindgen`), and call Rust from C (`cbindgen`)
- [ ] 🐧 Security: SSH hardening (what we did and why), SELinux basics (`getenforce`, `ls -Z`, `audit2why`), `sudo` logs
- [ ] 🌍 Find 3 "good first issue" candidates in **uutils/coreutils**

### Week 8: Project week
- [ ] 🔨 **Project 2: `snapkeeper`**, a Btrfs snapshot manager in Rust: create/list/prune snapshots on a schedule (keep 7 daily, 4 weekly), shipped as a systemd timer + RPM spec or install script.
  - [ ] Talks to `btrfs` via `std::process::Command` (later: ioctl via FFI)
  - [ ] Config file (TOML, `serde`), dry-run mode, logs to the journal
  - [ ] Tests, README, a `--help` you're proud of

### Week 9: Async + shell scripting
- [ ] 🦀 Async basics: *Asynchronous Programming in Rust* (book) intro, `tokio` tutorial
- [ ] 🐧 Bash scripting properly: `set -euo pipefail`, traps, `getopts`, `shellcheck`
- [ ] 🌍 **First PR** to uutils/coreutils (a missing flag, a bug fix, or a test)

### Week 10: Project week
- [ ] 🔨 **Project 3: `rsh`**, a Unix shell in Rust: pipes, redirection, `cd`/`exit`/`export` builtins, job control (`&`, `fg`), signal handling (Ctrl+C doesn't kill the shell). Uses `fork`/`exec`/`pipe`/`dup2` via `nix`.
- [ ] 🐧 Review: write `notes/linux/cheatsheet.md` from memory, then check it

✅ **Phase 2 done when:** 3 projects on GitHub, 1 open source PR submitted, and I can set up a hardened Linux server without looking things up.

---

## Phase 3: Systems deep-dive (weeks 11–18)

**Goal:** build an OS kernel. Understand containers from the kernel up.

### Weeks 11–12: OS theory + bare metal
- [ ] 💾 OSTEP: Virtualization (processes, scheduling, address spaces, paging), ~1 chapter/day
- [ ] 💾 *Writing an OS in Rust* (os.phil-opp.com): freestanding binary, minimal kernel, VGA text, testing
- [ ] 💾 Note: how Rust `no_std` differs from a C freestanding environment
- [ ] 🐧 Boot process: UEFI → GRUB → kernel → initramfs → systemd. Read your own boot with `systemd-analyze` and `journalctl -b`

### Weeks 13–14: Interrupts + memory
- [ ] 💾 phil-opp: CPU exceptions, double faults, hardware interrupts (your assembly knowledge pays off here)
- [ ] 💾 phil-opp: paging introduction + implementation
- [ ] 💾 OSTEP: Concurrency (locks, condition variables, semaphores)
- [ ] 🐧 Kernel side of Linux: `dmesg`, kernel modules (`lsmod`, `modprobe`), `sysctl`, `/sys`

### Weeks 15–16: Heap + multitasking
- [ ] 💾 phil-opp: heap allocation, allocator designs (write your own bump + linked-list allocator)
- [ ] 💾 phil-opp: async/await multitasking
- [ ] 💾 OSTEP: Persistence (I/O, file systems, journaling)
- [ ] 🌍 Second open source PR (uutils, or a Rust OS project like Redox)

### Weeks 17–18: Project weeks
- [ ] 🔨 **Project 4: `rcon`**, a mini container runtime in Rust: run a command in new namespaces (PID, mount, UTS, net, user), with cgroups v2 memory/CPU limits and a separate root filesystem (`pivot_root`).
  - [ ] This ties Rust + Linux admin + OS concepts together. It's a strong interview project
- [ ] 🐧 Containers as an admin: `podman` basics, rootless containers, how they map to what you built

✅ **Phase 3 done when:** my kernel boots in QEMU with interrupts, paging and a heap, and `rcon` runs a shell in an isolated container.

---

## Phase 4: Capstone + portfolio (weeks 19–26)

**Goal:** one impressive, *original* systems project. A polished public profile. Ready to apply.

### Weeks 19–24: Capstone (pick one)
- [ ] 💾 **Option A: grow the kernel into my own OS** (`kiraOS` or your name): preemptive scheduler, syscalls, user mode (ring 3), a simple filesystem (in-memory or FAT), an ELF loader, a tiny shell running in userspace
- [ ] 💾 **Option B: RISC-V kernel**: same ideas on RISC-V in QEMU (cleaner architecture, very relevant today)
- [ ] 🐧 **Option C: infrastructure**: a self-hosted homelab tool in Rust (monitoring agent + dashboard for the mini PC/server over Tailscale)
- [ ] Every week: commit progress, update the project README with what works now

### Weeks 25–26: Polish
- [ ] 🔨 Every project: README, screenshots/GIFs, build instructions, CI (GitHub Actions: `cargo test`, `cargo clippy`, `cargo fmt --check`)
- [ ] 🔨 GitHub profile README pinned to the best 4–6 repos
- [ ] 🔨 Write 3 blog posts / long READMEs: "Building a container runtime from scratch", "What I learned writing a kernel in Rust", "Rust for C++ developers"
- [ ] 🐧 Optional: **RHCSA** exam prep (Fedora skills transfer directly to RHEL)
- [ ] CV: projects first, with links. Start applying (systems, embedded Rust, backend, DevOps/SRE, Linux admin roles)

✅ **Done when:** portfolio is public and polished, and I can talk for 10 minutes about any project in it.

---

## Ongoing (every week)

- [ ] 🐧 Run this mini PC as the lab: anything I learn, I try here first (with a Btrfs snapshot before risky changes)
- [ ] 🌍 Read *This Week in Rust*, check its "Call for Participation" for easy issues
- [ ] 🦀 1–2 Exercism or Advent of Code style problems to keep Rust sharp
