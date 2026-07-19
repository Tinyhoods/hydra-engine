# HYDRA_IDEA_REGISTER.md — the owner's backlog

**This file is Jermaine's.** It is where he records anything he wants the engine
to do — a feature, a system, a "wouldn't it be good if", a question he wants
answered by building something.

**Nothing here is approved to build.** An idea sits here until it is scoped and
ruled on. Claude reads this file every session and never silently drops an entry.

**Append-only.** Entries are never deleted — status changes instead, so the
history of what was wanted and why stays readable.

**Status values:** `IDEA` · `NEXT` · `SCOPED` · `BUILDING` · `DONE` · `PARKED` · `REJECTED`

**How to add one:** say it in chat. Claude writes it here with the next free ID
and reads it back for confirmation. No format to remember.

---

## Register

| ID | Idea | Status | Notes |
|---|---|---|---|
| HY-IDEA-01 | **Vulkan backend** — port the renderer, second API behind one interface | IDEA | Agreed direction at M0. **This is the milestone that forces the render-hardware-interface abstraction into existence** — you cannot design it from one backend. Do it *after* OpenGL works, not before. |
| HY-IDEA-02 | **DirectX 12 backend** — third backend | IDEA | Windows-only. Adds COM as a second thing to learn at once. Only worth it *after* Vulkan, when the abstraction already exists and D3D12 is just another implementation of it. |
| HY-IDEA-03 | **Linux port** | IDEA | The `core/` vs `platform/` seam (HR4) is what makes this a milestone rather than a rewrite. Would prove the seam is real. |
| HY-IDEA-04 | **Golden-image regression tests** | IDEA | Render to memory, hash pixels, compare to reference. Real industry technique. See HY-PROOF for the brittleness caveat. Needs something worth regressing first. |
| HY-IDEA-05 | **Model loading (glTF)** — get the owner's own 3D work into the engine | IDEA | The moment the engine stops being a demo. Owner is a former 3D artist; this is the payoff milestone. Assets stay out of the repo (HR5). |
| HY-IDEA-06 | **VRAM budget tooling** — 1060 has only **3 GB** | IDEA | A real constraint that will genuinely bite. Understanding *why* it bites is worth as much as the fix. |

---

## Owner's own entries

*(Everything above was seeded by Claude from decisions already made. Anything
Jermaine raises goes below, in his words, with his reasoning preserved.)*

<!-- HY-IDEA-07 onwards appended here -->
