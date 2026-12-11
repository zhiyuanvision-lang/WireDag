# Changelog

## 0.2.3 (2026-12-11)

- New store title "Visual Data Pipeline & DAG Workflow · WireDag", with a description and search keywords picked by what people type in each store.
- Refreshed demo GIFs and social preview.

## 0.2.2

- Read-only tools no longer initialise the workspace.
- Store listings now share one source (`listing.json`): the title "Visual Modular Workflow & DAG · WireDag", core capabilities, and the same search keywords on every host.
- Entry points are easier to find in DeepSeek Harness, Antigravity and Cursor.

## 0.2.1

- New store title and description: "Visual Modular Workflow & DAG · WireDag", with search keywords and GitHub topics to match.
- New icon, demo GIFs and social preview.

## 0.2.0

Trustworthy incremental runs.

- Cache keys now include the toolchain (interpreter or compiler, major.minor, plus platform), and whatever a module declares under `externalInputs` in `module.yaml`: files and directories by content, environment variables by a digest of their value. `deterministic: false` makes a module run every time. `wiredag run --force` (and `force` on `wiredag_run`) ignores the cache for one run. Existing caches are recomputed once after upgrading.
- A composite module's whole-group cache shortcut now covers its members' code, lockfiles, toolchain and external inputs, and is skipped when a member is a sink or nondeterministic. Before, changing a member's implementation still returned the old result for the whole group.
- Only source files of a known language are hashed with comments removed; data files and binaries in a module directory are hashed byte for byte.
- Every node that runs records why it was not a cache hit (`code`, `params: k`, `inputs: …`, `toolchain: … → …`, `external files: …`, `env: …`, first run, forced, retry, cache evicted). Shown on the canvas, as `why` in `wiredag_inspect_dag`, and by the new `wiredag explain` command.
- A module's output is checked against the columns its `module.yaml` declares. A missing column, a wrong type, or a null in a `nullable: false` column fails the node with `CONTRACT_VIOLATION`; nothing is cached and nothing downstream runs. `wiredag_smoke_test` reports the same. The built-in writer no longer coerces text to NaN, truncates decimals in integer columns, or fills in a declared column the query did not return.
- After a splitter runs, its real output is checked for entities or rows that are on both the training and the evaluation side (`RUNTIME_SPLIT_ENTITY_OVERLAP`, `RUNTIME_SPLIT_ROW_OVERLAP`). `wiredag_diagnose` returns a leakage checklist that says which classes were checked and which are left to the agent.
- Experiment lockfile `<name>.wiredag.lock` (`wiredag lock`, `wiredag_lock`): the exact content, tap commit and contract of every shared module. A changed module shows up as `MODULE_LOCK_DRIFT`, an error when its contract change is breaking.
- Publishing a module to a tap refuses to overwrite a published version and decides from the contract diff how far the version must move.

0.2.0：可信增量。缓存键加入工具链、模块声明的外部文件与环境变量，支持非确定性声明与强制重跑；每个真正执行的节点记下重跑原因；模块输出按 `module.yaml` 核对，不符则节点失败且不入缓存；切分节点跑完后在真实输出上检查训练侧与评估侧的重叠，诊断附检查清单；试验锁文件与 `MODULE_LOCK_DRIFT`；发布模块时不可覆盖已有版本，并按契约变更判定版本号要升多少。升级后旧缓存会重算一次。

## 0.1.1

WireDag on every platform.

- npm package `wiredag-mcp`: `npx -y wiredag-mcp@latest mcp` for any MCP client, `install --claude` / `install --cursor` to set up a project, `serve` for the browser canvas. Listed in the official MCP Registry.
- VS Code / Open VSX extension: the canvas opens as the editor for `*.wiredag.yaml`.
- DeepSeek Harness plugin `dsh-wiredag` (canvas in the right sidebar) and an Antigravity plugin (canvas in the side panel).
- Cursor plugin manifest.
- Python and native modules now find the Arrow bridge when WireDag runs inside another app (editor, Harness, Antigravity) or through an npm symlink.

0.1.1：全平台发布——npm 包 `wiredag-mcp`（任意 MCP 客户端、`install --claude/--cursor`、浏览器画布）并登记官方 MCP Registry；VS Code / Open VSX 扩展；DeepSeek Harness 插件 `dsh-wiredag`；Antigravity 插件；Cursor 插件清单。另外，WireDag 运行在其他应用里或经 npm 符号链接启动时，Python 和原生模块也能找到 Arrow 桥接。

## 0.1.0

First release, for Claude Code.

- Wire modules written in SQL, Python, C++, Rust, Go, TypeScript and Shell into one layered experiment DAG (`*.wiredag.yaml`); tables pass between them as Apache Arrow files.
- Content-addressed cache with early cutoff: after a fix, only the affected downstream nodes run again.
- Deterministic checks for cross-language numeric overflow, pre-split data leakage, ungrouped entity splits and score polarity conflicts, with dashed "Ghost Diff" suggestions on the canvas.
- Agent workflows through the MCP tools: create, fork and smoke-test modules, replay one node on cached inputs and diff its output, read a failed node's context, run incrementally or as a canary.
- Interactive canvas inside Claude (MCP App) or in the browser.
- 7-day free trial, then WireDag Pro (¥59.9 / $29.9, one-time purchase).

首个版本，支持 Claude Code：多语言模块连成分层试验图、内容寻址缓存与早期截断增量重跑、数据穿越与跨语言溢出等确定性体检、Agent 模块开发与失败修复工具、对话内或浏览器画布。试用 7 天，之后需要 WireDag Pro（¥59.9 / $29.9，一次买断）。
