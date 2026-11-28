**Email:** bojue.math@gmail.com\
**Version:** 1.0.4\
**Last Updated:** 2026-11-28 18:54:39

# Booklet 编辑规范

## 适用范围与阅读入口

- 本文件适用于整个仓库. 进入有独立指令的主题目录前, 先查阅该目录的 `AGENTS.md`.
- 编辑前查阅根目录 [README.md](README.md), 确认相关手册的正文入口和内容状态. [文档架构协议](https://github.com/bojuewang/engineering-dictionary/blob/main/protocols/documentation-architecture.md)

## 目录结构

- 文件与目录命名遵循 "工程词典" 的协议. 外部工具规定的名称 (如作用域指令文件 `AGENTS.md`) 及第三方资料原名适用命名例外. [文件命名](https://github.com/bojuewang/engineering-dictionary/blob/main/protocols/file-naming.md) | [目录命名](https://github.com/bojuewang/engineering-dictionary/blob/main/protocols/directory-naming.md)
- 新增一册时使用 `<topic>/booklet.md` 作为正文入口, 首次加入插图时再创建 `<topic>/figures/`.
- 主题目录使用小写 ASCII 字母和数字, 词段之间使用单个连字符. 图文件主名使用相同字符, 需要分隔语义字段时使用 `__`, 扩展名使用与实际格式相符的小写形式.
- 路径各级应避开空格, 控制字符, Windows 保留字符和设备名, 以及末尾句点. 核对同级名称忽略大小写后仍可区分. [路径可移植性](https://github.com/bojuewang/engineering-dictionary/blob/main/protocols/file-naming.md#path-portability)
- 新增一册时同步更新根目录 `README.md` 的总索引, 直接链接该册的正文入口并标注内容状态.

## 阅读指南

- 配套阅读指南统一使用 `<topic>/reading-guide.md`, 并在总索引中以 "阅读指南" 链接. 指南链接本册正文, 可收录主题概览, 延伸读物及阅读进度.
- 用户用自然语言提出 "给 Numerical PDEs 加个阅读指南" 或 "为这册创建阅读指南" 等请求时, 根据总索引中的册名或当前上下文定位手册. 仅在无法唯一确定目标时询问用户.
- 初始化时先阅读本册 `booklet.md` 和适用的 `AGENTS.md`, 再创建 `reading-guide.md`. 使用 `1.0.0` 作为初始版本, 标题写作 "册名 阅读指南", 提供指向本册正文的相对链接, 并根据正文或提纲写简短的主题概览. 根据已有资料补充阅读建议, 延伸读物或阅读进度, 并在根目录 `README.md` 的对应条目加入链接.
- 若指南已经存在, 保留已有内容, 补齐缺失的正文入口或概览, 并核对总索引链接.
- 更新有阅读指南的手册时, 同步核对并更新指南中受影响的正文入口, 主题概览和阅读建议. 有明确的阅读进度时, 更新章节和页码.
- 用户提交的截图或文件若仅用作更新阅读指南的来源, 在写入并核对 `reading-guide.md` 后, 清除本次为该更新而存放在工作区的临时副本. 保留原始附件, 仓库已有资料以及指南仍引用的文件.

## 文档页首和版本

- 每份 Markdown 文档在标题前依次写入三行, 字段名加粗. `Email` 固定为 `bojue.math@gmail.com`, `Version` 使用 `MAJOR.MINOR.PATCH` 格式, `Last Updated` 记录实际修改的当地日期和时间, 使用 24 小时制 `YYYY-MM-DD HH:mm:ss`. [文档布局](https://github.com/bojuewang/engineering-dictionary/blob/main/SPECIFICATION.md#document-layout)
- 首次登记版本使用 `1.0.0`. 页首版本省略 `v` 前缀, `MAJOR` 不补零, `MINOR` 和 `PATCH` 各占一位. 每次更新将 `PATCH` 加 1, 同日更新也递增. `PATCH` 满 10 时归零并将 `MINOR` 加 1, `MINOR` 满 10 时归零并将 `MAJOR` 加 1. [文档修订版本](https://github.com/bojuewang/engineering-dictionary/blob/main/protocols/versioning.md#document-revision-version)
- 日常工作文件使用稳定文件名, 由 `Git` 记录修订历史. 提交, 创建发布标签, 推送和发布需维护者授权. [版本管理协议](https://github.com/bojuewang/engineering-dictionary/blob/main/protocols/versioning.md)

## Markdown 语法与标点

- 使用 `GitHub Flavored Markdown` (`GFM`) 语法编写 Markdown 文档. [GitHub Flavored Markdown 规范](https://github.github.com/gfm/)
- 正文统一使用英文半角标点, 包括中文正文. 直接引文, 代码和公式保留原有标点与符号.

## 术语与关键词

- 英文术语, 关键词, 缩写和字段名使用 Markdown 行内代码格式, 例如 `distance correlation`, `dcor` 和 `rank_ic`.
- 中文术语和关键词使用英文双引号, 例如 "距离相关" 和 "参数估计".
- 中英文并列时, 写作 "距离相关" (`distance correlation`, `dcor`).

## 数学环境

- 数学公式沿用 LaTeX 记号, 使用美元符号定界.
- 独立公式使用双美元符号 `$$` 定界, 起止定界符各占一行.
- 行内公式使用单个美元符号 `$` 定界, 例如 `$\operatorname{dcor}(U,V)$`.
- 禁止使用带 `math` 标记的围栏代码块书写公式.
- 公式内使用显式 LaTeX 命令书写可能与 Markdown 语法冲突的符号. 星号下标写作 `h_{\ast}`, 以免裸星号被解析为强调标记.
- 可伸缩花括号写作 `\left\lbrace ... \right\rbrace`, 范数写作 `\lVert ... \rVert`, 以免 Markdown 消耗标点前的反斜杠.
- 修改公式后, 用 GitHub 的 `Preview` 检查受影响的行内公式和独立公式. 确认公式完整显示, 相邻正文的格式正常, 页面无 MathJax 报错. [GitHub 公式文档](https://docs.github.com/en/get-started/writing-on-github/working-with-advanced-formatting/writing-mathematical-expressions)

## 编辑核查

- 保留已有用户改动. 重命名现有路径时, 同步更新受影响的引用.
- 文本使用 `UTF-8`. 仓库内部使用大小写准确的相对链接, 引用外部标准时注明来源.
- 编辑后核对受影响的链接和锚点, 术语一致性, 命名及其例外, 以及文本编码. 汇报改动路径, 实际完成的检查及其限制. [仓库内容规范](https://github.com/bojuewang/engineering-dictionary/blob/main/SPECIFICATION.md#repository-content)
