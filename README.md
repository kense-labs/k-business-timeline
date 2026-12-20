# k-business-timeline

K1900 · 业务事件时间线 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

业务事件时间线查询与幂等追加日志，按 event_id 去重写入后按时间窗 [t0, t1] 顺序统计事件数与最新事件。

## 架构与安装

根门面 [`business_timeline.k`](business_timeline.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import business_timeline;`：

```sh
k add kense-labs/k-business-timeline --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](business_timeline.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：时间窗边界、重复事件追加与倒置时间窗共 16 组时间线查询验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
