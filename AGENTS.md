**Email:** bojue.math@gmail.com\
**Version:** 1.0.0\
**Last Updated:** 2026-11-28 18:21:53

# Booklet 编辑规范

## 目录结构

- 文件与目录命名遵循 "工程词典" 的协议. 外部工具规定的名称 (如作用域指令文件 `AGENTS.md`) 及第三方资料原名适用命名例外. [文件命名](https://github.com/bojuewang/engineering-dictionary/blob/main/protocols/file-naming.md) | [目录命名](https://github.com/bojuewang/engineering-dictionary/blob/main/protocols/directory-naming.md)
- 新增一册时使用 `<topic>/booklet.md` 作为正文入口, 首次加入插图时再创建 `<topic>/figures/`.
- 主题目录和图文件名使用小写英文, 单词之间使用单个连字符.
- 新增一册时同步更新根目录 `README.md` 的总索引, 直接链接该册的正文入口并标注内容状态.

## 文档页首和版本

- 每份 Markdown 文档在标题前依次写入 `Email`, `Version` 和 `Last Updated`, 以本文件的页首为例. [文档布局](https://github.com/bojuewang/engineering-dictionary/blob/main/SPECIFICATION.md#document-layout)
- 首次登记版本使用 `1.0.0`. 每次修改时记录实际本地日期和时间, 并按跨月, 同月跨周, 同周跨日的优先级更新版本. 同一天修改时沿用当前版本. [文档修订版本](https://github.com/bojuewang/engineering-dictionary/blob/main/protocols/versioning.md#document-revision-version)
- 文本使用 `UTF-8`. 核对内部相对路径的大小写, 链接目标和适用的命名例外.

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
