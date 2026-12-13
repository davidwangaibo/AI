#!/usr/bin/env bash
# 本项目唯一的验收命令。本地和 GitHub 自动检查都运行它。
# 任何一条命令失败，整个验收就算 FAIL。
set -euo pipefail

echo "== 检查规则文件 =="
for f in AGENTS.md PROJECT.md; do
  if [ ! -f "$f" ]; then
    echo "缺少 $f"
    exit 1
  fi
done
echo "规则文件齐全"

echo "== 项目检查 =="
# 在下面加入本项目真实的构建和测试命令，例如：
#   npm ci
#   npm run build
#   npm test
#   python -m pytest
echo "还没有配置项目检查命令（请编辑 scripts/verify.sh）"

echo "== 完成 =="
