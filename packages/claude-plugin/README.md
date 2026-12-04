# WireDag

WireDag wires polyglot modules into layered experiment DAGs with content-addressable caching, Apache Arrow zero-copy dataflow, and 4-layer data-leakage & cross-language contract diagnostics.

This directory is the pure declarative Skill package for the Claude Official Plugin Directory (manifest, icon, and `SKILL.md`).

## Full Local Setup (MCP Server & Interactive DAG Canvas)

The local WireDag `stdio` MCP server and the interactive experiment DAG canvas are not part of this package. They ship in the full local plugin (`packages/claude-mod` in the WireDag repository) as `bin/wiredag.cjs`; load it with `claude --plugin-dir <path-to>/packages/claude-mod`. Its `.mcp.json` starts the server with `node ${CLAUDE_PLUGIN_ROOT}/bin/wiredag.cjs mcp` (Node.js 22.13 or newer). WireDag is not published on npm; there is no `npx` installer.
