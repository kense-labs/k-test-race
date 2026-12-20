# 有限域契约验证

- 实现提交 `4cc5b1ccd77073f3a6d45094cb0a459638315ad0`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为确定性并发交错调度重放器，校验线程数与调度序列中的线程 ID 合法性，模拟共享计数器非原子交错并检测丢失更新竞争。
- [独立判据及枚举](model.k) 生成 16 个观察值，期望为真的有 12 个，为假的有 4 个。
- 输入边界为线程数 1..3 与 8 种交错调度序列共 24 组重放检测。
- 契约文件 SHA-256 为 `a0409968e1e10b81003fec8918eb55d9b79d8b0c6b927e08c2f08542566b0595`。

## 结果

```text
states: 31 generated, 16 distinct, 0 left on queue, depth 2
actions (times enabled): Done=15 Evaluate=15
VERDICT: PASS
states: 33 generated, 17 distinct, 0 left on queue, depth 2
actions (times enabled): Done=16 Evaluate=16
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `        if step == 1 && prev_step == 1 {` 改为 `        if step == 99 && prev_step == 99 {` 后，第 15 号观察值出现反例。预期 1，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
