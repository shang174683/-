# 项目初始化说明

这个仓库目前是空白模板。为了便于后续开发，我已补充了一个通用的本地开发环境初始化方案（以 Python 为主），并提供一键脚本。

## 快速开始

```bash
bash scripts/setup_env.sh
```

执行后会自动完成：

1. 检查 Python3 是否可用
2. 创建虚拟环境 `.venv`
3. 升级 `pip/setuptools/wheel`
4. 如存在 `requirements.txt`，自动安装依赖

## 激活环境

```bash
source .venv/bin/activate
```

## 后续建议

- 需要固定依赖时，新增 `requirements.txt`
- 需要环境变量时，复制 `.env.example` 为 `.env` 并填写
- 常用命令可通过 `Makefile` 统一执行
