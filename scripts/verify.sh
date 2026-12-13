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
PYTHON_BIN=""
for candidate in python3 python; do
  if command -v "$candidate" >/dev/null 2>&1 && "$candidate" -c "import sys" >/dev/null 2>&1; then
    PYTHON_BIN="$candidate"
    break
  fi
done
if [ -z "$PYTHON_BIN" ]; then
  echo "未找到可用的 python3 或 python"
  exit 1
fi

echo "使用解释器: $($PYTHON_BIN --version 2>&1)"
"$PYTHON_BIN" -m unittest discover -s tests -v

echo "== 完成 =="
