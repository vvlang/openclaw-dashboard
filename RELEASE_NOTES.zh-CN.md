# OpenClaw Dashboard v3.0.0 更新说明

## 🎨 界面与主题

### 🌙 深色/浅色主题切换
- 右上角（通知铃铛旁）一键切换
- 卡片、输入框、侧栏、弹窗全面适配
- 偏好通过 localStorage 持久化
- 浅色主题：白底卡片、柔和阴影与适配后的文字颜色

### 📱 崩溃计数标签
- 崩溃组件标题明确为「💥 Crashes」
- 数值旁标注「今日」「7 天」便于区分

### 📋 记忆文件折叠
- 概览页记忆文件默认只显示 5 条
- 「显示全部（X 个文件）↓」可展开完整列表

## 🛡️ 安全与系统

### 🛡️ 系统安全仪表盘
- 侧栏新增「系统安全」页
- 五块面板：UFW 规则、开放端口、fail2ban 状态、SSH 登录日志、OpenClaw 审计
- **需再次验证** — 访问前输入密码 + TOTP
- 命令输出经 HTML 转义，防止 XSS

### ⚙️ 配置编辑
- 在仪表盘内直接编辑 `openclaw.json`
- 保存前客户端 JSON 校验
- 覆盖前自动生成 `.bak.timestamp` 备份
- 保存后重启网关并带确认对话框
- **需再次验证**

### 🔒 再次验证门控
- 安全、系统安全、配置编辑页需密码 + TOTP 再次验证
- 每个浏览器会话验证一次
- 失败尝试记入审计日志

## 🐳 Docker 管理
- 侧栏新增「Docker」页
- 容器列表：状态（🟢/🔴）、镜像、端口
- 每容器支持启动/停止/重启（带确认）
- 镜像列表：仓库、标签、大小
- `docker system df` 概览
- 清理已停止容器与未使用镜像
- 容器 ID 仅允许 `[a-zA-Z0-9_.-]`（防注入）
- 仅允许白名单操作：start、stop、restart、prune-containers、prune-images

## 🔔 通知中心
- 铃铛图标打开近期审计事件面板
- 事件类型：登录、登出、再次验证、配置变更、Docker 操作、安全查看
- 未读角标，约 30 秒轮询
- 点击外部关闭面板
- 最后查看时间存入 localStorage

## 📊 系统监控

### 温度与磁盘趋势图
- TEMP、DISK 仪表增加迷你历史图（与 CPU、RAM 一致）
- 健康历史每 5 分钟记录 temp、disk
- 保留 24 小时（288 个采样点）

## 🔧 基础设施

### Claude CLI 用量抓取
- 仓库内含 `scripts/scrape-claude-usage.sh`、`scripts/parse-claude-usage.py`
- 使用持久 tmux 会话加快抓取
- 锁文件避免并发执行
- 修复：完整输入 `/usage` 而非 `/u` + 自动补全（适配 Claude CLI v2.1.69）

### install.sh 更新
- 移除基于 token 的认证说明（现为用户名/密码）
- 增加 jq、tmux 依赖检查
- 安装时将抓取脚本复制到工作区
- 更新首次配置说明

### 文档
- README 更新新功能与 API
- 增加可选依赖表
- 「无外部依赖」改为「依赖极少」
- 文档中补充约 10 个新 API 端点

## 🆕 新增 API 端点

| 端点 | 方法 | 说明 |
|------|------|------|
| `/api/reauth` | POST | 敏感页再次验证 |
| `/api/openclaw-config` | GET | 读取 OpenClaw 配置 |
| `/api/openclaw-config` | PUT | 保存配置并备份、重启网关 |
| `/api/sys-security` | GET | UFW、端口、fail2ban、SSH 日志 |
| `/api/docker` | GET | 容器、镜像、系统用量 |
| `/api/docker/action` | POST | 容器/镜像操作 |
| `/api/services` | GET | 列出 systemd 服务 |
| `/api/services/action` | POST | 启停/重启服务（白名单） |
| `/api/notifications` | GET | 审计事件 |

## ⬆️ 从 v2.x 升级

1. 拉取最新：`git pull origin main`
2. 安装可选依赖：`sudo apt install jq tmux`
3. 重启服务：`systemctl restart agent-dashboard`
4. 新页面会自动出现在侧栏
5. 若主题切换不显示，清除浏览器缓存（Ctrl+Shift+R）

---

*更早版本：v2.0.0（认证与安全加固）、v1.0.0（首次公开发布）*
