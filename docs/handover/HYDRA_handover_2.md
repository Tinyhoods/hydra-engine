# HYDRA_handover_2.md — THE RE-SCOPE

*Hydra lane. Owner: **Jermaine**. Machine: **"Biscuits"**.
Carries #1 forward. **Read #1 first — it holds the environment and the working
method. This one holds what the project now IS.***

---

## 0. THE HEADLINE

> ### This is no longer a game engine. It is a **vehicle dynamics simulator**.

Owner ruled `defaults` on the re-scope after a long conversation about physics.
**His words: not for gaming, not for production — curiosity.** He wants to see
a real vehicle simulated on screen: a wheel spinning from 0 to 120, a body
rolling in a corner, weight moving between four contact patches, and to
understand every line that makes it happen.

**Do not quietly drift this back toward "game engine".** The repo is still
called `hydra-engine` and that is fine — it is still an engine. It simulates
instead of entertains.

---

## 1. WHY THIS IS A BETTER PROJECT (the reasoning, so it is not re-litigated)

**1. It inverts the verification problem.** Handover #1's central constraint was
that Claude has no GPU and can therefore never verify the renderer. **A
simulator's core is pure maths — Claude's sandbox can build it AND RUN it.**
The hard half of this project is now the half Claude can actually check.

**2. It restores a real baseline.** A renderer cannot be unit-tested; there is
no `assert` for "the lighting looks right". **A simulator has published ground
truth** — 0–60 times, braking distances, skidpad g, suspension natural
frequency. Every physics milestone must reproduce a real measured number.
**That is this lane's equivalent of NOVA's `Ran 4097 tests … OK`.**

**3. The visual track is unchanged.** He still has to see it. Window, loop,
triangle, camera, mesh — all still needed, all still Biscuits-only.

---

## 2. WHAT WAS RULED (owner said `defaults`)

| # | Ruling |
|---|---|
| 1 | Project is a **vehicle dynamics simulator**. `README.md` + `ROADMAP.md` rewritten. |
| 2 | **Two parallel tracks: P (physics core) and V (visual).** P does not wait for V. |
| 3 | Visual milestones stand unchanged — skeleton, window, loop, triangle, maths, camera. |
| 4 | Physics track starts after M3: point mass → integrator comparison → spring-damper → quarter car → rigid body → four-corner + weight transfer → tyre model. |
| 5 | **Validation against published figures is the baseline.** Green/red per milestone. |
| 6 | **Honest ceiling, recorded now** (see §3). |
| 7 | **Next session is still M3.** The skeleton serves both tracks identically. |

---

## 3. THE HONEST CEILING — STATE THIS, DO NOT LET IT SLIDE

- **Rigid body only.** No chassis flex, no suspension bushing compliance.
- **Approximate tyre data.** The industry standard is **Pacejka's Magic Formula**
  — so named because **it is not derived from physics**. It is a curve fitted to
  data measured on a test rig. **The coefficients ARE the simulation, and good
  ones are proprietary.** Public approximations give correct *behaviour*
  (understeer, oversteer, grip loss). They do not give "this is exactly a
  Michelin Pilot Sport". **HR1 applies: never present fitted public coefficients
  as measured truth.**
- **Simple drag only.** No downforce map, no ground effect.
- Real enough to show how a car behaves and why. **Not a research tool.**

---

## 4. THE TWO TRAPS THAT WILL ACTUALLY BITE

**1. Euler integration is wrong, and suspension is where it shows.**
`position += velocity * dt` bleeds or gains energy and **goes unstable when
springs are stiff.** Suspension springs are very stiff. This is not a footnote —
**it is milestone P2**, and the owner should watch an orbit spiral outward
before being handed the fix (semi-implicit Euler, then RK4). Let him see it fail.

**2. Frame-rate-coupled physics.** Covered in conversation already: physics must
step at a **fixed** timestep, with rendering interpolating between states.
**That is milestone V2 and it is not optional in a simulator.**

---

## 5. TEACHING GROUND ALREADY COVERED — do not re-explain from scratch

He now has, and has understood:

- **engine vs editor vs DCC tools vs the game** — the editor is a *client* of
  the engine, not a stage in the pipeline
- **the asset cook step** — the exported file is not the runtime file
- **the six subsystems and the frame order**, and why the order causes bugs
- **animation ≠ physics** — walking is an authored curve; he rigged them, so
  bridge from that
- **collision cannot be faked; dynamics routinely is and often should be**
- **tunneling** — discrete sampling misses thin fast collisions
- **emergence is the point, not realism** — you fake what you can enumerate
- **GTA IV exaggerated body roll deliberately** — visible motion is the only
  channel for weight through a screen. **Simulation gives plausibility;
  exaggeration gives perception.**
- **`handling.dat` and data-driven design** — feel lives in a file, not source

**He is a former 3D artist.** Vertices, meshes, rigging, UVs, retopology,
normal-map baking: he knows all of it from the *content* side. He does not know
CPU/GPU/memory/compilers. **Bridge from what he knows — it has worked every
time.**

---

## 6. STATE AT WRAP

| | |
|---|---|
| Repo | `https://github.com/Tinyhoods/hydra-engine` |
| Commit before this doc set | `b31cbdb` |
| Milestones done | M1 toolchain · M2 version control |
| Next | **M3 — skeleton + CMake** (serves both tracks) |
| Code written | **none.** `hello.cpp` is a toolchain proof and dies at M3. |

**Also landing in this commit:** the corrected `HYDRA_handover_1.md`. Its §6
previously said the doc set was "NOT yet placed or committed" — stale from the
moment it was pushed, because the correction was written and then never run.
**Caught by Claude re-checking the repo rather than trusting its own memory of
having handed over the command.** HY-NOASSUME, working as intended.

---

## 7. STANDING POLICY

> **HYDRA NEVER INVENTS.** Not a benchmark, not a tyre coefficient, not a 0–60
> time, not a claim about how something looks. **And when it cannot know, it
> says so — out loud, in the answer.**
>
> **Claude has no GPU and will never see the screen.** It CAN now run the
> physics core — and must say clearly which of the two it is claiming.
>
> **Claude reports, the owner decides.**
