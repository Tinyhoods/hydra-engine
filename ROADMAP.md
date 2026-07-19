# ROADMAP.md — what is PLANNED

> **This file is the single index of everything planned.**
> A handover records where we *are*. This records where we are *going*.
> **Read both before answering "what is left to build".**

**Status:** `DONE` · `NEXT` · `PLANNED` · `PARKED`

**Re-scoped at handover 2:** the project is a **vehicle dynamics simulator**,
not a game engine. See `docs/handover/HYDRA_handover_2.md` for the reasoning.

---

## Two tracks, running in parallel

| Track | What | Who can prove it |
|---|---|---|
| **P — physics core** | pure C++, no GPU | **Claude's sandbox can build AND RUN this** |
| **V — visual** | window, GPU, camera | **Biscuits only** — screenshot required |

The physics track does not wait for the visual track. It is the half Claude can
actually verify, which is the opposite of how a game engine would have gone.

---

## Shared foundation

| M | Title | Status | Exit condition |
|---|---|---|---|
| **M1** | **Toolchain** | **DONE** | MSVC 19.50 compiled and ran `hello.cpp` on Biscuits |
| **M2** | **Version control** | **DONE** | Repo public; Claude cloned and read it; commit `b31cbdb` |
| **M3** | **Skeleton + CMake** | **NEXT** | `core/` and `platform/` as separate targets; CMake+Ninja; `core/` tests pass in Claude's sandbox AND on Biscuits |

---

## Track P — physics core

| M | Title | Status | Validated against |
|---|---|---|---|
| P1 | **Falling point mass** | PLANNED | 9.81 m/s². Drop from 10 m = 1.43 s. Arithmetic anyone can check. |
| P2 | **Integrator comparison** | PLANNED | Euler vs semi-implicit vs RK4 on an orbit. **Euler visibly gains energy and spirals out — this is the milestone that shows why `position += velocity * dt` is not good enough.** |
| P3 | **Spring-damper** | PLANNED | Natural frequency `f = 1/2π·√(k/m)`. Critical damping ratio. |
| P4 | **Quarter car** | PLANNED | One corner: sprung mass, spring, damper, tyre spring. Suspension frequency ~1–1.5 Hz for a road car. |
| P5 | **Rigid body, 6 DOF** | PLANNED | Inertia tensor, torque, angular velocity. Free rotation conserves angular momentum. |
| P6 | **Four-corner vehicle + weight transfer** | PLANNED | Longitudinal transfer under braking = `m·a·h / wheelbase`. Hand-computable. |
| P7 | **Tyre model (Pacejka)** | PLANNED | Slip ratio and slip angle curves. **Approximate public coefficients — real data is proprietary.** |
| P8 | **Full vehicle: 0–60, braking, skidpad** | PLANNED | **A published road-test figure. The green/red for the whole project.** |
| P9 | **Powertrain** | PLANNED | Torque curve, gearing, final drive. Wheel rpm correct for road speed. |
| P10 | **Aero drag** | PLANNED | `F = ½ρv²·Cd·A`. Terminal velocity check. |

## Track V — visual

| M | Title | Status | Exit condition |
|---|---|---|---|
| V1 | **Win32 window** | PLANNED | Opens, responds, closes cleanly. Message loop understood. |
| V2 | **Fixed-timestep loop** | PLANNED | Physics at a fixed rate, render interpolated. **The thing GTA-era engines got wrong.** |
| V3 | **First triangle (OpenGL)** | PLANNED | **Screenshot required** (HY-PROOF). |
| V4 | **Maths library** | PLANNED | `Vec3`, `Mat4`, hand-written, unit-tested in `core/` |
| V5 | **Camera + perspective** | PLANNED | Fly around a cube. Understands the MVP matrix. |
| V6 | **Ground plane + a box on wheels** | PLANNED | The first time the simulation is visible |
| V7 | **Telemetry overlay** | PLANNED | Live graphs: per-corner load, slip angle, g-force. **What this work looks like professionally.** |
| V8 | **Textures** | PLANNED | `stb_image`, UVs |
| V9 | **Model loading (glTF)** | PLANNED | A real vehicle mesh. Owner is a former 3D artist; this is the payoff. |

## Parked / not scoped

- Vulkan backend (HY-IDEA-01) · DirectX 12 (HY-IDEA-02) · Linux port (HY-IDEA-03)
- Golden-image tests (HY-IDEA-04) — less relevant now; physics has real ground truth
- Editor / tooling · audio · multiplayer — not part of this project
