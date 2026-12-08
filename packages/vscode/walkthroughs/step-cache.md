### Skip Unchanged Upstream Stages in `0.0s` & Replay A/B Forks in `1s`

![WireDag Incremental Cache & A/B Replay](../images/demo-wiredag-en.gif)

Stop waiting 15 minutes for full pipeline reruns every time a downstream evaluation script fails:

- **Content-Addressed Arrow Cache & Early Cutoff**: Every module's code, parameters, and input digests are hashed into `.wiredag/cas`. Unchanged nodes skip in `0.0s CACHED`, and `wiredag explain` shows the exact parameter or input change that triggered any rerun.
- **1-Second Single-Node A/B Replay**: Fork a slow Python step into `./local_modules/` (e.g., rewriting in Rust or C++), mount cached upstream Arrow tables read-only, and verify row counts, null deltas, and `maxAbsDiff` in under 1 second.
- **Instant 50-Row Port Data Tap**: Click any edge port on the canvas to preview 50 cached rows and column distributions without writing throwaway `print()` scripts.
