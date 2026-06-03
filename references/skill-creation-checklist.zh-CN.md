# 把工作流 / 视角打包成 Skill —— 检查清单

> 当用户说"把这个流程 / 角色打包成 Skill"时,按本清单做。
> Skill 与 CLAUDE.md 的区别:
> - **CLAUDE.md** 每次都加载。
> - **Skill** 按需触发,根据 `description` 匹配用户请求。
>
> 适合做成 Skill 的:复杂工作流、专业视角扮演、偶尔才用的方法论。

---

## Skill 文件结构

```
skills/<skill-name>/
├── SKILL.md              # 主文件,带 frontmatter 触发条件
└── references/           # 可选:Skill 触发后才读取的细节文档
    ├── <ref1>.md
    └── <ref2>.md
```

## SKILL.md 必有的 frontmatter

```yaml
---
name: <skill-name>                   # 短横线分隔小写
description: |
  <两三句话讲清楚这个 Skill 做什么。>
  当用户提到「<触发词 1>」「<触发词 2>」「<触发词 3>」时使用。
---
```

**`description` 字段是触发器**。Claude Code 用它判断"用户当前的请求是否匹配这个 Skill"。所以:

- ✅ 列具体的触发词(用户真实可能说的话)
- ✅ 说明 Skill 的适用场景(什么时候用 vs 什么时候不用)
- ❌ 不写营销话术("最强大的 X")

---

## SKILL.md 正文应包含

1. **触发后立即做的事**(前 3-5 步骤,具体到工具调用)
2. **核心方法论**(这个 Skill 区别于"Claude 默认行为"的关键点)
3. **标准工作流**(Step 1 / 2 / 3 分步骤)
4. **验收清单**(生成完之后核对什么算合格)
5. **常见错误**(前几次用 Skill 容易犯的错)
6. **参考文档清单**(指向 `references/` 里的文件)

---

## 验收 Skill 是否合格

- [ ] frontmatter 的 `description` 列了 ≥3 个具体触发词
- [ ] "触发后立即做的事"不超过 5 步,每步都能直接执行
- [ ] 有明确的"什么时候**不**用这个 Skill"
- [ ] 大文档放在 `references/` 而不是 SKILL.md 本身(渐进式披露)
- [ ] SKILL.md 主文件 < 200 行
- [ ] 提供了至少一个具体的使用示例

---

## 命名规范

- Skill 目录名用**短横线分隔小写**:`claude-memory-bootstrap`、`prd-from-pdf`
- 名字应描述**做什么**,不是**是什么**:
  - ✅ `prd-from-pdf`、`migration-author`、`brand-color-checker`
  - ❌ `helper`、`utils`、`my-tool`

---

## 把 CLAUDE.md 里的内容**抽**成 Skill 的判据

如果 CLAUDE.md 里的某段内容满足以下任一条件,**应抽到 Skill**:

- 只在特定场景下才需要(不是每个任务都用)
- 内容超过 30 行
- 是完整的工作流(有步骤、有验收)
- 是某个专业视角 / 角色扮演(如"用 X 的视角看问题")
- 多个项目都可能用到,但不属于任一项目专有

CLAUDE.md 留**每次都需要**的东西,Skill 装**偶尔需要**的东西。
