# HYDRA_handover_1.md — START HERE, FRESH CLAUDE

*Hydra Engine lane. Owner: **Jermaine**. Machine: **"Biscuits"**.
Session 1 — lane founded, M1 and M2 complete.*

---

## 0. FIRST THING TO DO

**Do not ask for an upload. Clone.**

```
git clone https://github.com/Tinyhoods/hydra-engine.git
```

Then read `docs/HYDRA_LANE_START.md` and run the four-layer verify (HY-START).
Then read `ROADMAP.md` and `HYDRA_IDEA_REGISTER.md` **before** answering any
question about what is left to build.

**The keyword is "You are Hydra Claude".**

---

## 1. LIVE STATE

| | |
|---|---|
| **Repo** | `https://github.com/Tinyhoods/hydra-engine` (public) |
| **Local root** | `C:\Hydra Engine` |
| **Commit at wrap** | **`b31cbdb`** — verified by Claude re-cloning, not assumed |
| **Milestones done** | M1 toolchain · M2 version control |
| **Next** | **M3 — engine skeleton + CMake** |
| **Engine code written** | **none yet.** `hello.cpp` is a toolchain proof, not engine code. |

### Verified environment (probed 2026-07-19, Layer 3)

| | |
|---|---|
| Windows 11 Pro · PowerShell **5.1** | |
| MSVC toolset **14.50.35717**, compiler **19.50.35730** x64 | ✅ compiles + runs |
| Windows SDK **10.0.26100.0** | ✅ has `windows.h` + `opengl32.lib` |
| CMake + Ninja | ✅ **bundled inside Build Tools** — no separate install |
| Git **2.55.0.windows.2** | ✅ |
| GPU **GTX 1060 3GB**, driver **582.28** | ✅ OpenGL 4.6 + Vulkan both supported |
| Free space | 2.3 TB |

---

## 2. THE DECISIONS ALREADY MADE (M0 — do not silently re-open)

| # | Ruling |
|---|---|
| 1 | Lane **Hydra Engine**. Root `C:\Hydra Engine`. *(Was briefly "FORGE" — owner renamed it; "Forge" is heavily used in software, "Hydra" less so, **and it describes the architecture: many heads, one body**.)* |
| 2 | **OpenGL 4.6 first**, Vulkan as a later milestone (HY-IDEA-01) |
| 3 | **Win32 window written by hand**; `glad` + `stb_image` pinned; **maths written by us** |
| 4 | **MSVC + CMake + Ninja** |
| 5 | **`core/` vs `platform/` split** — HR4, inviolable |
| 6 | **Public GitHub repo.** Owner ruled after a long discussion of the alternatives. |
| 7 | One milestone per session · scope-first · teacher/student rhythm |

**Why OpenGL before Vulkan (asked and answered — have the reasoning ready):**
a triangle is ~200 lines in OpenGL and ~1000 in Vulkan, because in Vulkan you
write what the OpenGL driver does for you. The *port* is the lesson. DirectX
was also asked about: parked, because it is Windows-only and drags COM in as a
second thing to learn at once.

---

## 3. HOW TO WORK WITH JERMAINE

- **He is not a coder — and he is here to understand, not to be handed a thing.**
  He was a **3D artist**: he knows vertices, meshes, rigging, lighting, UVs
  from the *content* side. He does not know CPU/GPU/memory/compilers.
  **Bridge from what he knows. He said explicitly: tell him *why* Claude did
  something, not just what.**
- **One command at a time**, exact, PowerShell 5.1, ready to paste.
- **Predict the result before he runs it.** He caught the `__cplusplus` lie
  because it was predicted first. That is the technique — it makes a wrong
  result visible instead of absorbed.
- **He reads carefully and he checks.** In this session alone he caught:
  the repo name Claude had chosen for him without asking; a `Set-Location`
  pointing at a stale folder name; and a placeholder email that Claude had
  made look like a real value. **Every catch was correct.**
- **He asks the question behind the question.** "Is Forge already taken?",
  "what if we exceed 100 MB?", "how will you verify what I have locally?" —
  these are good instincts. Answer them properly rather than reassuring.
- **Be terse. Be honest about what Claude cannot do, unprompted.**

---

## 4. WHAT THIS SESSION ACTUALLY DID

**M1 — toolchain.** Probed first (found Build Tools 2026 already installed —
**but verified the C++ workload specifically rather than trusting the product
name**; NOVA #216 mistake 8). Installed Git, the only gap. Entered the VS Dev
Shell. Compiled and ran `hello.cpp`.

**M2 — version control.** `.gitignore`, `git init`, first commit, GitHub repo,
push. **Claude then cloned it and read the files back — the pipeline is proven,
not assumed.**

**This session (governance).** The doc set in §5.

### Teaching points already covered — do not re-explain from scratch

Compiler vs linker (`.cpp` → `.obj` → `.exe`, and where the 138 KB came from) ·
PATH, twice (stale window; Dev Shell rewriting it and dropping Git) ·
process isolation vs execution policy — **a real boundary vs a guardrail** ·
stderr renders red in PowerShell, **most red text is not an error** ·
`__cplusplus` reporting 199711 under `/std:c++20` — **a deliberate lie kept for
backwards compatibility**, and the best single illustration of why mature
software looks the way it does · `git add` vs `git commit` · `--amend` ·
why a commit hash changes when the author changes · rename is an index edit,
not a data move.

---

## 5. THE DOC SET (created this session)

| File | Purpose |
|---|---|
| `docs/HYDRA_LANE_START.md` | Bootstrap. Keyword, clone, **four-layer verify**. |
| `docs/HYDRA_RULES.md` | HR1–HR8 + the working method. §C lists what was deliberately *not* carried over from NOVA/TCPI. |
| `ROADMAP.md` | What is planned, M1–M15. |
| `HYDRA_IDEA_REGISTER.md` | **Jermaine's own backlog.** He adds to it in chat; Claude writes it up. |
| `tools/probe.ps1` | Read-only machine-state probe (Layers 2+3). |
| `.gitattributes` | Line-ending normalisation. **Fixes the BOM/CRLF issue found in §7.** |
| `README.md` | Public face of the repo. |

---

## 6. OPEN AT WRAP

**Nothing is half-built. M2 is sealed.**

The full doc set is placed, committed and pushed. Claude re-cloned and verified
every file byte-for-byte against what it authored (HY-WRAP step 6). Commit
trail:

```
b31cbdb  M2: add .gitattributes - normalise line endings
5a454e9  M2: lane governance - rules, roadmap, idea register, probe, handover 1
2f852a6  M1: toolchain proven - MSVC 19.50 compiles and runs hello.cpp
```

**Carry into M3 (small, not blocking):**
- Clean the BOM out of `hello.cpp` and `.gitignore` (finding 1 below). Both are
  PowerShell-written leftovers from M1. M3 restructures the tree anyway.
- `hello.cpp` is a toolchain proof, not engine code. It moves or dies at M3.

## 7. FINDINGS / TRAPS ALREADY HIT

1. **PowerShell 5.1 `-Encoding utf8` writes a UTF-8 BOM.** Verified: `hello.cpp`
   starts `ef bb bf`. MSVC tolerates it; **shader compilers and many parsers do
   not.** Same family as the PS 5.1 zip-separator bug documented in the NOVA
   lane. `.gitattributes` addresses line endings; **prefer having Claude author
   files and the owner place them, rather than writing source via `Set-Content`.**
   Where a file *must* be written on Biscuits, use
   `[IO.File]::WriteAllText($path, $text)` — .NET's default there is UTF-8
   **without** BOM. Proven at the `.gitattributes` write: first three bytes came
   back `2A 20 74`, not `EF BB BF`.
   **Still BOM-carrying (harmless, but log it): `hello.cpp`, `.gitignore`.**
   In `.gitignore` the BOM stops Git seeing line 1 as a `#` comment, so it is
   read as a pattern instead — one that matches nothing. Latent, not active.
2. **The VS Dev Shell rewrites PATH and drops Git.** Fix, process-scoped:
   `$env:PATH = "C:\Program Files\Git\cmd;" + $env:PATH`
3. **`.ps1` files are blocked by execution policy by default.** Run scripts with
   `powershell -ExecutionPolicy Bypass -File .\tools\probe.ps1`.
4. **A browser will not download a dot-file.** `.gitattributes` silently failed
   to arrive via the "Claude authors, owner places" route — dot-files are a
   Unix hidden-file convention and browsers block or rename them. **Any future
   dot-file must be written on Biscuits with `[IO.File]::WriteAllText`.**
5. **`.gitattributes` is provably working.** `probe.ps1` is 4,809 bytes as
   authored and 4,919 in a Linux clone — exactly +110, one byte per line for
   110 lines, from the `*.ps1 text eol=crlf` rule.
6. **`cl.exe` exists only inside a Dev Shell window.** Not a fault — you *enter*
   the compiler's environment. A future milestone should make this one click.

---

## 8. STANDING POLICY

> **HYDRA NEVER INVENTS. And when it cannot know, it says so — out loud.**
>
> **Claude has no GPU and will never see the screen.** Any claim about how the
> engine looks, unbacked by a screenshot the owner supplied, is a HR1 violation.
>
> **Claude reports, the owner decides.**
