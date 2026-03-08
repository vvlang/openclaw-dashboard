<img width="2752" height="1536" alt="header" src="https://github.com/user-attachments/assets/f9287e6d-7db3-44e0-9a95-3bf8020f3b19" />

# OpenClaw Agent 仪表盘

[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](https://opensource.org/licenses/MIT)
[![Node.js](https://img.shields.io/badge/Node.js-v18+-green.svg)](https://nodejs.org/)
[![OpenClaw](https://img.shields.io/badge/OpenClaw-Compatible-purple.svg)](https://openclaw.dev)

面向 OpenClaw Agent 的实时监控仪表盘。会话管理、API 用量、成本查看、记忆文件与系统健康一屏掌握。

![Dashboard Preview](docs/screenshot.png)

**中文版说明。** English: [README.md](README.md) · 更新说明: [RELEASE_NOTES.zh-CN.md](RELEASE_NOTES.zh-CN.md)

## 📸 截图

| 概览 | 会话 | 成本 |
|------|------|------|
| ![Overview](docs/overview.png) | ![Sessions](docs/sessions.png) | ![Costs](docs/costs.png) |

| 用量限制 | 实时动态 | 日志 |
|----------|----------|------|
| ![Limits](docs/limits.png) | ![Feed](docs/feed.png) | ![Logs](docs/logs.png) |

## ✨ 功能

- 🤖 **会话管理** — 查看全部 Agent 会话及实时状态
- 📊 **用量限制** — Claude / Gemini 滚动窗口用量监控
- 💰 **成本分析** — 按模型、会话、时间维度的花费明细
- ⚡ **实时动态** — 跨会话的 Agent 消息流
- 🧠 **记忆查看** — MEMORY.md、HEARTBEAT.md、每日笔记
- 📁 **文件管理** — 工作区文件、技能与配置的查看与编辑（带安全加固）
- 📈 **系统健康** — CPU、内存、磁盘、温度与迷你趋势图
- 🔄 **服务控制** — 重启 OpenClaw、仪表盘等快捷操作
- 📋 **日志查看** — 系统与服务日志，支持自动刷新
- ⏰ **定时任务** — 查看、启用/禁用、手动触发 Cron
- 🌐 **Tailscale** — 状态、IP、对端节点
- 🎯 **活动热力图** — 近 30 天使用高峰
- 🔥 **连续活跃** — 每日活跃连续天数
- 🔍 **会话搜索与筛选** — 按状态、模型、日期与关键词
- 🎨 **深色/浅色主题** — 一键切换，偏好持久化
- ⌨️ **键盘快捷键** — 1–9、Space、/、Esc、?
- 📱 **移动端适配** — 手机与平板可用
- 🔔 **浏览器通知** — 用量接近限制时提醒
- 📊 **时间线** — 会话活动时间线
- 💾 **Git 活动** — 各仓库最近提交
- 🎛️ **Claude 用量抓取** — 从 Claude Code CLI 拉取真实用量
- 🔷 **Gemini 用量** — 按模型查看 Google Gemini 用量
- 🔀 **提供商切换** — 概览卡片切换 Claude / Gemini
- 📊 **按模型选择** — 选择要展示的模型/窗口（Opus、Sonnet、Pro、Flash 等）
- 🔄 **自动刷新** — 每 5 秒更新数据
- 🌟 **累计统计** — 首会话以来的总 Token、消息、花费
- 📈 **健康历史** — 24 小时 CPU、内存、温度、磁盘趋势
- 🎯 **快捷操作** — 更新、清理、重启等一键维护
- 🍎 **macOS** — 支持 macOS 系统统计与服务
- 🛡️ **系统安全** — UFW、端口、fail2ban、SSH 日志、安全审计（需再次验证）
- ⚙️ **配置编辑** — 编辑 OpenClaw 配置，JSON 校验、自动备份、网关重启（需再次验证）
- 🐳 **Docker** — 容器与镜像列表，启停、重启、清理
- 🔔 **通知中心** — 审计事件与未读角标
- 🔐 **用户名/密码** — PBKDF2 哈希注册与登录
- 🔑 **TOTP 双因素** — 可选 MFA（兼容 Google Authenticator）
- 💾 **记住我** — 仅本次会话或 3 小时持久登录
- 🛡️ **安全加固** — HSTS、CSP、限速、审计日志
- 📦 **依赖极少** — 纯 Node.js，无需数据库与 npm。可选：`jq`（Docker 页）、`tmux`+`python3`（Claude 用量抓取）、`docker`（Docker 管理）

## 🚀 快速开始

```bash
# 克隆仓库
git clone https://github.com/vvlang/openclaw-dashboard.git
cd openclaw-dashboard

# 设置 OpenClaw 工作区路径（可选，未设置则自动检测）
export WORKSPACE_DIR=/path/to/your/openclaw/workspace

# 启动仪表盘
node server.js
```

或使用脚本（默认端口 7001、允许局域网 HTTP）：

```bash
./start.sh
```

浏览器访问 `http://localhost:7001`（若未改端口）。首次访问为**注册页**，创建用户名与密码后登录。

## 📦 安装

### 环境要求

- **Node.js** v18 及以上（`node --version`）
- 已安装并运行 **OpenClaw**
- **Systemd**（可选，用于 Linux 服务安装）

#### 可选依赖

| 工具 | 用途 | 安装 |
|------|------|------|
| `jq` | Docker 管理页 | `sudo apt install jq` |
| `tmux` | Claude 用量抓取 | `sudo apt install tmux` |
| `python3` | Claude 用量解析 | 一般已预装 |
| `docker` | Docker 管理页 | [docs.docker.com](https://docs.docker.com/engine/install/) |

### 手动安装

1. **克隆仓库**
   ```bash
   git clone https://github.com/vvlang/openclaw-dashboard.git
   cd openclaw-dashboard
   ```

2. **配置环境**（可选）
   ```bash
   export DASHBOARD_PORT=7001
   export WORKSPACE_DIR=/path/to/your/workspace
   export OPENCLAW_DIR=$HOME/.openclaw
   export OPENCLAW_AGENT=main
   export DASHBOARD_ALLOW_HTTP=true   # 允许局域网 HTTP（可选）
   ```

3. **启动服务**
   ```bash
   node server.js
   ```
   终端会输出：
   ```
   🔑 Recovery token: xxxxx...
   ```
   **请保存恢复令牌**，忘记密码时用于重置。

4. **访问仪表盘**  
   打开 `http://localhost:7001` 并注册/登录。

### Systemd 服务（install.sh）

以系统服务运行并开机自启：

```bash
sudo ./install.sh
```

将创建 `agent-dashboard.service` 并配置工作区与恢复令牌。查看日志：

```bash
journalctl -u agent-dashboard -f
```

### 环境变量

| 变量 | 说明 | 默认 |
|------|------|------|
| `DASHBOARD_PORT` | 服务端口 | `7001`（本仓库默认，避免与 macOS Control Center 占用的 7000 冲突） |
| `DASHBOARD_TOKEN` | 忘记密码时的恢复令牌 | 启动时自动生成 |
| `WORKSPACE_DIR` | OpenClaw 工作区路径 | `$OPENCLAW_WORKSPACE` 或当前目录 |
| `OPENCLAW_DIR` | OpenClaw 配置目录 | `~/.openclaw` |
| `OPENCLAW_AGENT` | 要监控的 Agent ID | `main` |
| `DASHBOARD_ALLOW_HTTP` | 是否允许非本机 HTTP（如局域网） | `false`，本仓库 `start.sh` 默认 `true` |

示例：

```bash
DASHBOARD_PORT=8080 node server.js
DASHBOARD_TOKEN=my_secret_token node server.js
WORKSPACE_DIR=/mnt/data/openclaw node server.js
```

## 🔐 认证

仪表盘使用**用户名 + 密码**与服务端会话认证。

### 首次注册

1. 访问仪表盘地址（如 `http://localhost:7001`）
2. 在注册页填写用户名与密码
3. 点击**创建账号**
4. 使用新账号登录

### 登录

- 输入**用户名**和**密码**
- 可选勾选**「记住我」**，保持 3 小时登录（localStorage）
- 不勾选则关闭浏览器后会话失效（sessionStorage）

### 密码安全

- **PBKDF2** — 10 万次迭代、SHA-512、随机盐
- **服务端会话** — 密码不存浏览器，仅会话令牌
- **时序安全比较** — 降低验证过程被侧信道利用的风险

### 限速

- **5 次登录失败** → 软锁定 15 分钟
- **20 次失败** → 硬锁定（需重启服务）
- 限速为内存状态，重启服务后清零

## 🔑 双因素认证（MFA）

支持 TOTP 双因素认证。

### 启用 MFA

1. 登录仪表盘
2. 进入侧栏 **安全** 页
3. 点击 **启用 MFA**
4. 用验证器应用（如 Google Authenticator、Authy）扫描二维码
5. 输入应用中的 **6 位验证码** 完成验证
6. MFA 即生效

### 使用 MFA

启用后每次登录需：用户名、密码 + **6 位 TOTP 验证码**。验证码每 30 秒刷新，仪表盘接受 ±1 个时间窗口以兼容时钟偏差。

### 关闭 MFA

在 **安全** 页点击 **关闭 MFA**，输入当前 6 位验证码确认。

### 无法使用验证器时重置 MFA

1. SSH 登录服务器
2. 清除 MFA 密钥（路径按实际工作区修改）：
   ```bash
   node -e "const fs=require('fs');const c=JSON.parse(fs.readFileSync('/root/clawd/data/credentials.json','utf8'));delete c.mfaSecret;fs.writeFileSync('/root/clawd/data/credentials.json',JSON.stringify(c,null,2));console.log('MFA cleared')"
   ```
3. 重启仪表盘：`systemctl restart agent-dashboard`
4. 仅用用户名与密码登录后，可重新启用 MFA

## 🔓 找回密码

### 忘记密码

1. 在登录页点击 **忘记密码？**
2. 输入**恢复令牌**（见下文「如何找到恢复令牌」）
3. 设置**新密码**
4. 使用新密码登录

### 如何找到恢复令牌

恢复令牌（`DASHBOARD_TOKEN`）在服务启动时打印，也可从以下位置查看：

- **服务日志**：`journalctl -u agent-dashboard | grep "Recovery token"`
- **Systemd 配置**：`cat /etc/systemd/system/agent-dashboard.service.d/override.conf` 中的 `Environment=DASHBOARD_TOKEN=...`
- **环境变量**：若手动设置，`echo $DASHBOARD_TOKEN`

### 登录后修改密码

在 **安全** 页输入当前密码与新密码，点击 **修改密码**。修改后其他会话会失效。

### 完全重置账号

若无法登录且无法使用恢复令牌：

1. SSH 登录服务器
2. 删除凭证文件（路径按实际修改）：`rm /root/clawd/data/credentials.json`
3. 重启仪表盘：`systemctl restart agent-dashboard`
4. 再次访问仪表盘，将出现注册页，重新创建账号

**注意：** 会删除用户名、密码与 MFA 设置，记忆文件与审计日志不受影响。

## 🛡️ 安全特性

- PBKDF2 密码哈希、时序安全比较、服务端会话
- 登录限速（5 次软锁 / 20 次硬锁）
- 非 localhost/Tailscale 默认要求 HTTPS（可设 `DASHBOARD_ALLOW_HTTP=true` 放行 HTTP）
- 安全头：HSTS、CSP、X-Frame-Options、X-Content-Type-Options、X-XSS-Protection
- 审计日志写入 `data/audit.log`（约 10MB 轮转）
- CORS 同源、请求体验证、写入前自动备份

## 🌐 网络与访问方式

建议仅在**本机或 Tailscale** 使用：

1. **本机** — `http://localhost:7001`
2. **Tailscale** — `http://100.x.x.x:7001`（Tailscale 网段免 HTTPS 强制）
3. **局域网** — 使用 HTTPS 或设置 `DASHBOARD_ALLOW_HTTP=true`

**不要直接暴露到公网。** 若需从外网访问，请使用反向代理 + HTTPS 或 VPN（如 Tailscale）。

## 🛠️ 常见问题

- **「失败次数过多」** — 等待约 15 分钟或重启服务：`systemctl restart agent-dashboard`
- **修改密码后无法登录** — 使用登录页 **忘记密码？** + 恢复令牌重新设置密码
- **MFA 验证码无效** — 检查设备时间是否自动同步；可等 30 秒试下一个码；仍不行则按上文重置 MFA
- **仪表盘打不开** — 检查 `systemctl status agent-dashboard`、`journalctl -u agent-dashboard -n 50`、端口是否被占用
- **「需要 HTTPS」** — 通过 localhost 或 Tailscale 访问，或设置 `DASHBOARD_ALLOW_HTTP=true`
- **更新后白屏** — 强制刷新（Ctrl+Shift+R / Cmd+Shift+R）或清除该站点缓存

## 📡 API 概览

需认证的请求请使用请求头：`Authorization: Bearer <sessionToken>`。

### 无需认证

- `GET /api/auth/status` — 认证状态
- `POST /api/auth/login` — 登录（若启用 MFA 需带 TOTP）
- `POST /api/auth/register` — 注册（仅当尚无凭证时可用）
- `POST /api/auth/reset-password` — 用恢复令牌重置密码

### 需认证

- `GET /api/config`、`/api/sessions`、`/api/usage`、`/api/costs`、`/api/system`
- `GET /api/memory-files`、`/api/memory-file?path=...`
- `GET /api/key-files`、`/api/key-file?path=...`，`POST /api/key-file` 写入
- `GET /api/crons`，`POST /api/cron/<id>/toggle`、`/api/cron/<id>/run`
- `GET /api/logs?service=...&lines=...`
- `POST /api/action/<action>` — 快捷操作
- `POST /api/claude-usage-scrape`，`GET /api/claude-usage`
- `POST /api/gemini-usage-scrape`，`GET /api/gemini-usage`
- `GET /api/live` — SSE 实时消息流
- `GET /api/notifications?limit=...`
- `POST /api/reauth` — 敏感页再次验证
- `GET/PUT /api/openclaw-config`
- `GET /api/sys-security`、`GET /api/docker`、`POST /api/docker/action`
- `GET /api/services`、`POST /api/services/action`

## 📂 数据文件

仪表盘在工作区目录下存储（默认 `$WORKSPACE_DIR/data/`）：

| 文件 | 用途 |
|------|------|
| `credentials.json` | 用户名、密码哈希、MFA 密钥 |
| `audit.log` | 审计日志（约 10MB 轮转） |
| `health-history.json` | 健康趋势数据 |
| `claude-usage.json` / `gemini-usage.json` | 最近抓取的用量 |

## 🔗 与 OpenClaw 的集成

- **会话** — `$OPENCLAW_DIR/agents/$AGENT_ID/sessions/`
- **Cron** — `$OPENCLAW_DIR/cron/jobs.json`
- **记忆文件** — `$WORKSPACE_DIR/MEMORY.md`、`HEARTBEAT.md`、`memory/*.md`
- **Git** — `$WORKSPACE_DIR/projects/*/`
- **健康历史** — `$WORKSPACE_DIR/data/health-history.json`

## ⌨️ 键盘快捷键

| 按键 | 功能 |
|------|------|
| `1` | 概览 |
| `2` | 会话 |
| `3` | 成本 |
| `4` | 用量限制 |
| `5` | 记忆 |
| `6` | 文件 |
| `7` | 实时动态 |
| `8` | 日志 |
| `9` | 安全 |
| `Space` | 暂停/恢复动态（在实时动态页） |
| `/` | 聚焦搜索 |
| `Esc` | 关闭弹窗 |
| `?` | 显示快捷键帮助 |

## 📄 许可证

MIT License，详见 [LICENSE](LICENSE)。

## 🙏 致谢

- [OpenClaw](https://openclaw.dev)
- 界面与文档参考 [原版 openclaw-dashboard](https://github.com/tugcantopaloglu/openclaw-dashboard)

---

本仓库为汉化与本地化版本，基于 [Tuğcan Topaloğlu](https://github.com/tugcantopaloglu) 的 openclaw-dashboard 修改。
