# 可视化工作流与数据管道增量重跑 · WireDag（DeepSeek Harness 插件）

**在 DeepSeek Harness 右侧栏里，把多语言模块连成可分层折叠的增量缓存工作流。**

在右侧栏指南页点击 **WireDag** 卡片（或在文档预览工具栏点击 **`WireDag`** 按钮），即可在右侧分栏打开当前会话工作目录的 WireDag 画布：

- **7 大语言混连编排**：SQL（`SQLite`）、Python（`uv`）、C++（`CMake`）、Rust（`Cargo`）、Go、TypeScript、Shell 模块写在同一个 `*.wiredag.yaml` 里，通过 Apache Arrow 列式数据表高速交换。
- **`0.0s` 增量续跑与单步 A/B 回放**：代码、参数、输入未变的节点直接复用内容寻址缓存秒跳过；支持挂载上游只读缓存做 1 秒单节点跨语言对比。
- **渐进分层折叠**：支持节点成组与多层嵌套，按需逐层下钻巡检，大幅节省上下文 Token。
- **4 层特征穿越与契约体检**：自动抓出切分前全局归一化特征穿越、实体切分重叠、极性接反与跨语言 `uint64 → int64` 整数溢出，虚线补丁（Ghost Diff）一键采纳。
- **100% 纯本机运行**：源码、试验文件、Arrow 缓存数据与运行日志全部留在本机，绝不上传云端。

## 安装与使用

```bash
dsh plugin --profile web add dsh-wiredag
```

1. 打开右侧栏的新标签页（指南页），点击 **WireDag** 卡片，即可打开当前会话工作目录的可视化画布；预览项目内任意文件时，也可以点击右上角预览工具栏的 **`WireDag`** 按钮。
2. Harness 本机进程需要 **Node.js 22.13 或更新版本**。Python 模块需要 `python3`（或 `uv`），原生模块需要相应编译器。
3. 首次使用享有 **7 天免登录免费试用**；之后可在画布内一次买断 WireDag Pro。
4. 官方网站：https://zhiyuanv.com/wiredag.html
