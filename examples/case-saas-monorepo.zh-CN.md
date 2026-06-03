# 案例:某 SaaS 公司的多项目工作区

> 一个把本 Skill 应用到非平凡场景的全过程。下面用虚构公司"Acme SaaS"为例,
> 但结构和决策反映的是一次真实重构。

---

## 背景

"Acme SaaS"的一个独立开发者 / 小团队,在 `~/Desktop/projects/` 下持续累积了若干内部工具和副业项目:

```
~/Desktop/projects/         ← 不是 git 仓库,只是个目录
├── billing-platform/         (主产品,多模块,活跃开发)
├── customer-portal/          (已完成,维护中)
├── analytics-pipeline/       (数据工具)
├── archived-v1/              (历史版本,不要动)
├── marketing-site/           (Next.js 副业项目)
├── ebook-tools/              (文档生成脚本)
└── docs-and-notes/           (研究材料)
```

每个项目自己的栈、自己的约定、自己的状态。

**bootstrap 之前的痛点**:

- 每次新开 Claude Code 会话都要重新介绍栈 —— "我们用 FastAPI 不是 Express"连续说了 5 次。
- 用户说"加个功能",Claude 不知道该改 6 个项目中的哪个。
- 测试账号(`admin / admin123`)被误提交到项目 README 里。两次。
- 代码库里还有早期评估时留下的过时 `.cursorrules`,Claude 读了之后提议用错的栈。

---

## bootstrap 生成的内容

### 第 1 层:用户级(`~/.claude/CLAUDE.md`,38 行)

装跨**所有**项目的偏好:

- 用 [语言] 回复。
- 缩进 2 空格(Python 4 空格)。
- 注释用 [语言]。
- 不主动写测试,除了计费计算逻辑。
- 不主动 `git push`。
- 用日常类比解释 —— 用户非技术背景。

### 第 2 层:工作区级(`~/Desktop/projects/CLAUDE.md`,~80 行)

一个*路由*文件。工作区本身不是单个项目,所以这层的职责是:

1. **告诉 Claude 这不是 git 仓库**:别在这加 Makefile,别在这跑构建命令。
2. **任务路由表**:"用户说 X → 默认进项目 Y"。
3. **跨项目共用约定**:当*所有*内部工具用同一栈时,在这写一次。
4. **项目地图**:每个子项目一行,标注状态(活跃 / 参考 / 归档)。

### 第 3 层:每个项目(`<project>/CLAUDE.md`,各 60-100 行)

**活跃**项目(billing-platform、analytics-pipeline、customer-portal)每个都有自己的项目级文件:

- 带 WHY 的硬约束(如 "service 只 flush,route 才 commit —— 因为 route 是事务边界")。
- 该项目特有的反模式("不要在这写 Django 风格代码 —— 这是 FastAPI")。
- 完成前要跑的命令。
- 用 `@` 引用项目自己的 spec / design 文档。

**归档**的项目(archived-v1)只有 5 行 CLAUDE.md,内容是"已归档,新功能去 `billing-platform/`"。

### 第 4 层:本地级(`<project>/CLAUDE.local.md`,每个活跃项目 ~40 行)

装:

- 之前误提交到 README 的测试账号。
- 本地数据库路径。
- "当前任务"占位。

**bootstrap 脚本自动 gitignore**。

### 第 5 层:规则目录(暂不需要)

等 billing-platform 的 CLAUDE.md 涨过 200 行时,按模块的规则(发票格式、税费计算、订阅状态机)被拆到 `.claude/rules/*.md`,带 `paths:` 前置元数据,只在编辑匹配文件时加载。

---

## 节省的时间

bootstrap 之后,典型一周:

- 每次新会话省 ~15 分钟,以前要重新对齐上下文。
- 不再改错项目(Claude 第一次就路由对)。
- 测试账号不再进 git 历史。
- 那份过时的 `.cursorrules` 被标注"不可信",避免了"建议错栈"陷阱。

---

## bootstrap **没**做的事

- 没动 `ebook-tools/` 或 `docs-and-notes/` —— 它们是文档生成脚本,没有应用行为,加 CLAUDE.md 只增加开销不帮记忆。
- 没改 `marketing-site/` 现有设置 —— 这个副业项目已经有可用的 CLAUDE.md,Skill 检测到了,先问再改。
- 没把各项目的栈统一。每个项目保持自己的实际栈(可能和工作区默认不同),如实记录在自己的 CLAUDE.md 里。

---

## 一句话总结

重点不是把每个项目**统一化**。重点是用最少的文字让**每个项目的真实状况**对 Claude 可读,分层组织,让个人偏好不污染团队规则、团队规则不污染本机秘密。
