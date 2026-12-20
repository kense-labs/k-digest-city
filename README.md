# k-digest-city

K0313 · 短串散列 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

纯 K 64 位短串散列 (CityHash64 风格)，支持长度分层混合与分段流式一致性，拒绝未知算法模式。

## 架构与安装

根门面 [`digest_city.k`](digest_city.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import digest_city;`：

```sh
k add kense-labs/k-digest-city --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](digest_city.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：覆盖空串、"abc"、跨 8 字节边界输入、整块与分段一致及非法模式共 32 组样本。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
