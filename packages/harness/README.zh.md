# 可视化模块试验流 · WireDag（DeepSeek Harness 插件）

**在 DeepSeek Harness 右侧栏里，把多语言模块连成可分层折叠的试验图。**

在文档预览工具栏点击 **`WireDag`** 按钮，即可在右侧分栏打开当前会话工作目录的 WireDag 画布：

- **多语言混连**：SQL、Python、C++、Rust、Go、TypeScript、Shell 模块写在同一个 `*.wiredag.yaml` 里，用 Apache Arrow 文件交换数据表。
- **增量重跑**：代码、参数、输入都没变的节点直接复用内容寻址缓存；运行时每个节点的状态彩色显示。
- **分层折叠**：把节点成组、嵌套，在画布上逐层展开查看。
- **流水线体检**：自动发现跨语言整数溢出、切分训练集之前就做了归一化等数据穿越问题，修复建议一键采纳。
- **纯本机处理**：源码、试验文件、缓存数据与日志全部留在本机，绝不上传云端。

## 安装与使用

```bash
dsh plugin --profile web add dsh-wiredag
```

1. 在 DeepSeek Harness 中预览项目里任意文件，点击右上角预览工具栏的 **`WireDag`** 按钮，在右侧分栏打开画布。
2. Harness 本机进程需要 **Node.js 22.13 或更新版本**。Python 模块需要 `python3`（或 `uv`），原生模块需要相应的编译器。
3. 首次使用享有 **7 天免登录免费试用**；之后可在画布里一次买断 WireDag Pro。
4. 官方网站：https://zhiyuanv.com/wiredag.html
