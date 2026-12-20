# k-education-grader

K1968 · 测试评分汇总 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

多维度加权评测评分汇总器，要求权重总和恰好等于 100 且代码编译通过，按及格线判定等级并防止未编译得分。

## 架构与安装

根门面 [`education_grader.k`](education_grader.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import education_grader;`：

```sh
k add kense-labs/k-education-grader --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](education_grader.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：编译标志、权重和校验与加权及格线共 16 组评分汇总验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
