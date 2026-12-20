# k-os-systemd

K1071 · 单元状态读取 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

systemd 单元状态读取器，仅在 Linux+systemd 宿主下启用，校验单元名后缀（.service/.socket/.timer）与活动状态。

## 架构与安装

根门面 [`os_systemd.k`](os_systemd.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import os_systemd;`：

```sh
k add kense-labs/k-os-systemd --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](os_systemd.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：systemd 可用性、单元名后缀与活动态共 32 组单元读取校验。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
