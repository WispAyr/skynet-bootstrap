# Quantum-Inspired Memory Architecture

## The Problem

AI assistants like Claude wake fresh every session. They have no persistent memory — every conversation starts from zero. This is fundamentally different from human cognition, where memory is continuous.

The Skynet framework solves this with a memory architecture inspired by quantum mechanics concepts.

## The Four Pillars

### 1. Observation Compression

In quantum mechanics, measurement collapses a wave function from infinite possibilities to a single observed state. Similarly, each AI session generates vast amounts of raw data — tool outputs, command results, intermediate reasoning — that must be "collapsed" into essential observations.

**How it works:**
- Raw session data (hundreds of lines of tool output) is compressed into daily memory files
- Target: ~50-100 words per major work block
- Intent over action: "Fixed authentication bug" not "edited auth.js line 47, changed conditional..."
- Outcome over process: "Tests passing" not "ran npm test, 12 tests, 3.2s"

See `governance/12_Observation_Compression.md` for the full compression protocol.

**Why quantum-inspired:** Just as quantum measurement irreversibly collapses state, observation compression is a one-way transformation. The raw data is lost (ephemeral Tier 3 memory), but the essential observation is preserved (persistent Tier 2 memory).

### 2. Decoherence Hierarchy (Three-Tier Memory)

Quantum decoherence is the process by which quantum systems lose their quantum properties through interaction with the environment. In our architecture, information "decoheres" from volatile, high-fidelity session state into progressively more stable but lower-fidelity storage tiers.

**Tier 1: Global (Permanent) — Frozen State**
- Identity files (SOUL.md, USER.md), governance docs, stored contexts
- Changes rarely — like ground-state energy levels
- High stability, high fidelity

**Tier 2: Project (Persistent) — Decohered State**
- Active tasks, decisions, events, daily compressed logs
- Changes regularly — like excited states decaying
- Medium stability, medium fidelity

**Tier 3: Ephemeral (Session) — Superposition**
- Scratchpad files, tool outputs, conversation context
- Exists only during the session — like quantum superposition before measurement
- Low stability, highest fidelity (full detail)

**The key insight:** Information naturally flows from Tier 3 → Tier 2 → Tier 1 as it proves its long-term value. Ephemeral discoveries get compressed into daily memory, and important patterns eventually get promoted to permanent storage.

### 3. Epistemic Discipline

Heisenberg's uncertainty principle tells us there are fundamental limits to what we can know simultaneously. Our epistemic discipline acknowledges that the AI's "memory" (training data) is approximate and unreliable.

**Core rules:**
- Never trust empty output — it might be a tool error
- Never overwrite without reading — don't assume you know what's in a file
- Verify outcomes, not exit codes — actually check the result
- Memory is unreliable — workspace files are ground truth, not training data
- Three-strike rule — if it fails 3 times, the approach is wrong

See `governance/13_Epistemic_Discipline.md` for the full protocol.

**Why quantum-inspired:** Just as quantum mechanics enforces humility about what can be known, epistemic discipline enforces humility about what the AI "remembers" from training data.

### 4. State Preparation

In quantum computing, state preparation is the process of initializing a quantum system into a known state before computation. Our session startup sequence is state preparation — loading the AI's "state" from persistent storage.

**The startup sequence:**
1. Check for active tasks and unacknowledged events (crash recovery)
2. Check for infrastructure alerts
3. Read identity files (who am I, who am I helping)
4. Read recent memory (what happened yesterday, what happened today)
5. Scan for sub-agent reports (what did my spawned agents find)

This deterministic sequence ensures the AI reconstructs a consistent working state from stored files, regardless of which session ran before.

## Why This Works

Traditional approaches to AI memory (embedding databases, RAG, conversation history) focus on *retrieval* — finding relevant past information. The quantum-inspired approach focuses on *state management*:

1. **Compression** ensures memory stays manageable (you can't store everything)
2. **Tiered storage** ensures the right information persists at the right level
3. **Epistemic discipline** prevents the AI from confusing training data with reality
4. **State preparation** ensures consistent initialization

The result is an AI that maintains continuity across sessions without unbounded memory growth, while staying grounded in verifiable reality rather than hallucinated state.

## Implementation

- **memdb** — SQLite-backed structured memory (tasks, decisions, events, contexts, obligations)
- **Daily markdown** — Compressed daily logs in `memory/YYYY-MM-DD.md`
- **Sub-agent reports** — Persistent findings from spawned agents
- **Sentinel alerts** — Infrastructure change detection
- **Active tasks** — Crash recovery file for work-in-progress
