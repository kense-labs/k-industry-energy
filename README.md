# k-industry-energy

K1857 · 能耗计量汇总 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

工业电能/水气表读数增量累计汇总，支持电表满量程翻转 (rollover) 与坏质量帧过滤，拒绝负读数或无有效读数。

## 架构与安装

根门面 [`industry_energy.k`](industry_energy.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import industry_energy;`：

```sh
k add kense-labs/k-industry-energy --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](industry_energy.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：正常递增、表计翻转、缺测跳过与负读数共 16 组能耗计量验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
