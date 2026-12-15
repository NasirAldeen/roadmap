# Resources

Free unless marked 💰. ⭐ = the main one for that track.

## 🦀 Rust

| Resource | Use it for |
|---|---|
| ⭐ *The Rust Programming Language* ("the Book"), doc.rust-lang.org/book | Main path, phases 1–2 |
| ⭐ Rustlings (`cargo install rustlings`, then `rustlings init`) | Small exercises alongside the Book |
| *Rust by Example*, doc.rust-lang.org/rust-by-example | Quick lookups by example |
| Exercism Rust track, exercism.org/tracks/rust | Exercises with **human mentor feedback** |
| *Rust Atomics and Locks* (Mara Bos), marabos.nl/atomics | Concurrency, from the hardware up. Great with your asm background |
| *The Rustonomicon*, doc.rust-lang.org/nomicon | `unsafe`, FFI, memory layout |
| 💰 *Rust for Rustaceans* (Jon Gjengset) | After phase 2: idiomatic, advanced Rust |
| Jon Gjengset's "Crust of Rust" videos (YouTube) | Deep dives on one topic each |
| `std` docs, `cargo doc --open` | Read docs offline, including your dependencies |

## 🐧 Linux administration

| Resource | Use it for |
|---|---|
| ⭐ *The Linux Command Line* (William Shotts), linuxcommand.org | Shell and tools, phase 1 |
| ⭐ **This mini PC**, plus `man` pages and the Arch Wiki (wiki.archlinux.org: best Linux docs, applies to Fedora too) | Labs every week |
| 💰 *How Linux Works* (Brian Ward) | How the pieces fit together: boot, devices, networking |
| Fedora docs, docs.fedoraproject.org | Fedora-specific admin |
| Red Hat RHCSA exam objectives (search "EX200 objectives") | A checklist of real admin skills, even without taking the exam |
| `man systemd.service`, `man systemd.timer`, `man 5 sshd_config` | Primary sources |

## 💾 Operating systems

| Resource | Use it for |
|---|---|
| ⭐ *Operating Systems: Three Easy Pieces* (OSTEP), pages.cs.wisc.edu/~remzi/OSTEP | Theory: virtualization, concurrency, persistence |
| ⭐ *Writing an OS in Rust* (Philipp Oppermann), os.phil-opp.com | Building the kernel, phase 3 |
| OSDev Wiki, wiki.osdev.org | Hardware details: GDT, IDT, paging, PIC/APIC |
| MIT 6.1810 (xv6), pdos.csail.mit.edu/6.1810 | A complete small Unix kernel (in C) to read and compare |
| Intel SDM Vol. 3 | The final word on x86_64 system programming |
| "Containers from scratch" (Liz Rice talk) | Before building `rcon` |
| `man 7 namespaces`, `man 7 cgroups` | Container primitives |

## 🌍 Open source

| Resource | Use it for |
|---|---|
| uutils/coreutils (github.com/uutils/coreutils) | GNU coreutils rewritten in Rust. Lots of small, well-defined issues |
| *This Week in Rust*, this-week-in-rust.org | "Call for Participation" section lists beginner-friendly issues |
| Redox OS (gitlab.redox-os.org) | A full OS in Rust, for after phase 3 |
| rust-lang/rust "E-easy" label | Contributing to the compiler/std itself (later) |
