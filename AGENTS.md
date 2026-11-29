**Email:** bojue.math@gmail.com\
**Version:** 1.1.1\
**Last Updated:** 2026-11-28 22:10:15

# Booklet 编辑规范

## 适用范围与仓库约定

### 阅读入口

- 本文件适用于整个仓库. 进入有独立指令的主题目录前, 先查阅该目录的 `AGENTS.md`.
- 编辑前查阅根目录 [README.md](README.md), 确认相关手册的正文入口和内容状态. [文档架构协议](https://github.com/bojuewang/engineering-dictionary/blob/main/protocols/documentation-architecture.md)

### 目录结构

- 文件与目录命名遵循 "工程词典" 的协议. 外部工具规定的名称 (如作用域指令文件 `AGENTS.md`) 及第三方资料原名适用命名例外. [文件命名](https://github.com/bojuewang/engineering-dictionary/blob/main/protocols/file-naming.md) | [目录命名](https://github.com/bojuewang/engineering-dictionary/blob/main/protocols/directory-naming.md)
- 新增一册时使用 `<topic>/booklet.md` 作为正文入口, 并在根目录 `README.md` 总索引中直接链接正文入口, 标注内容状态. 首次加入插图时创建 `<topic>/figures/`.
- 主题目录使用小写 ASCII 字母和数字, 词段之间使用单个连字符. 图文件主名使用相同字符, 需要分隔语义字段时使用 `__`, 扩展名使用与实际格式相符的小写形式.
- 路径各级应避开空格, 控制字符, Windows 保留字符和设备名, 以及末尾句点. 核对同级名称忽略大小写后仍可区分. [路径可移植性](https://github.com/bojuewang/engineering-dictionary/blob/main/protocols/file-naming.md#path-portability)

### 阅读指南

- 配套阅读指南统一使用 `<topic>/reading-guide.md`, 并在总索引中以 `阅读指南` 为链接文本. 指南使用相对链接指向本册正文, 可收录主题概览, 延伸读物及阅读进度.
- 用户用自然语言提出「给 Numerical PDEs 加个阅读指南」或「为这册创建阅读指南」等请求时, 根据总索引中的册名或当前上下文定位手册. 仅在无法唯一确定目标时询问用户.
- 初始化时先阅读本册 `booklet.md` 和适用的 `AGENTS.md`, 再创建 `reading-guide.md`. 使用 `1.0.0` 作为初始版本, 标题写作 `册名 阅读指南`, 按上条建立正文链接和总索引条目, 根据正文或提纲写简短的主题概览. 根据已有资料补充阅读建议, 延伸读物或阅读进度.
- 若指南已经存在, 保留已有内容, 补齐缺失的正文入口或概览, 并核对总索引链接.
- 更新有阅读指南的手册时, 同步核对并更新指南中受影响的正文入口, 主题概览和阅读建议. 有明确的阅读进度时, 更新章节和页码.
- 用户提交的截图或文件若仅用作更新阅读指南的来源, 在写入并核对 `reading-guide.md` 后, 清除本次为该更新而存放在工作区的临时副本. 保留原始附件, 仓库已有资料以及指南仍引用的文件.

### 文档页首和版本

- 每份 Markdown 文档在标题前依次写入三行, 字段名加粗. `Email` 固定为 `bojue.math@gmail.com`, `Version` 使用 `MAJOR.MINOR.PATCH` 格式, `Last Updated` 记录实际修改的当地日期和时间, 使用 24 小时制 `YYYY-MM-DD HH:mm:ss`. [文档布局](https://github.com/bojuewang/engineering-dictionary/blob/main/SPECIFICATION.md#document-layout)
- 首次登记版本使用 `1.0.0`. 页首版本省略 `v` 前缀, `MAJOR` 不补零, `MINOR` 和 `PATCH` 各占一位. 每次更新将 `PATCH` 加 1, 同日更新也递增. `PATCH` 满 10 时归零并将 `MINOR` 加 1, `MINOR` 满 10 时归零并将 `MAJOR` 加 1. [文档修订版本](https://github.com/bojuewang/engineering-dictionary/blob/main/protocols/versioning.md#document-revision-version)
- 日常工作文件使用稳定文件名, 由 `Git` 记录修订历史. 提交, 创建发布标签, 推送和发布需维护者授权. [版本管理协议](https://github.com/bojuewang/engineering-dictionary/blob/main/protocols/versioning.md)

### 文件与引用

- 保留已有用户改动. 重命名现有路径时, 同步更新受影响的引用.
- 文本使用 `UTF-8`. 仓库内部使用大小写准确的相对链接, 引用外部标准时注明来源.

## 中文写作与术语格式

- 正文使用英文半角标点. 下列中文术语引号规则优先适用. 直接引文, 代码和公式保留原有标点与符号.
- 英文术语, 关键词, 缩写和字段名使用 Markdown 行内代码格式, 例如 `distance correlation`, `dcor` 和 `rank_ic`.
- 中文关键词和需要加引号的中文术语使用直角引号 `「」`, 例如「动力波」和「参数估计」.
- 中英文并列时, 写作「距离相关」(`distance correlation`, `dcor`).

## GitHub Markdown 与数学公式

- 使用 `GitHub Flavored Markdown` (`GFM`) 语法编写 Markdown 文档. [GitHub Flavored Markdown 规范](https://github.github.com/gfm/)
- 数学公式沿用 LaTeX 记号和美元符号定界. 禁止使用带 `math` 标记的围栏代码块. [GitHub 公式文档](https://docs.github.com/en/get-started/writing-on-github/working-with-advanced-formatting/writing-mathematical-expressions)

### 定界符与换行

- 简单行内公式用单个美元符号定界, 例如 `$s=0$`. 在 GitHub 文件页阅读的 Markdown 中, 新写或修改的行内公式含下标 `_`, 星号 `*` 或其他可能与 Markdown 冲突的字符时, 使用美元符号加反引号的写法.

  ```markdown
  这里 $`|\alpha|_{\mathsf g^{-1}}`$ 是协向量的对偶范数.
  在平面直角坐标下, $`(dH)^{\sharp_\delta}=\nabla H`$.
  以 $`\mathrm{II}_{ij}=\langle X_{ij},N\rangle`$ 为约定.
  ```

- 独立公式使用 `$$` 定界, 起止定界符各占一行, 块前后留空行. 矩阵, 列向量和多行推导使用块公式. 矩阵和列向量的每一行在源码中单独写一行, 用 `&` 分列, 用 `\\` 换行.
- 换行时不加可选行距, 禁止使用 `\[4pt]` 或 `\\[4pt]` 这类写法.

  ```markdown
  $$
  D^2 b =
  \begin{pmatrix}
  0 & \alpha \\
  \alpha & 0
  \end{pmatrix}.
  $$
  ```

### LaTeX 命令兼容性

- 公式内使用显式 LaTeX 命令书写可能与 Markdown 语法冲突的符号. 星号下标写作 `h_{\ast}`, 以免裸星号被解析为强调标记.
- 可伸缩花括号写作 `\left\lbrace ... \right\rbrace`, 范数写作 `\lVert ... \rVert`, 以免 Markdown 消耗标点前的反斜杠.
- GitHub 发布版的行内和块公式都避免使用 `\operatorname`, 本仓库的 GitHub 预览曾拒绝该宏. 用 `\mathop{\mathrm{diag}}` 和 `\mathop{\mathrm{div}}` 保留直立字形和算子间距.

  ```markdown
  $$
  \boxed{
  \partial_t h
  - \mathop{\mathrm{div}}_{\delta}\mathcal A_{\delta}(h,d(b+h))
  = r.
  }
  $$
  ```

### 微分算子与微分方程记号

- `gradient` $\nabla$
- `Hessian` $\nabla^2$
- `Laplacian` $\Delta$
- `differential` $`df_p[v]`$
- `derivative` $\frac{\partial F}{\partial x}$, 满足 $`\langle\frac{\partial F}{\partial x},dh\rangle = dF_x[h]`$.
- `time variable` $t$
- `space variable` $`x = (x_1,...,x_n)`$
- `partial derivative` $`u_t`$, $`u_{xx}`$
- `curvature` $\kappa$
- `fundamental form` $`d^n f_p[h_1,...,h_n]`$

## 技术插图与图注

适用于书册中新增或修改的技术插图, 图内标注和图注.

- 先确定读者读完这张图要看懂的关系. 标题点明图的对象,
  图内标注识别曲线, 轴, 箭头和几何对象, 图注解释它们之间的关系.
  曲线可以直接标注时, 优先把名称放在对应位置.
- 中文书册的图内说明用中文, 保留标准数学符号和单位.
  同组图统一标题层级, 字号, 单位格式和对齐方式.
- 修改图源或图内标注时, 从现有绘图源码或矢量源文件修改, 保留原始数据, 数学关系, 坐标方向, 单位及符号含义.

## 渲染验证与交付

### 通用核查

- 编辑后检查 diff, 核对受影响的链接和锚点, 术语一致性, 命名及其例外, 以及文本编码. [仓库内容规范](https://github.com/bojuewang/engineering-dictionary/blob/main/SPECIFICATION.md#repository-content)

### 公式渲染

编辑含公式的 Markdown 后, 执行「修改 → 渲染 → 检查 → 修复 → 重渲染」.

1. 从 Markdown 源码和 diff 核对公式定界符, 下标, 花括号, LaTeX 命令的反斜杠及矩阵换行. 从源码取用下标, 避免依据预览中复制的文本重建公式.
2. 优先运行仓库已有的预览或构建命令, 并打开渲染结果. 仓库预览无法使用时, 用 VS Code 的 Markdown Preview 检查. 两者都无法使用时, 完成第 1 步, 并在交付摘要中注明原因和待验证的渲染项.
3. 有渲染结果时, 检查受影响的行内和块公式是否完整, 相邻正文格式是否正常. 核对矩阵尺寸, 下标和希腊字母, 检查是否有裸露的 `$`, LaTeX 命令或宏报错. 有二级 Agent 时, 将公式渲染结果和预期结构交给它复核.
4. 发现渲染错误时, 在当前文档搜索同类问题并逐处核对源码. 只修复有问题的公式, 保留数学含义, 记号和周围正文, 避免批量重写已正常显示的公式. 修复后重新渲染并检查同一位置.
5. 最终以对应提交的 GitHub 文件页 Preview 为准. 修改已推送且可访问时, 打开对应提交的文件页 Preview, 复核上述项目并确认页面无 MathJax 报错.

### 技术插图审查

- 仅修改图注时, 对照现有成图核对图注中的对象, 符号, 单位和所描述的关系. 根据核对结果修正图注后, 对照同一成图复查.
- 新增插图, 修改图源或修改图内标注时, 主 Agent 重新导出成图, 并将成图, 对应正文和图注交给二级 Agent. 当前任务无法使用二级 Agent 时, 由主 Agent 独立复查成图.
  - 按 GitHub 文件页的常见显示宽度和窄窗口宽度检查. 核对标题与说明的间距, 文字是否压住曲线或箭头, 标注能否就近对应对象, 以及缩窄后文字与单位是否清晰. 多面板图还要检查共享轴和跨图参考线是否对齐.
  - 每条审查意见写明「位置 / 可见问题 / 建议改法」. 遇到可能改变科学含义的改动, 指出具体符号或关系, 由主 Agent 核对.
  - 主 Agent 根据审查意见修改后复查. 涉及图源或图内标注的修正, 先重新导出再复查.

### 交付摘要

- 汇报改动路径, 实际完成的检查及其限制.
- 涉及公式时, 说明核对了源码还是实际预览, 列出使用的渲染环境, 通过的样例和待验证项. 仅检查源码或本地预览时, 注明 GitHub 预览待验证.
- 涉及技术插图时, 说明实际检查过的显示环境和待验证项.
