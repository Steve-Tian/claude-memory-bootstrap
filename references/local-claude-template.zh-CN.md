# 本地级 CLAUDE.md 模板（`<project>/CLAUDE.local.md`）

> **必须 gitignore**。装本机才有的临时信息。
> 体积上限 ~50 行,超了就归档 / 清理。

---

```markdown
# <项目名> — 本地工作笔记

> 本文件不进 git(已加入 `.gitignore`)。装本机才需要的信息。

---

## 测试账号

| 角色 | 账号 | 密码 |
|---|---|---|
| 管理员 | `<user>` | `<pwd>` |
| <其他角色> | `<user>` | `<pwd>` |

## 本地服务

- 后端：http://127.0.0.1:<port>（Swagger 在 `/docs`）
- 前端：http://127.0.0.1:<port>
- 数据库：`<path/to/db>`

## 本机环境

- Python 基线：<version>（见 `.python-version`）
- Node 基线：<version>（见 `.nvmrc`）
- venv / node_modules 路径：<path>

## 当前任务

- *（占位：完成阶段性工作后更新这里，方便下次会话续接）*
- 暂停点：<具体到哪一步>
- 下一步：<最小的下一动作>

## 常用命令

```bash
<频繁用的命令 1>
<频繁用的命令 2>
```

## 调试技巧

- <发现的一次性问题 + 绕过方案>
- <易踩的坑 + 处理方式>
```

---

## 创建后必做

```bash
# git 仓库才需要 gitignore
test -d .git && {
  grep -q "^CLAUDE.local.md$" .gitignore 2>/dev/null || {
    printf "\n# Claude Code 本地记忆（个人笔记、测试账号,不进 git）\nCLAUDE.local.md\n" >> .gitignore
    echo "Added CLAUDE.local.md to .gitignore"
  }
}
```

---

## 维护提示

- 完成的 todo 划掉后保留 1 周,之后删。
- "当前任务"只保留**最近一次**的暂停点;更早的记录归档到项目 docs。
- 文件超过 50 行就该裁了。长期不变的内容(测试账号)稳定保留,"当前任务"反复刷新。
