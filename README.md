**Email:** bojue.math@gmail.com\
**Version:** 1.0.7\
**Last Updated:** 2026-11-30 02:48:18

# Booklets

这里收录数学, 统计学习和工程计算的手册和提纲. 下方索引标注各册的内容状态, 并列出已有的阅读指南. 智能体从 [AGENTS.md](AGENTS.md) 进入.

```mermaid
flowchart LR
    reader["读者"] --> readme["README.md"]
    readme --> index["手册索引"]
    index --> booklet["各主题的 booklet.md"]
    agent["智能体"] --> agents["AGENTS.md"]
    agents --> readme
    agents --> rules[".codex/AGENTS.md"]
    agents --> statistics["statistical-learning/AGENTS.md"]
    agents --> geometry["fake-projective-planes/AGENTS.md"]
    rules --> dictionary["工程词典的外部项目指南"]
    statistics --> experiments["statistical-learning/README__agents.md"]
```

[仓库编辑规范](.codex/AGENTS.md) · [统计学习指令](statistical-learning/AGENTS.md) · [假射影平面记号规范](fake-projective-planes/AGENTS.md) · [工程词典的外部项目指南](https://github.com/bojuewang/engineering-dictionary/blob/491ee67/README__agents.md#外部项目使用)

| 手册 | 内容状态 | 阅读指南 |
| --- | --- | --- |
| [Statistical Learning](statistical-learning/booklet.md) | 已有正文 | [阅读指南](statistical-learning/reading-guide.md) |
| [Algebraic Geometry](algebraic-geometry/booklet.md) | 已有正文 | — |
| [Fake Projective Planes](fake-projective-planes/booklet.md) | 已有正文 | — |
| [Programming](programming/booklet.md) | 提纲 | [阅读指南](programming/reading-guide.md) |
| [Terminal Benchmarks with Harbor](terminal-benchmarks-with-harbor/booklet.md) | 提纲 | — |
| [Numerical PDEs](numerical-pdes/booklet.md) | 提纲 | — |
| [Computational Topology](computational-topology/booklet.md) | 提纲 | — |
| [Highway CE](highway-ce/booklet.md) | 已有正文 | — |
| [多项式夹杂](polynomial-inclusions/booklet.md) | 已有正文 | — |

另见[知识提炼协议](knowledge-distillation.md).
