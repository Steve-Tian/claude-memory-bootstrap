# claude-memory-bootstrap

> 一个 Claude Code Skill,帮你建立属于自己的 `CLAUDE.md` 记忆系统 —— 精简、分层、可执行。

**Languages:** [English](./README.md) · [中文](./README.zh-CN.md)

---

## 它解决什么问题

每次开一个新的 Claude Code 会话,Claude 都不记得:

- 你的项目用什么技术栈
- 你的代码风格和团队规范
- 那些你已经解释过 5 次的非显然陷阱
- "新功能"应该进哪个子项目

`CLAUDE.md` 是 Claude Code 内置的持久记忆系统,可以解决这个问题。但大多数人随手写一份就完事 —— 500 行空话("写整洁的代码")、没有分层、没有触发条件、个人偏好和项目规则混在一起。每次会话都付全额上下文成本。

本 Skill 教 Claude **怎么帮你建一个好的记忆系统**,任何项目都能用。内置:

- 官方五层架构(企业 / 用户 / 项目 / 本地 / 规则)
- 四条核心原则:**Less is More**、**具体优于泛泛**、**WHY/WHAT/HOW**、**渐进式披露**
- 标准工作流 —— 你说"帮我建记忆系统",Claude 知道按什么顺序做
- 每层的模板 + 体积上限

---

## 30 秒上手

```bash
git clone https://github.com/<your-username>/claude-memory-bootstrap.git
cd claude-memory-bootstrap
./install.sh
```

`install.sh` 把 skill 复制到 `~/.claude/skills/claude-memory-bootstrap/`。之后在任何 Claude Code 会话里说:

> "帮我建记忆系统"

或者

> "帮我写 CLAUDE.md"

Claude 会触发这个 skill,扫描你的项目,问几个偏好问题,然后在正确的层级生成正确的文件。

---

## Skill 干的事(5 步)

1. **扫描** —— 盘点现有的 `CLAUDE*.md`、`AGENTS.md`、`README.md`、构建工具、git 状态。
2. **评估差距** —— 五层里缺哪几层?哪层超体积?
3. **询问偏好** —— 语言、代码风格、测试策略、缩进、技术背景。
4. **生成** —— 只补缺的层,按层的体积上限控制。
5. **核对** —— 跑验收清单(体积合格?WHY 标签到位?`.gitignore` 配置好?具体而非泛泛?)。

Skill **不会覆盖**已有的 `CLAUDE.md`,会先问。**不会把敏感信息**写进进 git 的文件。**不会写空话**,比如"使用有意义的变量名"。

---

## 五层记忆架构

Claude Code 按层级加载记忆,外层先加载、为内层提供基础;内层可以**覆盖**外层。

| 层级 | 路径 | 装什么 | 体积上限 |
|---|---|---|---|
| 1. 企业策略 | `/Library/Application Support/ClaudeCode/CLAUDE.md`(macOS) | 公司安全 / 合规策略 | 个人用户跳过 |
| 2. 用户级 | `~/.claude/CLAUDE.md` | 跨所有项目的个人偏好(语言、缩进、测试策略) | ~50 行 |
| 3. 项目级 | `<project>/CLAUDE.md` | 团队共享的项目知识(栈、约定、命令) | ~100 行 |
| 4. 本地级 | `<project>/CLAUDE.local.md`(**必须 gitignore**) | 本机才有的信息(测试账号、本地 URL、当前任务) | ~50 行 |
| 5. 规则目录 | `<project>/.claude/rules/*.md`(带 `paths:` 前置元数据) | 按文件路径条件加载 | 项目级 > 200 行时再用 |

**层级混用是最常见的错误**。"中文回复"该在第 2 层,不该在第 3 层。"管理员密码 123456"该在第 4 层,不该在第 3 层。Skill 帮你把它们分开。

---

## 四条编写原则(为什么你的 CLAUDE.md 应该短)

### 1. Less is More

每一行都会**每次对话都重新注入**。冗余不是免费的 —— 是持续征税。
自检问题:*这条规则我不写,Claude 也会做对吗?* 会 → 删。

### 2. 具体优于泛泛

❌ "请写出高质量的代码。"
✅ "用 `interface` 定义对象结构,禁止 `any`,使用 `unknown` + 类型守卫。"

### 3. WHY / WHAT / HOW

关键规则跟一句 **WHY**。Claude 明白原理后,在没写进 CLAUDE.md 的相似场景里也会做出一致判断 —— 这才是记忆文件的长期价值。

```markdown
- service 层只 `flush()`;commit + refresh 写在 route 里。
  **WHY**: route 是事务边界,service 复用时不能提前 commit 污染上层事务。
```

### 4. 渐进式披露

用 `@path/to/doc.md` 引用,不要把大文档粘进 CLAUDE.md。主文件保持轻量,Claude 需要细节时再加载子文档。

---

## 仓库结构

```
claude-memory-bootstrap/
├── README.md              ← 英文版(本仓库 GitHub 主页)
├── README.zh-CN.md        ← 你正在看的
├── LICENSE                ← MIT
├── CHANGELOG.md
├── SKILL.md               ← Skill 入口,Claude Code 自动加载
├── SKILL.zh-CN.md
├── install.sh             ← 复制到 ~/.claude/skills/
├── references/            ← Claude 生成内容时参考的模板
│   ├── user-claude-template.md       (+.zh-CN.md)
│   ├── project-claude-template.md    (+.zh-CN.md)
│   ├── local-claude-template.md      (+.zh-CN.md)
│   └── skill-creation-checklist.md   (+.zh-CN.md)
└── examples/              ← 案例(已脱敏)
    └── case-saas-monorepo.md         (+.zh-CN.md)
```

---

## 什么时候**不**用这个 skill

- 下周就要删的一次性脚本。
- 只有你一个人写、AI 工具只是偶尔用一下的项目。
- 已经有一份你满意的 `CLAUDE.md`(skill 会检测到,不会覆盖)。

---

## 贡献

Issue 和 PR 欢迎。特别需要:

- 更多语言翻译(日 / 韩 / 西班牙文等)。
- 没覆盖的栈案例(Rust + Tauri、Elixir + Phoenix 等)。
- Skill 工作流遗漏或输出不达标的案例报告。

---

## 致谢

本 Skill 站在两类工作之上:

- Claude Code 官方记忆系统文档(五层架构的源头)。
- 黄佳《Claude Code 工程化实战》(极客时间)—— Less is More / 具体优于泛泛 / WHY-WHAT-HOW / 渐进式披露四原则的提炼来自这门课。
- 真实多项目 monorepo 工作流实操(脱敏后见 `examples/`)。

---

## License

[MIT](./LICENSE)
