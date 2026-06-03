---
name: claude-memory-bootstrap
description: |
  为项目或工作区搭建 Claude Code 五层记忆系统（用户/项目/本地/规则）。
  产出符合 Less-is-More + 具体优于泛泛 + WHY/WHAT/HOW + 渐进式披露原则的
  CLAUDE.md 及配套文件。

  触发词:
  - "建记忆系统"
  - "写 CLAUDE.md"
  - "初始化 Claude 配置"
  - "这项目还没 CLAUDE.md,帮我建一个"
  - "整理项目规范给 Claude"
  - English: "set up a memory system", "help me write CLAUDE.md", "init a Claude config"

  > 注: 自动加载的 SKILL.md 是英文版,本文件是中文对照,方便人工阅读。
---

# Claude Code 五层记忆系统搭建 Skill

> 目标: 让 Claude 每次新会话都"过目不忘",同时不爆上下文预算。

---

## 触发后立即做的事

1. 用 `Read` / `ls` 盘点用户当前工作目录: 顶层条目、已有的 `CLAUDE.md` / `AGENTS.md` / `README.md` / `package.json` / `pyproject.toml` / 入口源文件。**不要凭空写**。
2. 检查 `~/.claude/CLAUDE.md` 是否已存在;存在就别覆盖,问用户要不要补充。
3. 检查目标目录是不是 git 仓库(`ls .git`);决定 `CLAUDE.local.md` 要不要加 `.gitignore`。
4. 评估**五层里缺哪几层**,只补缺的。

---

## 五层架构(Claude Code 官方)

| 层级 | 路径 | 装什么 | 体积上限 |
|---|---|---|---|
| 1. 企业策略 | `/Library/Application Support/ClaudeCode/CLAUDE.md`(macOS) | 公司安全 / 合规策略 | 个人用户跳过 |
| 2. 用户级 | `~/.claude/CLAUDE.md` | 跨所有项目的个人偏好(语言、缩进、测试策略、本人背景) | ~50 行 |
| 3. 项目级 | `<project>/CLAUDE.md`(进 git) | 团队共享项目知识(栈、约定、命令) | ~100 行 |
| 4. 本地级 | `<project>/CLAUDE.local.md`(**必须 gitignore**) | 本机才有的信息(测试账号、本地 URL、当前任务) | ~50 行 |
| 5. 规则目录 | `<project>/.claude/rules/*.md`(带 `paths:` 前置元数据) | 按文件路径条件加载 | 项目级 > 200 行时再用 |

加载顺序: 外层 → 内层。内层可**覆盖**外层。

---

## 四条编写原则(必须遵守)

### 原则 1: Less is More
每一行都会**每次对话都重新注入**。冗余是持续征税。
**自检**: 这条规则不写,Claude 也大概率会做对吗?是 → 删。

### 原则 2: 具体优于泛泛
- ❌ "请写出高质量的代码。"
- ✅ "用 `interface` 定义对象结构;禁止 `any`,使用 `unknown` + 类型守卫。"

### 原则 3: WHY / WHAT / HOW
关键规则跟一句 **WHY**。Claude 明白原理后,在文件没写到的相似场景里也会做出一致判断。

```markdown
- service 层只 `flush()`;commit + refresh 写在 route 里。
  **WHY**: route 是事务边界;service 复用时不能提前 commit 污染上层事务。
```

### 原则 4: 渐进式披露
用 `@path/to/doc.md` 引用,不要把详情文档粘进 CLAUDE.md。
主文件保持轻量,Claude 需要细节时再加载子文档。

---

## 标准工作流

### Step 1: 扫描

```bash
ls -la <target>/
find <target> -maxdepth 3 \( -name "CLAUDE*.md" -o -name "AGENTS.md" -o -name "DESIGN.md" -o -name "spec.md" \) 2>/dev/null
test -f ~/.claude/CLAUDE.md && echo "user-level exists" || echo "user-level MISSING"
test -d <target>/.git && echo "is git repo" || echo "not git"
```

### Step 2: 用户级(如果缺)

用 `AskUserQuestion` 收集偏好:

1. 回复语言(中文 / 英文 / 混合)
2. 回复语气(简洁 / 中等 / 详细)
3. 代码注释语言
4. 缩进偏好(2 / 4 / Tab)
5. 测试策略(从不主动 / 关键逻辑主动 / 总是主动)
6. 技术背景 —— 决定 Claude 要不要用类比讲解

按 `references/user-claude-template.md` 生成 `~/.claude/CLAUDE.md`。

### Step 3: 项目级

读项目骨架(`ls -la`、关键配置、入口源文件)。按 `references/project-claude-template.md` 生成 `<project>/CLAUDE.md`。**必填章节**:

1. 一句话项目定位
2. 启动必读(Claude 进会话先做的 2-3 件事)
3. 任务路由(仅多模块项目)
4. 技术栈(精简表格)
5. 硬约束(实测易错点,**每条带 WHY**)
6. 反模式(明确"不做 X")
7. 项目地图 + `@` 引用深读文件

### Step 4: 本地级(可选)

如果项目有测试账号、本地 URL、当前任务等本机信息,按 `references/local-claude-template.md` 生成 `<project>/CLAUDE.local.md`,然后:

```bash
# git 仓库才需要
test -d .git && {
  grep -q "^CLAUDE.local.md$" .gitignore 2>/dev/null || \
    printf "\n# Claude Code 本地记忆\nCLAUDE.local.md\n" >> .gitignore
}
```

### Step 5: 规则目录(仅项目级 > 200 行时)

把按文件类型 / 路径独立的规范拆到 `.claude/rules/<topic>.md`,加 `paths:` 前置元数据:

```markdown
---
paths:
  - "src/**/*.test.ts"
  - "tests/**/*.ts"
---
# 测试规范
...
```

---

## 验收清单(生成完之后逐项核对)

- [ ] 用户 / 项目 / 本地**每层只装该层职责**的内容
- [ ] 用户级 ≤ 50 行,项目级 ≤ 100 行,本地级 ≤ 50 行
- [ ] 关键硬约束都跟着 **WHY**
- [ ] 详情用 `@` 引用,没把子文档粘进来
- [ ] `CLAUDE.local.md` 已加入 `.gitignore`(如果是 git 仓库)
- [ ] 没"请写出高质量代码"空话
- [ ] 没 Claude 默认就会做对的内容
- [ ] 反模式章节 ≥ 3 条"明确不做"

---

## 常见错误

| 错误 | 怎么改 |
|---|---|
| 把测试账号写进进 git 的 `CLAUDE.md` | 挪到 `CLAUDE.local.md` + 加 gitignore |
| 把"用中文回复"写进项目级 | 挪到 `~/.claude/CLAUDE.md`(跨项目偏好) |
| 在多项目工作区根目录加 Makefile | 不加。工作区不是仓库,命令在子项目里 |
| 写"代码应该可读"这种泛泛之谈 | 删掉,或改成具体规则 |
| 列每个目录每个文件的功能 | 删掉,`ls` 能看见的事不写 |

---

## 参考模板(在 `references/` 目录)

- `user-claude-template.md`(+ `.zh-CN.md`) —— `~/.claude/CLAUDE.md` 模板
- `project-claude-template.md`(+ `.zh-CN.md`) —— `<project>/CLAUDE.md` 模板
- `local-claude-template.md`(+ `.zh-CN.md`) —— `<project>/CLAUDE.local.md` 模板
- `skill-creation-checklist.md`(+ `.zh-CN.md`) —— 把别的工作流打包成 Skill 的检查清单

---

## 维护建议

- 用 1-2 周后回头审一遍: 哪些规则 Claude **从来没违反过**?那条删了不损失什么 —— 它没在赚上下文成本。
- Claude 主动违反过的规则要**加 WHY** 或更具体的反例,否则下次还会违反。
- 业务规则变化(公式、阈值、组织变动)时,先改源头文档(PDF / spec),再同步到 `CLAUDE.md`,最后跑代码确认没漂移。
