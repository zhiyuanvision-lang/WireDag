### Block Silent Data Leakage, Polarity Inversions & Integer Overflow

![WireDag 4-Layer Pipeline Audit](../images/demo-wiredag-en.gif)

WireDag runs a deterministic 4-layer pipeline audit before and during execution — catching silent ML and cross-language bugs that never throw stack traces:

1. **`PRE_SPLIT_GLOBAL_FIT_LEAKAGE`**: Detects scalers, encoders, or vocabularies fitted on global data before the train/eval split.
2. **`UNGROUPED_ENTITY_SPLIT` & `RUNTIME_SPLIT_ENTITY_OVERLAP`**: Ensures the same `user_id` or `session_id` never leaks across train and eval splits.
3. **`TEMPORAL_JOIN_FUTURE_LEAKAGE`**: Flags feature joins lacking point-in-time (`event_ts <= label_ts`) guards.
4. **`POLARITY_CONFLICT` & `NUMERIC_OVERFLOW_RISK`**: Catches distance scores (`lower_is_better`) wired into similarity rankers (`higher_is_better`), and `uint64 → int64` silent sign flips across Python/C++/Rust.

Suggested fixes preview on the canvas as non-destructive **Ghost Diff** patches you can accept or send directly to your AI coding agent (`Claude Code`, `Cursor`, `Codex`, `Antigravity`, `DSH`).
