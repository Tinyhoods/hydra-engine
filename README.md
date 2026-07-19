# Hydra

A vehicle dynamics simulator written from scratch in C++, on Windows, with OpenGL.

Not a game. The goal is to see how a car actually behaves when you compute it —
mass moving between four contact patches, springs compressing, a wheel spinning
at the right rate for the speed — and to understand every line that makes it
happen.

Built as a learning project. Every subsystem is written by hand where writing it
teaches something, and borrowed where it would not.

**Status:** M2 — toolchain and version control proven. No simulator yet.

## Two tracks

**Physics core** — `core/`. Pure portable C++: integrators, rigid bodies,
suspension, tyre model. No OS headers, no graphics headers. Testable anywhere,
and validated against published real-world vehicle figures.

**Visual** — `platform/` (Win32 window, input, timing) and `renderer/`
(OpenGL 4.6). This is how you see the thing move.

The seam between them is strict. It is what makes the physics testable
independently of a GPU.

## Validation

A renderer can only be judged by eye. A simulator can be checked against
reality. Every physics milestone must reproduce a published, measured figure —
0-60 time, braking distance from 60, skidpad lateral g, suspension natural
frequency. That is the pass/fail signal for this project.

## Honest limits

Rigid body — no chassis flex. Approximate public tyre coefficients, because
real Pacejka data is measured on a test rig and is proprietary. Simple drag,
no full aerodynamics. Real enough to show how a car behaves and why. Not a
research tool.

## Build

Requires Visual Studio Build Tools (C++ workload), CMake and Ninja.

```powershell
& "C:\Program Files (x86)\Microsoft Visual Studio\18\BuildTools\Common7\Tools\Launch-VsDevShell.ps1" -Arch amd64 -HostArch amd64 -SkipAutomaticLocation
```

## Assets

Not in this repository. Git stores every version of every file forever and is
poor at large binaries. Models and textures live outside the repo; only tiny
test fixtures under `assets/test/` are versioned.
