# Changelog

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
