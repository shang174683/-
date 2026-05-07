#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
VENV_DIR="$ROOT_DIR/.venv"

if ! command -v python3 >/dev/null 2>&1; then
  echo "[ERROR] python3 未安装，请先安装 Python 3.10+" >&2
  exit 1
fi

echo "[INFO] 使用 Python: $(python3 --version)"

if [ ! -d "$VENV_DIR" ]; then
  echo "[INFO] 创建虚拟环境: $VENV_DIR"
  python3 -m venv "$VENV_DIR"
else
  echo "[INFO] 虚拟环境已存在: $VENV_DIR"
fi

# shellcheck disable=SC1091
source "$VENV_DIR/bin/activate"

echo "[INFO] 升级基础打包工具"
python -m pip install --upgrade pip setuptools wheel

if [ -f "$ROOT_DIR/requirements.txt" ]; then
  echo "[INFO] 检测到 requirements.txt，开始安装依赖"
  pip install -r "$ROOT_DIR/requirements.txt"
else
  echo "[INFO] 未找到 requirements.txt，跳过依赖安装"
fi

echo "[DONE] 环境初始化完成。激活命令: source .venv/bin/activate"
