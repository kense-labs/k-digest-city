# 有限域契约验证

- 实现提交 `fc444fdfd607166d9d300a7b4a79d687da1c50b1`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为纯 K 64 位短串散列 (CityHash64 风格)，支持长度分层混合与分段流式一致性，拒绝未知算法模式。
- [独立判据及枚举](model.k) 生成 33 个观察值，期望为真的有 17 个，为假的有 16 个。
- 输入边界为覆盖空串、"abc"、跨 8 字节边界输入、整块与分段一致及非法模式共 32 组样本。
- 契约文件 SHA-256 为 `114b3591d2ab25240e94b887d993101b7b19f6165680926d69058d9ebef36300`。

## 结果

```text
states: 65 generated, 33 distinct, 0 left on queue, depth 2
actions (times enabled): Done=32 Evaluate=32
VERDICT: PASS
states: 67 generated, 34 distinct, 0 left on queue, depth 2
actions (times enabled): Done=33 Evaluate=33
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `if mode != 0 && mode != 1 {` 改为 `if mode != 0 && mode != 1 && mode != 2 {` 后，第 16 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
