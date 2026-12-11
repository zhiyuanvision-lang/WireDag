# Visual Data Pipeline & DAG Workflow · WireDag (for DeepSeek Harness)

**Wire polyglot modules into layered visual workflow DAGs — right inside the DeepSeek Harness sidebar.**

Pick the **WireDag** card on the right sidebar's guide page (or click **`WireDag`** on the document preview toolbar) to open the WireDag canvas for your session's working directory:

- **7 polyglot runtimes, one DAG**: SQL (`SQLite`), Python (`uv`), C++ (`CMake`), Rust (`Cargo`), Go, TypeScript, and Shell modules in the same `*.wiredag.yaml`, exchanging typed tables over Apache Arrow IPC.
- **`0.0s` incremental runs & Early Cutoff**: content-addressed caching skips every node whose code, parameters, and inputs did not change, with live node status colors and 1-second single-node A/B replay.
- **Progressive layered graphs**: fold stages into nested groups and drill down on the canvas or from the agent without flooding context tokens.
- **4-layer pipeline audit**: catches pre-split global scaler leakage, train/eval entity overlap, temporal join leakage, polarity conflicts, and `uint64 → int64` overflow with 1-click Ghost Diff patches.
- **100% local**: your source code, experiment files, cached Arrow tables, and logs stay strictly on your machine.

## Install & Usage

```bash
dsh plugin --profile web add dsh-wiredag
```

1. Open a new tab in the right sidebar and pick the **WireDag** card on its guide page — or, while previewing any file of your project, click **`WireDag`** in the top-right preview toolbar — to open the canvas in the right sidebar.
2. Requires **Node.js 22.13 or newer** for the Harness host process. Python modules need `python3` (or `uv`); native modules need the matching compiler.
3. Includes a **7-day free trial** (no sign-in required). After that, WireDag Pro is a one-time purchase you can complete from the canvas.
4. Website: https://zhiyuanv.com/wiredag.html
