# WireDag MCP Server — One-Click Installation Guide (`llms-install.md`)

WireDag (`wiredag-mcp`) is a 100% local Node.js (>= 22.13) MCP server and visual experiment DAG runner that wires polyglot modules (SQL, Python, C++, Rust, Go, TypeScript, Shell) into layered `*.wiredag.yaml` pipelines with Apache Arrow columnar dataflow, content-addressed incremental caching, and 4-layer data-leakage & cross-language overflow auditing. **No API key, cloud account, cloning, or local build is required.**

## MCP Configuration (`cline_mcp_settings.json` / `mcp.json`)

Add the following entry under `"mcpServers"`:

```json
{
  "mcpServers": {
    "wiredag": {
      "command": "npx",
      "args": ["-y", "wiredag-mcp@latest", "mcp"],
      "disabled": false,
      "autoApprove": [
        "wiredag_inspect_dag",
        "wiredag_search",
        "wiredag_module_card",
        "wiredag_diagnose",
        "wiredag_failure_context",
        "wiredag_run_status",
        "wiredag_open"
      ]
    }
  }
}
```

## Verification

1. Ensure Node.js 22.13+ (`node -v`) and `npx` are available on the user's `PATH`.
2. Once connected over `stdio`, WireDag exposes `wiredag_inspect_dag`, `wiredag_search`, `wiredag_module_card`, `wiredag_pack_init`, `wiredag_smoke_test`, `wiredag_fork`, `wiredag_replay_diff`, `wiredag_diagnose`, `wiredag_propose_patch`, `wiredag_failure_context`, `wiredag_run`, `wiredag_run_status`, `wiredag_lock`, and `wiredag_open`.
