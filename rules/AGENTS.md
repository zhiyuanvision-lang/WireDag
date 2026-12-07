# WireDag experiment canvas rule

When the user works on a multi-step data, search or ML pipeline, or on a `*.wiredag.yaml` experiment in this workspace:

1. **Follow the `wiredag` skill**: inspect and change the experiment with the tools on MCP server `wiredag_wiredag` (`call_mcp_tool` with `ServerName: "wiredag_wiredag"`), starting with `wiredag_inspect_dag` at depth 1. Keep tool output summaries short; never paste whole graphs or tables into the chat.
2. **Append one WireDag pill** after you created, ran, diagnosed or proposed a patch to an experiment: a clickable sidecar pill with the URL-encoded absolute path of the `*.wiredag.yaml` file, so one click opens the canvas in the right-hand auxiliary pane:
   `[WireDag](sidecar://wiredag/wiredag/?exp=%2Fabsolute%2Fpath%2Fto%2Fexperiment.wiredag.yaml)`
   (Emit at most one `[WireDag](sidecar://wiredag/wiredag/...)` pill per message.)

Do not call `wiredag_open` in Antigravity: the pill above, or `+` → **WireDag** at the top of the auxiliary pane, shows the canvas. A green run only means the modules finished; it is not proof that the results are correct.
