# ROADMAP.md — what is PLANNED

> **This file is the single index of everything planned.**
> A handover records where we *are*. This records where we are *going*.
> **Read both before answering "what is left to build".**

**Status:** `DONE` · `NEXT` · `PLANNED` · `PARKED`

---

## Phase 1 — Foundation

| M | Title | Status | Exit condition |
|---|---|---|---|
| **M1** | **Toolchain** | **DONE** | MSVC 19.50 compiled and ran `hello.cpp` on Biscuits |
| **M2** | **Version control** | **DONE** | Repo public; Claude cloned and read it; commit `2f852a6` |
| **M3** | **Engine skeleton + CMake** | **NEXT** | `core/` and `platform/` as separate targets; CMake+Ninja build; `core/` unit tests pass in Claude's sandbox AND on Biscuits |
| M4 | **Win32 window** | PLANNED | A window opens, responds, and closes cleanly. Message loop understood. |
| M5 | **The game loop** | PLANNED | Fixed-timestep loop with a frame counter. Understands why `delta time` exists. |
| M6 | **First triangle (OpenGL)** | PLANNED | A triangle on screen. **Screenshot required** (HY-PROOF). |

## Phase 2 — Real 3D

| M | Title | Status | Exit condition |
|---|---|---|---|
| M7 | **Maths library** | PLANNED | `Vec3`, `Mat4`, written by hand, unit-tested in `core/` |
| M8 | **Camera + perspective** | PLANNED | A cube you can fly around. Understands the MVP matrix. |
| M9 | **Textures** | PLANNED | `stb_image`, a textured quad, UVs |
| M10 | **Depth, culling, lighting** | PLANNED | Something that looks 3D rather than flat |

## Phase 3 — Engine, not demo

| M | Title | Status | Exit condition |
|---|---|---|---|
| M11 | **Input** | PLANNED | Keyboard + mouse, abstracted away from Win32 |
| M12 | **Model loading (glTF)** | PLANNED | The owner's own 3D work rendering. See HY-IDEA-05. |
| M13 | **Scene graph / entities** | PLANNED | More than one object, organised. Pure `core/`. |
| M14 | **Render-hardware interface** | PLANNED | The abstraction. **Forced into existence by M15, not designed before it.** |
| M15 | **Vulkan backend** | PLANNED | HY-IDEA-01. The port that teaches what the driver was hiding. |

## Parked / not scoped

- DirectX 12 backend (HY-IDEA-02) — after Vulkan, or not at all
- Linux port (HY-IDEA-03)
- Golden-image regression tests (HY-IDEA-04)
- Physics · audio · editor tooling — far horizon, deliberately unscoped
