#!/bin/bash
# OpenClaw Dashboard 启动脚本
# 首次访问 http://localhost:7000 会进入注册页面，创建账号后登录；请保存启动时输出的 Recovery token。
cd "$(dirname "$0")"

export DASHBOARD_PORT="${DASHBOARD_PORT:-7001}"
export DASHBOARD_ALLOW_HTTP="${DASHBOARD_ALLOW_HTTP:-true}"
export WORKSPACE_DIR="${WORKSPACE_DIR:-/Users/vvlang/clawd}"
export OPENCLAW_DIR="${OPENCLAW_DIR:-$HOME/.openclaw}"
export OPENCLAW_AGENT="${OPENCLAW_AGENT:-main}"

echo "工作区: $WORKSPACE_DIR"
echo "OpenClaw: $OPENCLAW_DIR"
echo "Agent: $OPENCLAW_AGENT"
echo "端口: $DASHBOARD_PORT"
echo "---"
node server.js
