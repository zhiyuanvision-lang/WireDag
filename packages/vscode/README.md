# 可视化工作流与数据管道增量重跑 · WireDag (Visual Data Pipeline & DAG Workflow · WireDag)

**[English Guide ↓](#english-guide) · [🌐 官方网站](https://zhiyuanv.com/wiredag.html) · [📦 GitHub Releases](https://github.com/zhiyuanvision-lang/WireDag/releases)**

![可视化工作流与数据管道增量重跑 · WireDag](https://www.zhiyuanv.com/gifs/demo-wiredag-zh.gif)

**WireDag** 面向智能体编程与多语言模块化工程，将 SQL（`SQLite`）、Python（`uv`）、C++（`CMake`）、Rust（`Cargo`）、Go、TypeScript、Shell 模块连成可分层折叠的可视化工作流（`*.wiredag.yaml`）：告别脆弱胶水脚本与报错后全量重跑，基于 **Apache Arrow** 列式缓存秒级增量续跑、1 秒单模块 A/B 回放，并自动校验跨语言契约、整数溢出与数据穿越，**100% 纯本机运行**。

## ✨ 核心功能

- **画布即编辑器**：打开任意 `*.wiredag.yaml` 即呈现分层彩色 DAG 画布；需要编辑原始文本时可随时选择「重新打开编辑器方式 → 文本编辑器」。
- **7 大语言 Apache Arrow 混连**：多语言模块在同一张图里通过强类型 Apache Arrow 列式数据表零拷贝交换（支持 64 位整数无损传输），点击任意端口即可直接预览 50 行样本表与列分布。
- **`0.0s` 增量缓存与早期截断**：源码、参数、上游输入未变的节点直接 `0.0s CACHED` 秒跳过；重跑输出与上次一致时自动触发早期截断（Early Cutoff），透明展示每次重跑触发原因。
- **1 秒单节点跨语言 A/B 回放**：将 Python 慢模块 Fork 为 Rust / C++ 后，直接挂载上游只读缓存单步回放，1 秒内核对行数、空值变化与 `maxAbsDiff`。
- **4 层特征穿越与契约体检**：运行前与运行期确定性拦截 `PRE_SPLIT_GLOBAL_FIT_LEAKAGE`（切分前全局归一化穿越）、训练验证实体重叠、时序穿越、`POLARITY_CONFLICT`（极性接反）与 `uint64 → int64` 跨语言溢出；修复建议以虚线补丁（Ghost Diff）在画布上一键预览采纳或派发给 AI 智能体。
- **纯本机零外联**：源码、试验图、缓存数据表与运行日志全部保留在本地工作区。

## 🚀 快速上手

1. 在工作区直接打开任意 `*.wiredag.yaml`，可视化画布自动加载。
2. 尚无试验文件时，按 `Cmd+Shift+P` / `Ctrl+Shift+P` 执行 **`WireDag: 打开画布`**（`WireDag: Open Canvas`）：画布展示起步图，首次编辑或运行时在工作区生成 `experiment.wiredag.yaml`。

需要 PATH 上安装 **Node.js 22.13 或更新版本**；Python 模块需要 `python3`（或 `uv`），原生模块需要对应编译器。

## 🎁 免费试用与买断说明

- **免登录免费试用 7 天**，开放全部功能。
- 试用期满后一次性购买 **WireDag Pro**：¥59.9（微信支付）/ $29.9（银行卡），无按月订阅续费，同一账号在 VS Code、Cursor、Claude Code、Codex、Antigravity、DeepSeek Harness 多端多设备通用。可在画布内直接登录或购买，也可访问[官网购买入口](https://zhiyuanv.com/billing/purchase/wiredag-pro)。
- 扩展商店标为「免费（free）」是因为安装与 7 天完整试用免费；试用到期后的买断激活在 WireDag 画布内完成。详见 [LICENSE.md](LICENSE.md)。

---

<a id="english-guide"></a>

## English Guide — Visual Data Pipeline & DAG Workflow · WireDag

![Visual Data Pipeline & DAG Workflow · WireDag](https://www.zhiyuanv.com/gifs/demo-wiredag-en.gif)

**WireDag** wires modules written in SQL (`SQLite`), Python (`uv`), C++ (`CMake`), Rust (`Cargo`), Go, TypeScript, and Shell into one visual data pipeline & layered DAG workflow (`*.wiredag.yaml`) rendered as a live interactive canvas inside your editor — skipping unchanged upstream modules in `0.0s`, replaying single-node A/B forks in `1s`, and catching cross-language integer overflow, schema drift, or data leakage **100% locally**.

### Key Capabilities
- **The canvas is the editor**: open any `*.wiredag.yaml` to launch the WireDag canvas (use "Reopen Editor With… → Text Editor" whenever you want raw YAML).
- **7 polyglot runtimes via Apache Arrow**: exchange typed columnar tables with lossless 64-bit `BigInt` precision and tap any port to preview 50 cached rows & distributions inline.
- **`0.0s` incremental runs & Early Cutoff**: content-addressed caching skips unchanged nodes instantly and halts downstream cascades when outputs match prior digests.
- **1-second single-node A/B replay**: fork a Python hotspot into Rust or C++ and verify `maxAbsDiff`, null delta, and speedup against cached upstream Arrow inputs in 1s.
- **4-layer pipeline audit**: deterministic checks for `PRE_SPLIT_GLOBAL_FIT_LEAKAGE`, entity split overlap, temporal join leaks, score polarity conflicts, and `uint64 → int64` overflow — previewed as 1-click **Ghost Diff** patches or handed off to your AI coding agent.
- **100% local**: your code, experiment graphs, cached datasets, and logs never leave your machine.

### Quick Start
1. Open any `*.wiredag.yaml` file in your workspace, or run **`WireDag: Open Canvas`** from the Command Palette to create a starter experiment graph.
2. Requires **Node.js 22.13 or newer** on your `PATH` (`python3` or `uv` for Python modules; matching compiler for native C++/Rust/Go modules).

### Trial & Pricing
**7-day free trial**, no sign-in needed. After that, **WireDag Pro** is a one-time purchase: ¥59.9 (WeChat Pay) or $29.9 (card), valid across all your devices and supported editors/agents with the same account. The Marketplace lists WireDag as free because installation and the 7-day trial are free; Pro activation happens inside the WireDag canvas or at [zhiyuanv.com](https://zhiyuanv.com/billing/purchase/wiredag-pro). See [LICENSE.md](LICENSE.md).
