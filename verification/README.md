# 有限域契约验证

- 实现提交 `4583800519ac3ce4f32ef569fe508ec4143a15d4`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为带截断 1-gram 精度与短句惩罚因子（Brevity Penalty）的 BLEU-1 翻译质量评测器，保证得分 ∈ [0, 1]。
- [独立判据及枚举](model.k) 生成 8 个观察值，期望为真的有 6 个，为假的有 2 个。
- 输入边界为候选译文与参考译文长度、重合词数与完全匹配共 24 组状态。
- 契约文件 SHA-256 为 `a0412ab9d73a123e9aa495a773a28a0605c68a0303889d5c7932829552892373`。

## 结果

```text
states: 15 generated, 8 distinct, 0 left on queue, depth 2
actions (times enabled): Done=7 Evaluate=7
VERDICT: PASS
states: 17 generated, 9 distinct, 0 left on queue, depth 2
actions (times enabled): Done=8 Evaluate=8
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if cand.len < 1 || ref_toks.len < 1 || cand.len > 32 || ref_toks.len > 32 {` 改为 `    if cand.len < 1 || ref_toks.len < 1 || cand.len >= 32 || ref_toks.len > 32 {` 后，第 6 号观察值出现反例。预期 1，实际 0，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
