---
name: wiredag
description: Design, structure, and audit polyglot layered experiment DAGs (*.wiredag.yaml) with content-addressable incremental caching, Apache Arrow column contracts, and deterministic data-leakage & cross-language overflow checks.
---

# WireDag — Visual Workflow & Experiment DAG Methodology

WireDag organizes multi-language data, search, and ML experiment pipelines (`*.wiredag.yaml`) into layered, cacheable DAGs with explicit column contracts and deterministic pipeline auditing.

Follow these five workflows whenever designing, debugging, or auditing a multi-step experiment pipeline:

## 1. Progressive Layered Inspection

- Never dump dozens of module files into context at once.
- Inspect the top-level stage groups first (inputs, runtime share, and node status: `SUCCEEDED`, `CACHED`, `FAILED`, `STALE`), then drill into only the relevant group or module contract (`module.yaml` preconditions, score polarity `higher_is_better` vs `lower_is_better`, and column schema).

## 2. Package Polyglot Modules with Strict Contracts

- Keep each step isolated under `./local_modules/<name>/` (supporting SQL, Python, C++, Rust, Go, TypeScript, and Shell) exchanging tables via Apache Arrow schemas.
- Document every input/output port, column type, nullability, and score polarity in `module.yaml`.
- Smoke-test every new or modified module on 5 real sample rows and fix all `contractViolations` before wiring it into the DAG.
- Explicitly declare any out-of-band inputs (`externalInputs.files`, `externalInputs.env`) or mark `deterministic: false` if the step depends on clocks, network, or unseeded randomness so the content-addressed cache never produces stale hits.

## 3. Fork & Optimize Hotspots with A/B Diff

- When rewriting a slow Python step in C++/Rust/Go or tuning an algorithm, fork the module into `./local_modules/` with `forkedFrom` lineage.
- Replay the single node against cached upstream artifacts and verify row count, null delta, mean/median shift, and `maxAbsDiff` against the baseline before resuming downstream stages.

## 4. Audit Data Leakage, Polarity Inversion & Cross-Language Overflow

Always check pipelines for these six high-impact defects:
1. `NUMERIC_OVERFLOW_RISK`: `uint64 → int64` overflow across language boundaries.
2. `PRE_SPLIT_GLOBAL_FIT_LEAKAGE`: scalers, encoders, or imputers fitted before the train/eval split.
3. `UNGROUPED_ENTITY_SPLIT` / `RUNTIME_SPLIT_ENTITY_OVERLAP`: same user/item/session entity appearing in both train and eval splits.
4. `TEMPORAL_JOIN_FUTURE_LEAKAGE`: joining future timestamps into historical feature rows.
5. `POLARITY_CONFLICT`: feeding a distance score (`lower_is_better`) into a ranker expecting similarity (`higher_is_better`).
6. Manual leakage items: check `test_set_reuse` and `illegitimate_features` explicitly; zero automated errors do not cover them.

Propose non-destructive refactoring patches so the user can review and accept changes safely.

## 5. Incremental Recovery & Module Locking

- When a downstream node fails, inspect the traceback alongside the exact upstream input rows that triggered it, fix the bug or contract, and resume incrementally without recomputing completed upstream nodes.
- Pin shared module versions in `<name>.wiredag.lock` once the experiment runs green, and review any breaking contract drift before upgrading.

Documentation & full interactive DAG canvas: https://zhiyuanv.com/wiredag.html
