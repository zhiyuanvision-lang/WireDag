---
name: wiredag
description: Build, run, fork, and audit polyglot layered experiment DAGs with content-addressable caching, Apache Arrow zero-copy dataflow, and 4-layer data-leakage & cross-language contract diagnostics.
---

# WireDag Agent Skill

Use WireDag MCP tools whenever the user wants to design, inspect, debug, optimize, or modularize multi-step data / search / ML / polyglot experiment pipelines (`*.wiredag.yaml`).

## Low-Token Progressive Inspection Rules

1. **Never dump 100+ module sources at once**: Always start with `wiredag_inspect_dag(depth=1)` to inspect top-level stage groups, colored execution states (`SUCCEEDED`, `CACHED`, `FAILED`, `STALE`), and runtime share. Drill into a specific group only when needed via `wiredag_inspect_dag(groupId="...")`.
2. **Progressive module cards**: Use `wiredag_search` for L0 one-line discovery (`~50` tokens per hit), then call `wiredag_module_card(moduleId)` only on selected modules to inspect L1 assumptions, score polarity, column schema, and `sample_io`.

## Four Standard Workflows

### 1. Create or Package a New Polyglot Module
1. Call `wiredag_pack_init` to scaffold `./local_modules/<name>/` for the target driver (`python-uv`, `duckdb-sql`, `cpp-cmake`, `rust-cargo`, `go`, `bun`, `shell`). It refuses when that directory already exists; pick another name, and pass `overwrite: true` only when the user wants the existing module replaced.
2. Implement the core logic reading `$WIREDAG_IO_MANIFEST` (`import wiredag_io as wio` in Python, SQL table `"<port>"` in `duckdb-sql`, or `$WIREDAG_ARROW_CLI` in native/shell) and document L1 preconditions, `polarity` (`higher_is_better` vs `lower_is_better`), `role`, and edge cases in `module.yaml` + `MODULE.md`.
3. Call `wiredag_smoke_test` to verify execution on 5 real sample rows and persist `sample_io/sample.json`.

### 2. Fork & Optimize an Existing Module with 1-Second CAS A/B Diff
1. Call `wiredag_fork(moduleId, localName)` to unpack the module into `./local_modules/<localName>/` with `forkedFrom` lineage. Like `wiredag_pack_init`, it refuses to replace an existing local module unless you pass `overwrite: true`.
2. Edit the algorithm or rewrite a slow Python hotspot into C++/Rust/Go.
3. Call `wiredag_replay_diff(nodeId)` to mount upstream CAS artifacts read-only in `< 1s` and verify row count, null delta, mean/median shift, and `maxAbsDiff` against the baseline output before resuming downstream execution.

### 3. Diagnose Data Leakage, Polarity Inversion & Cross-Language Overflow
1. Call `wiredag_diagnose` to run deterministic Layer 1–3 static analysis (`NUMERIC_OVERFLOW_RISK`, `PRE_SPLIT_GLOBAL_FIT_LEAKAGE`, `UNGROUPED_ENTITY_SPLIT`, `TEMPORAL_JOIN_FUTURE_LEAKAGE`, `POLARITY_CONFLICT`, `OPT_FILTER_PUSHDOWN`).
2. Review any returned `agentReviewPairs` against each module's `wiredag_module_card` for natural-language assumption mismatches.
3. Submit non-destructive refactoring proposals via `wiredag_propose_patch` so the user can review the dashed Ghost Diff on canvas and accept in one click.

### 4. Heal Red `FAILED` Nodes Without Re-running Completed Upstream
1. Call `wiredag_failure_context(nodeId)` to fetch the error traceback, source directory, and suspect/null/outlier row slices from upstream CAS inputs.
2. Fix the bug, verify with `wiredag_replay_diff(nodeId)`, and call `wiredag_run` — upstream `CACHED` nodes skip in `0.0s` and Early Cutoff stops redundant downstream recomputation automatically.

## Local Canvas & MCP Setup

The local WireDag `stdio` MCP server (`wiredag_inspect_dag`, `wiredag_search`, `wiredag_module_card`, `wiredag_pack_init`, `wiredag_smoke_test`, `wiredag_fork`, `wiredag_replay_diff`, `wiredag_diagnose`, `wiredag_propose_patch`, `wiredag_failure_context`, `wiredag_run`, `wiredag_open`) and the interactive experiment DAG canvas ship inside the full local WireDag plugin as one bundled file, `bin/wiredag.cjs`. WireDag is not published on npm, so do not try `npx wiredag-mcp`.

- **Claude Code**: load the full local plugin (`claude --plugin-dir <path-to>/packages/claude-mod`). Its `.mcp.json` starts the server with `node ${CLAUDE_PLUGIN_ROOT}/bin/wiredag.cjs mcp`.
- **Any other MCP client**: add a `stdio` server whose command is `node` with the arguments `<path-to>/bin/wiredag.cjs mcp`.
- **Browser canvas**: `node <path-to>/bin/wiredag.cjs serve` prints and opens the canvas URL (it includes a session token).

WireDag needs Node.js 22.13 or newer (it uses the built-in `node:sqlite`). Experiment files must be `*.wiredag.yaml` files inside the workspace.
