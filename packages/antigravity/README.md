# WireDag for Google Antigravity

An Antigravity plugin: the `wiredag` skill and rule, the WireDag MCP server (`wiredag_inspect_dag`, `wiredag_run`, `wiredag_diagnose` and the other tools of the skill) and a sidecar that shows the layered experiment canvas in the right-hand auxiliary pane for the workspace.

Needs Node.js 22.13 or later.

## Install

Unpack `wiredag-antigravity-<version>.zip` and run in that folder:

```bash
node install.mjs
```

It copies the plugin to `~/.gemini/config/plugins/wiredag` (or `$ANTIGRAVITY_CONFIG_DIR/plugins/wiredag`, or `<dir>/plugins/wiredag` with `--config-dir <dir>`).

## Use

- Ask the agent to build, run or check an experiment; it uses the WireDag tools and adds a `WireDag` pill to its reply that opens that experiment on the canvas.
- Or click **WireDag** under **Plugins** in the left sidebar, or click `+` at the top of the auxiliary pane and choose **WireDag**: it shows the experiment of the first workspace folder.

The pane signs in to an account that already has Pro; buying is done from the link in the sign-in email.

## For developers

The package is assembled into `dist/antigravity/` by the recipe in `packages/antigravity/recipe.mjs`: `bin/wiredag.cjs` is a copy of the cli build, `skills/` a copy of `skills/wiredag`, `assets/logo.png` a copy of the Claude plugin icon. `plugin.json` and `sidecar.json` here hold only the Antigravity-specific fields; the recipe adds name, display name, version, description, author, homepage and repository from the master manifest `plugin.json`. The sidecar (`src/main.mjs`) is a thin shell over `packages/cli/src/panel.ts`, bundled with esbuild (`sidecar_sdk` is provided by Antigravity). `scripts/test-antigravity-package.mjs` builds and checks the package.
