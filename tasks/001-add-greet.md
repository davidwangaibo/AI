# 任务单：001-add-greet

本任务单用于演示 V4.0 协作流程跑通。本任务单不是生产或外传授权。

- 风险档：低（新增单个纯函数 `greet` 及单元测试，无外部依赖/无数据风险）
- 目标：在 `src/app.py` 增加 `greet(name)` 函数并在 `tests/test_app.py` 补全对应单元测试，验证 `scripts/verify.sh` 与 PR 自动检查全流程跑通。
- 基线提交：`6b14a75`
- 执行者 / 复核者：Antigravity（Gemini 4 Neon）/ 低风险可由用户直接核查合并（或由 Claude Code 独立复核）
- 允许改动的路径 / 禁区：允许 `src/app.py`、`tests/test_app.py`、`tasks/001-add-greet.md`；禁区：不改 `AGENTS.md`、不改 `main`、不引入密钥或付费服务。
- 时间或费用上限 / 停止条件：费用 $0；两轮无进展即停止。

## 计划（中、高风险必填）
低风险任务，免预审计划；按最小改动原则实现并附 `scripts/verify.sh` 实测输出。

## 结果
- 结果提交和改动路径：分支 `feat/001-add-greet`，改动 `src/app.py`、`tests/test_app.py`、`tasks/001-add-greet.md`
- scripts/verify.sh：PASS
  ```text
  命令：& "C:\Program Files\Git\bin\bash.exe" -c "tr -d '\r' < scripts/verify.sh | bash"
  输出：
  == 检查规则文件 ==
  规则文件齐全
  == 项目检查 ==
  使用解释器: Python 3.14.3
  test_add (test_app.TestApp.test_add) ... ok
  test_greet (test_app.TestApp.test_greet) ... ok

  ----------------------------------------------------------------------
  Ran 2 tests in 0.000s

  OK
  == 完成 ==
  ```
- 未测项和已知风险：仅包含基础单元测试演示，未涉及外部 I/O 或生产发布。

## 复核（中、高风险必填）
- 谁复核、复核了哪个提交、结论：低风险演示任务，待用户在 GitHub 查看 PR 与自动检查结果后决定是否合并。

## 发布（需要发布时填写）
- 用户批准的版本和范围：暂无发布
- 回滚版本和触发条件：无
- 发布后冒烟结果：无
