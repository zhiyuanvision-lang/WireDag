# Visual Workflow & Experiment DAG · WireDag (for DeepSeek Harness)

**Wire polyglot modules into layered experiment DAGs — right inside the DeepSeek Harness sidebar.**

Click the **`WireDag`** button on the document preview toolbar to open the WireDag canvas for your session's working directory:

- **One DAG, many languages**: SQL, Python, C++, Rust, Go, TypeScript and Shell modules in the same `*.wiredag.yaml`, exchanging tables as Apache Arrow files.
- **Incremental runs**: a content-addressed cache skips every node whose code, parameters and inputs did not change; node states are shown in color as the run progresses.
- **Layered graphs**: fold nodes into groups, nest them, and drill in on the canvas.
- **Pipeline audit**: checks for integer overflow across languages, normalization fitted before the train/eval split, and other data-leakage patterns, with one-click suggested fixes.
- **100% local**: your code, experiment files, cached data and logs stay on your machine.

## Install & Usage

```bash
dsh plugin --profile web add dsh-wiredag
```

1. Preview any file of your project in DeepSeek Harness and click **`WireDag`** in the top-right preview toolbar to open the canvas in the right sidebar.
2. Requires **Node.js 22.13 or newer** for the Harness host process. Python modules need `python3` (or `uv`); native modules need the matching compiler.
3. Includes a **7-day free trial** (no sign-in required). After that, WireDag Pro is a one-time purchase you can make from the canvas.
4. Website: https://zhiyuanv.com/wiredag.html
