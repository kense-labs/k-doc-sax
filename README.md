# k-doc-sax

K0249 · 事件分发 · **v0.2.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

对单根 UTF-8 文档先验证，再依次追加开始、结束、文本事件及名称或解码文本，深度从零开始，文本使用所属元素深度。支持引号属性、注释、CDATA、数字及五个预定义实体，拒绝重复属性和 DTD。忽略处理指令，不解析命名空间，不严格验证非 ASCII 名称字符和声明。使用整篇缓冲，不提供流式回调。

## 架构与安装

根门面 [`doc_sax.k`](doc_sax.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import doc_sax;`：

```sh
k add kense-labs/k-doc-sax --version "^0.2.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](doc_sax.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：外层深度 0–5、预算 0–6、正常和错配闭合、空标签与转义文本交叉。逐事件检查类型、顺序、深度、载荷边界和失败保留。另测 XML 声明、重复属性偏移、CDATA、非法字符、空文档与重放。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
