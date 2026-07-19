# HYDRA_IDEA_REGISTER.md — the owner's backlog

**This file is Jermaine's.** Anything he wants the simulator to do — a feature,
a system, a "wouldn't it be good if", a question he wants answered by building
something.

**Nothing here is approved to build.** An idea sits here until it is scoped and
ruled on. Claude reads this file every session and never silently drops an entry.

**Append-only.** Entries are never deleted — status changes instead.

**Status:** `IDEA` · `NEXT` · `SCOPED` · `BUILDING` · `DONE` · `PARKED` · `REJECTED`

**How to add one:** say it in chat. Claude writes it here with the next free ID
and reads it back.

---

| ID | Idea | Status | Notes |
|---|---|---|---|
| HY-IDEA-01 | **Vulkan backend** | PARKED | The port that forces a render-hardware-interface into existence. Lower priority since the project re-scoped to simulation. |
| HY-IDEA-02 | **DirectX 12 backend** | PARKED | Windows-only; drags COM in. Only after Vulkan, if ever. |
| HY-IDEA-03 | **Linux port** | PARKED | Would prove the `core/` seam is real. |
| HY-IDEA-04 | **Golden-image regression tests** | PARKED | Less needed now — physics has real numeric ground truth, which is better. |
| HY-IDEA-05 | **Model loading (glTF)** | IDEA | Roadmap V9. The payoff milestone — owner's own 3D work in the sim. Assets stay out of the repo (HR5). |
| HY-IDEA-06 | **VRAM budget tooling** | IDEA | 1060 has **3 GB**. A real constraint that will bite. |
| HY-IDEA-07 | **Telemetry / graphing overlay** | IDEA | Roadmap V7. Per-corner load, slip angle, g-force, live. **This is what vehicle dynamics work actually looks like professionally** — and it makes the invisible visible. |
| HY-IDEA-08 | **Data-driven vehicle setup file** | IDEA | The `handling.dat` lesson: mass, CoG, spring rates, damper curves in a text file, not in the source. Retune without recompiling. **The dividing line between a hobby engine and a production one.** |
| HY-IDEA-09 | **Validation suite vs published road tests** | IDEA | 0–60, braking from 60, skidpad g, suspension frequency. **The lane's green/red signal — the equivalent of NOVA's test count.** |
| HY-IDEA-10 | **Track / road surface with camber and bumps** | IDEA | Suspension only becomes interesting when the ground is not flat. |

---

## Owner's own entries

<!-- HY-IDEA-11 onwards appended here, in his words -->
