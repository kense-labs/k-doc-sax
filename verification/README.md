# 有限域契约验证

- 实现提交 `a523e540989878b9d82951277bb0d3b3938cb996`，工具 `k v0.4.1-65-gaa152f5 (runtime ad0b647c1a57)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为对单根 UTF-8 文档先验证，再依次追加开始、结束、文本事件及名称或解码文本，深度从零开始，文本使用所属元素深度。支持引号属性、注释、CDATA、数字及五个预定义实体，拒绝重复属性和 DTD。忽略处理指令，不解析命名空间，不严格验证非 ASCII 名称字符和声明。使用整篇缓冲，不提供流式回调。
- [独立判据及枚举](model.k) 生成 168 个观察值，期望为真的有 54 个，为假的有 114 个。
- 输入边界为外层深度 0–5、预算 0–6、正常和错配闭合、空标签与转义文本交叉。逐事件检查类型、顺序、深度、载荷边界和失败保留。另测 XML 声明、重复属性偏移、CDATA、非法字符、空文档与重放。
- 契约文件 SHA-256 为 `bb7db6291bb0311dea479ad5433d68567a8a990521e26dc5d7176918112df8de`。

## 结果

```text
states: 335 generated, 168 distinct, 0 left on queue, depth 2
actions (times enabled): Done=167 Evaluate=167
VERDICT: PASS
states: 337 generated, 169 distinct, 0 left on queue, depth 2
actions (times enabled): Done=168 Evaluate=168
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `depth: n.depth` 改为 `depth: n.depth + 1` 后，第 4 号观察值出现反例。预期 1，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
