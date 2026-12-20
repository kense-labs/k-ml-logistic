# k-ml-logistic

K1686 · 逻辑回归 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

数值稳定逻辑回归 Sigmoid 概率预测器，保证输出概率位于 (0, 1) 并校验分类阈值与维度。

## 架构与安装

根门面 [`ml_logistic.k`](ml_logistic.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import ml_logistic;`：

```sh
k add kense-labs/k-ml-logistic --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](ml_logistic.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：线性得分正负极端值、阈值区间与维度匹配共 24 组状态。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
