# 有限域契约验证

- 实现提交 `d78a4983c3a4acb57134a98e9505005029eef9cd`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为systemd 单元状态读取器，仅在 Linux+systemd 宿主下启用，校验单元名后缀（.service/.socket/.timer）与活动状态。
- [独立判据及枚举](model.k) 生成 40 个观察值，期望为真的有 9 个，为假的有 31 个。
- 输入边界为systemd 可用性、单元名后缀与活动态共 32 组单元读取校验。
- 契约文件 SHA-256 为 `f81bb801fdb877a8878450fb555bd07c794e8212afbfaff9b6e543e031f77b32`。

## 结果

```text
states: 79 generated, 40 distinct, 0 left on queue, depth 2
actions (times enabled): Done=39 Evaluate=39
VERDICT: PASS
states: 81 generated, 41 distinct, 0 left on queue, depth 2
actions (times enabled): Done=40 Evaluate=40
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if !os_systemd_core::has_unit_suffix(unit_name) {` 改为 `    if unit_name.len == 0 {` 后，第 33 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
