<h1 align="center">agent-harness</h1>

<p align="center"><strong>可移植的 AI 编程 Agent 治理框架</strong></p>

<p align="center">
  同样的错误不要犯两次。把判断写进结构。
</p>

<p align="center">
  <strong>Language:</strong> <a href="README.md">English</a> · 简体中文
</p>

## 这是什么

一个用于控制 AI Agent 在你的开发环境中如何行为的治理框架。

不依赖 prompt 指令如"请不要重复错误"，而是使用**工程结构** — Agent 必须读取并遵循的文件、协议和注册表。

```
Agent = Model + Harness
```

模型提供推理能力。**Harness** 决定可靠性。

## 核心组件

| 组件 | 作用 |
|---|---|
| **AGENTS.md** | 根治理契约 — 路由、会话协议、工作协议 |
| **纠错注册表** | Append-only 的错误记录 (Pitfall) 和用户约束 (Constraint) |
| **执行车道** | 五级执行复杂度 — 始终选择最轻量的 |
| **会话协议** | Agent 在会话启动时遵循的六步检查表 |
| **任务合同** | 四角色模型 (Planner/Analyst/Executor/Verifier) + 硬边界 |
| **工作协议** | 八条规则，包括强制纠错捕获 |

## 快速开始

```bash
# 1. 克隆仓库
git clone https://github.com/watsonctl/agent-harness.git

# 2. 预览将要部署的内容
bash agent-harness/scripts/bootstrap.sh --dry-run

# 3. 部署到你的 home 目录
bash agent-harness/scripts/bootstrap.sh

# 4. 验证部署
bash agent-harness/scripts/lint.sh
```

部署后：
- `~/AGENTS.md` — 你的根治理契约
- `~/control/references/CORRECTIONS_REGISTRY.md` — 你的纠错注册表
- `~/control/GOVERNANCE.md` — 你的治理规则

## 仓库结构

```text
framework/     核心概念（模块化，每个概念一个文件）
templates/     可部署模板，含 {{变量}} 占位符
examples/      脱敏的真实案例
scripts/       Bootstrap 和 lint 工具
docs/          架构、适配指南、背景说明
```

## 反馈闭环

```
用户纠正 AI → Agent 修复 → 捕获到注册表 + 持久记忆
                                    │
              下次会话读取注册表 ◄──┘
                                    │
                 Agent 不再重犯 ◄───┘
```

这关闭了大多数 AI 设置中留下的缺口：纠正在会话结束后蒸发。

## 适用人群

使用 AI 编程 Agent（Claude、Gemini、Cursor、Copilot 等）且希望：
- Agent 被纠正后不再重犯
- 有结构化方式表达和执行约束
- 治理可移植，换机器也能用
- 框架可以分享给队友

## 相关项目

- [deepengram-harness](https://github.com/watsonctl/deepengram-harness) — Obsidian + Engram 知识治理框架

## 许可证

MIT
