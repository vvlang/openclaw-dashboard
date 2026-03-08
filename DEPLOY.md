# 本机部署说明

## 快速启动

```bash
./start.sh
```

浏览器打开：**http://localhost:7001**

首次访问会进入**注册页面**，设置用户名和密码后登录。启动时终端会打印 **Recovery token**，请保存以便忘记密码时重置。

## 环境变量（可选）

在运行前设置，或编辑 `start.sh` 中的默认值：

| 变量 | 默认值 | 说明 |
|------|--------|------|
| `WORKSPACE_DIR` | `/Users/vvlang/clawd` | OpenClaw 工作区路径（MEMORY.md、会话等所在目录） |
| `OPENCLAW_DIR` | `~/.openclaw` | OpenClaw 配置目录 |
| `OPENCLAW_AGENT` | `main` | 要监控的 Agent ID |
| `DASHBOARD_PORT` | `7001` | 仪表盘端口（7000 易与 macOS Control Center 冲突） |

示例：

```bash
export WORKSPACE_DIR=/path/to/your/workspace
./start.sh
```

## 依赖

- **Node.js** v18+
- 已安装并配置 **OpenClaw**

无需 `npm install`，仪表盘为纯 Node.js。

## 安全说明

- 默认仅允许本机与 Tailscale 访问；从其他网络访问需 HTTPS 或设置 `DASHBOARD_ALLOW_HTTP=true`。
- 凭证与 MFA 等保存在 `$WORKSPACE_DIR/data/`（如 `credentials.json`），请勿暴露到公网。

详见官方 [README](https://github.com/tugcantopaloglu/openclaw-dashboard)。
