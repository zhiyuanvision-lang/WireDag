# 可视化模块试验流 · WireDag (Visual Workflow & Experiment DAG · WireDag)

**[English Guide ↓](#english-guide) · [🌐 官方网站](https://zhiyuanv.com/wiredag.html) · [📦 GitHub Releases](https://github.com/zhiyuanvision-lang/WireDag/releases)**

**WireDag** 把 SQL、Python、C++、Rust、Go、TypeScript、Shell 写的模块连成一张可分层折叠的试验图（`*.wiredag.yaml`），在编辑器里直接打开彩色画布：每个节点的运行状态一目了然，修好失败节点后只重跑受影响的下游，并由 AI 智能体体检整条流水线的数据穿越与跨语言问题。

## ✨ 能做什么

- **画布即编辑器**：打开任意 `*.wiredag.yaml` 就是 WireDag 画布；需要看 YAML 时用「重新打开方式 → 文本编辑器」。
- **多语言混连**：不同语言的模块写在同一张图里，用 Apache Arrow 文件交换数据表。
- **增量重跑**：代码、参数、输入都没变的节点直接复用缓存；重跑后输出与上次相同时，下游保持缓存不再重算（早期截断）。
- **流水线体检**：确定性地查出 `uint64 → int64` 溢出、切分前做全局归一化的特征穿越、没按实体列分组切分、把距离当相似度用的极性接反；修改建议以虚线预览（Ghost Diff）出现在画布上，一键采纳。
- **交给智能体**：画布上的修复、封装任务一键发到编辑器的对话窗口（打不开对话窗口时复制到剪贴板）。
- **纯本机**：源码、试验文件、缓存数据和日志都留在你的电脑上。

## 🚀 快速使用

1. 在工作区里打开一个 `*.wiredag.yaml`，画布自动出现。
2. 还没有试验文件时，按 `Cmd+Shift+P` / `Ctrl+Shift+P` 执行 **`WireDag: 打开画布`**：画布显示起步图，第一次编辑或运行时在工作区根目录写出 `experiment.wiredag.yaml`。

运行 Python 模块需要 `python3`（或 `uv`），原生模块需要对应的编译器；数据桥需要 PATH 上有 Node.js 22.13 或更新版本。

## 🎁 免费试用与买断说明

- **免登录免费试用 7 天**，包含全部功能。
- 之后需要一次性购买 **WireDag Pro**：¥59.9（微信支付）/ $29.9（银行卡），无按月续费，同一账号在 VS Code、Cursor、Claude Code、Antigravity、DeepSeek Harness 多端通用。在画布里登录或购买，也可以在[官网](https://zhiyuanv.com/billing/purchase/wiredag-pro)购买。
- 扩展商店把 WireDag 标为「免费」，因为安装和试用免费；试用结束后的付费在 WireDag 画布里完成。详见 [LICENSE.md](LICENSE.md)。

---

<a id="english-guide"></a>

## English Guide — Visual Workflow & Experiment DAG · WireDag

**WireDag** wires modules written in SQL, Python, C++, Rust, Go, TypeScript and Shell into one layered experiment graph (`*.wiredag.yaml`) and shows it as a live canvas right in your editor: see each node's state in color, re-run only what a fix affects, and let your AI agent audit the whole pipeline for data leakage and cross-language bugs.

### Features
- **The canvas is the editor**: open any `*.wiredag.yaml` to get the WireDag canvas. Use "Reopen Editor With… → Text Editor" when you want the YAML.
- **Many languages, one DAG**: modules exchange tables as Apache Arrow files.
- **Incremental runs**: a content-addressed cache skips every node whose code, parameters and inputs did not change; when a re-run node produces the same output as before, its downstream stays cached (early cutoff).
- **Pipeline audit**: deterministic checks for `uint64 → int64` overflow, normalization fitted before the train/eval split, splits that ignore an entity column, and distance scores fed where similarity is expected. Fixes appear as dashed "Ghost Diff" suggestions you accept in one click.
- **Hand off to your agent**: send a fix or packaging task from the canvas to the editor's chat (or to the clipboard when no chat is available).
- **Local only**: your code, experiment files, cached data and logs stay on your machine.

### Quick Start
1. Open a `*.wiredag.yaml` file in your workspace; the canvas opens.
2. No experiment yet? Run **`WireDag: Open Canvas`** from the Command Palette. The canvas shows a starter graph and writes `experiment.wiredag.yaml` at the workspace root on the first edit or run.

Python modules need `python3` (or `uv`); native modules need the matching compiler; the data bridge needs Node.js 22.13 or newer on your PATH.

### Trial & Pricing
**7-day free trial**, no sign-in needed. After that, **WireDag Pro** is a one-time purchase: ¥59.9 (WeChat Pay) or $29.9 (card), on all your devices and supported editors and AI clients with the same account. Buy or sign in from the WireDag canvas, or at [zhiyuanv.com](https://zhiyuanv.com/billing/purchase/wiredag-pro).

The VS Code Marketplace lists WireDag as free because installing and trying it is free; the purchase after the trial happens in the WireDag canvas. See [LICENSE.md](LICENSE.md).
