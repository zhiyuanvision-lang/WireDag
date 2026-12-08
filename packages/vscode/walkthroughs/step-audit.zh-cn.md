### 4 层确定性流水线体检：提前拦截不报错的隐蔽实验事故

![WireDag 特征穿越与跨语言溢出体检](../images/demo-wiredag-zh.gif)

WireDag 在运行前与运行期执行 4 层确定性契约体检，专抓不会抛异常却会毁掉实验结论的高危隐患：

1. **切分前全局拟合穿越（`PRE_SPLIT_GLOBAL_FIT_LEAKAGE`）**：拦截在训练/验证集切分前对全量样本计算均值方差、词表或编码字典的特征穿越。
2. **实体切分重叠（`UNGROUPED_ENTITY_SPLIT` / `RUNTIME_SPLIT_ENTITY_OVERLAP`）**：防止同一 `user_id` 或 `session_id` 同时出现在训练集与评估集。
3. **时序未来穿越（`TEMPORAL_JOIN_FUTURE_LEAKAGE`）**：拦截缺少时间截断（`event_ts <= label_ts`）的特征拼接。
4. **分数极性接反与跨语言整数溢出（`POLARITY_CONFLICT` / `NUMERIC_OVERFLOW_RISK`）**：抓出把距离分数（越小越好）接进相似度排序器（越大越好），以及 `uint64 → int64` 跨语言高位变负问题。

修复建议以非破坏性虚线补丁（**Ghost Diff**）呈现在画布上，支持一键采纳或直接派发给当前 IDE 中的 AI 智能体（`Cursor`、`Claude Code`、`Codex`、`Antigravity`、`DSH`）。
