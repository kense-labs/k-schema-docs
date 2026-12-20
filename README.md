# k-schema-docs

K0398 · 接口文档生成 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

契约接口 Markdown 文档确定性生成器，输出规范标题与字段表（名称/类型/必填），拒绝空标题或含竖线破坏表格的字段。

## 架构与安装

根门面 [`schema_docs.k`](schema_docs.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import schema_docs;`：

```sh
k add kense-labs/k-schema-docs --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](schema_docs.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：覆盖合法标题/字段、空标题、含 | 字符破坏表格与必填标记共 24 组样本。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
