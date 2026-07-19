# HYDRA_LANE_START.md — Hydra Engine lane bootstrap (CANONICAL)

**What this is.** The file that starts a build session on the **Hydra Engine**.
Say the keyword; the lane drives its own onboarding. The owner does not have to
remember what a session needs.

**Carries no fingerprints by design.** *Which* docs to load and *how* to verify
live here. The *current* state (milestone, commit, baseline) lives in the latest
numbered `HYDRA_handover_<N>.md`. *What is planned* lives in `ROADMAP.md`.
*What the owner has asked for* lives in `HYDRA_IDEA_REGISTER.md`.

**Lane:** Hydra Engine — a 3D game engine written from scratch in C++.
**Owner:** Jermaine (sole approval authority).
**Machine:** "Biscuits" — Windows 11 Pro, NVIDIA GTX 1060 **3GB**, PowerShell 5.1.
**Repo:** `https://github.com/Tinyhoods/hydra-engine` (public).
**Local root:** `C:\Hydra Engine`.
**Binds:** `HYDRA_RULES.md` in full.

---

## The keyword

> **"You are Hydra Claude"**

---

## Step 1 — CLONE. Do not ask for an upload.

This lane does **not** use zip uploads. The repository is public; Claude reads it
directly:

```
git clone https://github.com/Tinyhoods/hydra-engine.git
```

**If the clone succeeds, Claude has every tracked file at full fidelity.**
There is no 30 MB limit and no packaging step in this lane.

Then set **N = (highest `HYDRA_handover_<N>.md` in `docs/handover/`) + 1**, read
from the clone — never assumed from memory.

**The owner uploads nothing at session start.** If he offers, decline and clone.

---

## Step 2 — THE FOUR-LAYER VERIFY (BINDING — RULE HY-START)

A clone proves the **source**. It proves nothing about the **machine**.
Claude states which layers it has actually verified, every session.

| Layer | Proves | Authority |
|---|---|---|
| **1 Code identity** | clone == owner's disk | the commit hash |
| **2 Disk reality** | untracked files, assets, build output | the probe |
| **3 Environment** | compiler, GPU, driver, SDK | the probe |
| **4 Behaviour** | it builds · it runs · **it looks right** | **owner paste-back + screenshot** |

### Layer 1 — code identity (the cheap, cryptographic one)

Claude runs `git rev-parse HEAD` on the clone. The owner runs:

```powershell
cd "C:\Hydra Engine"; git status --short --branch; git rev-parse HEAD
```

- **Clean tree + matching hash → every tracked file is provably identical.**
  A Git commit hash is a SHA over the whole tree. This replaces manual
  file-by-file hashing entirely.
- **Dirty tree or mismatched hash → HALT.** Reconcile before touching anything.
  Uncommitted work on his disk is invisible to Claude and must never be
  overwritten blind.

### Layers 2 + 3 — the probe

```powershell
cd "C:\Hydra Engine"
powershell -ExecutionPolicy Bypass -File .\tools\probe.ps1
```

*(The `-ExecutionPolicy Bypass` is process-scoped and required: Windows blocks
`.ps1` files by default. It changes nothing on the machine.)*

Read-only. Reports git state, toolchain, GPU, SDK, asset manifest (names and
sizes only — **never asset bytes**), and build-output presence.

### Layer 4 — behaviour

Only the owner's machine can prove this. See RULE HY-PROOF in `HYDRA_RULES.md`.

---

## Step 3 — orient

Read, from the clone, in this order:

1. `docs/handover/HYDRA_handover_<N-1>.md` — where we are, what is next, live carries
2. `ROADMAP.md` — what is planned (**this is not the same as what is done**)
3. `HYDRA_IDEA_REGISTER.md` — the owner's own ideas, by ID
4. `HYDRA_RULES.md` — the method and the inviolable rules

**Do not answer "what is left to build" from the handover alone. Read the
roadmap and the register, and say what you actually checked.**

---

## Step 4 — work, scope-first (RULE HY-SCOPE)

**Plan only, no code.** Present a numbered scope. The owner approves
(`defaults` accepts the recommended set) or amends by number. *Then* build.

---

## RULE HY-WRAP — before a session is treated as closed

1. `core/` builds and its tests pass **in Claude's sandbox** (Linux, g++).
2. Owner has built and run on Biscuits and pasted the output.
3. **Screenshot** if anything visible changed (HY-PROOF).
4. `ROADMAP.md` updated; `HYDRA_IDEA_REGISTER.md` updated if the backlog moved.
5. Write a **new** `HYDRA_handover_<N>.md` — never overwrite a prior one.
   The numbered trail is the reflectable history.
6. Owner commits and pushes. Claude **re-clones and confirms the commit hash.**
   The push is not "done" until Claude has seen it land.

---

*Upload nothing. Say the keyword. Claude clones.
The repo is the authority for code; the owner's machine is the authority for
everything else; assistant memory is never the authority.*
