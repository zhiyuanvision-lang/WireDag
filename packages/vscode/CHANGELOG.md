# Changelog

## 0.2.0

Trustworthy incremental runs.

- The focused node shows why it ran instead of hitting the cache (code, a parameter, an upstream input, the toolchain, a declared external file or environment variable).
- A module whose output does not match the columns its `module.yaml` declares now fails with `CONTRACT_VIOLATION` instead of passing bad data downstream.
- After a splitter runs, its real output is checked for entities or rows on both the training and the evaluation side.
- Cache keys now cover the toolchain and declared external inputs; existing caches are recomputed once after upgrading.
- Experiment lockfile `<name>.wiredag.lock` for shared modules, with `MODULE_LOCK_DRIFT` when a locked module changes.

## 0.1.1

First release of the VS Code / Open VSX extension.

- The WireDag canvas opens as the editor for `*.wiredag.yaml` files; **WireDag: Open Canvas** opens it from the Command Palette, also before the workspace has an experiment.
- Edit, run, cancel and inspect the experiment DAG, preview port data, read node logs, fork modules, replay a node and diff its output, and accept Ghost Diff suggestions, all inside the editor.
- Send canvas tasks to the editor's chat.
- 7-day free trial, then WireDag Pro (¥59.9 / $29.9, one-time purchase), shared with the Claude Code, Cursor, Antigravity and DeepSeek Harness versions.
