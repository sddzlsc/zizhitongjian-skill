# zztj-skill - 资治通鉴方法论 Skills

`zztj-skill` 是一套面向 AI 助手的历史决策方法论技能包，借鉴《资治通鉴》的叙事与治理视角，把“观势、审人、谋局、决断、复盘”转化为可执行的 AI 工作流，创业必备，人生重大决策必备。

## 快速开始

```bash
git clone <your-repo-url> zztj-skill
cd zztj-skill

# Claude Code（如果已安装）
claude --plugin-dir .

# 安装后自检
bash tests/validate.sh
```

## 在 Cursor 中使用

1. 将项目目录注册到 Cursor 插件目录（符号链接即可）：

```bash
ln -s /path/to/zztj-skill ~/.cursor/plugins/local/zztj-skill
```

2. 在对话中引用 skill 或命令文件：
- `@zztj-skill/skills/arming-chronicle/SKILL.md`
- `@zztj-skill/commands/situational-judgment.md`

## 方法体系

- `arming-chronicle`：总入口，先观事实再选方法
- `situational-judgment`：审时度势，识别阶段与主线
- `personnel-insight`：识人用人，评估关键角色
- `governance-balance`：统筹利害，平衡短中长期
- `risk-foresight`：前置风险，准备预案
- `strategic-patience`：稳步推进，避免急进冒险
- `lessons-ledger`：复盘得失，沉淀组织记忆
- `workflows`：按业务拓展/组织治理/复盘改进做流程编排

## 目录结构

```text
zztj-skill/
├── .claude-plugin/plugin.json
├── .cursor-plugin/plugin.json
├── commands/
├── hooks/
│   ├── hooks.json
│   ├── session-start
│   └── session-start.ps1
├── skills/
│   ├── arming-chronicle/SKILL.md
│   ├── situational-judgment/SKILL.md
│   ├── personnel-insight/SKILL.md
│   ├── governance-balance/SKILL.md
│   ├── risk-foresight/SKILL.md
│   ├── strategic-patience/SKILL.md
│   ├── lessons-ledger/SKILL.md
│   └── workflows/SKILL.md
└── tests/
    └── validate.sh
```

## 验证成功标准

运行 `bash tests/validate.sh` 并看到 `Validation passed.`。
