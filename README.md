# k-etl-quarantine

K0758 · 异常记录隔离 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

异常记录隔离(Dead-Letter)队列，将畸形记录及其偏移和原因码写入有界隔离区，满载拒绝不丢失已隔离记录。

## 架构与安装

根门面 [`etl_quarantine.k`](etl_quarantine.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import etl_quarantine;`：

```sh
k add kense-labs/k-etl-quarantine --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](etl_quarantine.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：隔离容量 1..3、已占槽数 0..3 与原因码 0..2 共 36 组隔离写入。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
