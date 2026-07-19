# Hydra Engine

A 3D game engine written from scratch in C++, on Windows, with OpenGL.

Built as a learning project — the goal is to understand how an engine actually
works at every layer, not to ship a product. Every subsystem is written by hand
where writing it teaches something, and borrowed where it would not.

**Status:** M2 — toolchain and version control proven. No engine yet.

## Design

- **`core/`** — pure portable C++. No OS headers, no graphics headers.
  Maths, scene, parsers. Testable anywhere.
- **`platform/`** — Win32 window, input, timing.
- **`renderer/`** — OpenGL 4.6. Vulkan planned as a second backend.

The `core/` seam is strict, and it is what makes the engine testable and
portable later.

## Build

Requires Visual Studio Build Tools (C++ workload), CMake and Ninja.

```powershell
# enter the compiler environment (per-window)
& "C:\Program Files (x86)\Microsoft Visual Studio\18\BuildTools\Common7\Tools\Launch-VsDevShell.ps1" -Arch amd64 -HostArch amd64 -SkipAutomaticLocation
```

## Assets

Not in this repository. Git is poor at large binaries — it stores every version
of every file forever. Models and textures live outside the repo; only tiny
test fixtures under `assets/test/` are versioned.
