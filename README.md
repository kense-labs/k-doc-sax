# k-doc-sax

K0249 · 事件分发 · **实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

对单根 UTF-8 文档先验证，再依次追加开始、结束、文本事件及名称或解码文本，深度从零开始，文本使用所属元素深度。支持引号属性、注释、CDATA、数字及五个预定义实体，拒绝重复属性和 DTD。忽略处理指令，不解析命名空间，不严格验证非 ASCII 名称字符和声明。使用整篇缓冲，不提供流式回调。

## 使用与验证

在消费项目运行 `k add kense-labs/k-doc-sax` 和 `k lock`，然后在源码中使用 `import doc_sax;`。

[实现](doc_sax.k) · [端到端示例](tests/e2e.k) · [验证记录与反例](verification/README.md)

~~~sh
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
~~~

外层深度 0–5、预算 0–6、正常和错配闭合、空标签与转义文本交叉。逐事件检查类型、顺序、深度、载荷边界和失败保留。另测 XML 声明、重复属性偏移、CDATA、非法字符、空文档与重放。

[设计](DESIGN.md)、[接口草案](API.md)和[验收规划](ACCEPTANCE.md)保留立项时的约定。已验证边界以当前证据为准。
