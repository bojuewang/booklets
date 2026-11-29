**Email:** bojue.math@gmail.com\
**Version:** 1.1.9\
**Last Updated:** 2026-11-29 12:32:59

# Booklet 编辑规范

## 适用范围与仓库约定

### 阅读入口

- 本文件适用于整个仓库. 进入有独立指令的主题目录前, 先查阅该目录的 `AGENTS.md`.
- 编辑前查阅根目录 [README.md](README.md), 确认相关手册的正文入口和内容状态. [文档架构协议](https://github.com/bojuewang/engineering-dictionary/blob/main/protocols/documentation-architecture.md)

### 工程词典

- 本仓库采用「工程词典」的文档架构, 文件与目录命名, 文档页首与修订版本, 中文写作与术语格式, 以及 GitHub Markdown 与数学公式规范. 开始相关工作时先查阅「外部项目使用」, 再按任务读取对应协议. [外部项目使用](https://github.com/bojuewang/engineering-dictionary/blob/main/README__agents.md#外部项目使用)
- 优先读取本地副本 `$env:USERPROFILE\engineering-dictionary`, 不可用时读取 GitHub 上的对应文档. 同一任务使用同一修订版的规则. 本文件及主题目录的 `AGENTS.md` 记录 `booklets` 的目录约定和适用例外.
- 收到「根据工程字典更新」时, 以 `booklets` 为目标仓库, 按外部项目指南确认交付与验收, 更新获授权的目标文档, 并报告规则来源与检查结果. 如任务明确要求维护工程词典本身, 从词典仓库的 `AGENTS.md` 进入其维护流程. [工作命令](https://github.com/bojuewang/engineering-dictionary/blob/main/README.md#工作命令) · [词典维护入口](https://github.com/bojuewang/engineering-dictionary/blob/main/AGENTS.md)
- 修改中文正文, Markdown 或公式时, 查阅规范中的对应章节. [中文写作与术语格式](https://github.com/bojuewang/engineering-dictionary/blob/main/SPECIFICATION.md#中文写作与术语格式) · [GitHub Markdown 与数学公式](https://github.com/bojuewang/engineering-dictionary/blob/main/SPECIFICATION.md#github-markdown-与数学公式)

### 目录结构

- 文件与目录命名遵循 "工程词典" 的协议. 外部工具规定的名称 (如作用域指令文件 `AGENTS.md`) 及第三方资料原名适用命名例外. [文件命名](https://github.com/bojuewang/engineering-dictionary/blob/main/protocols/file-naming.md) | [目录命名](https://github.com/bojuewang/engineering-dictionary/blob/main/protocols/directory-naming.md)
- 新增一册时使用 `<topic>/booklet.md` 作为正文入口, 并在根目录 `README.md` 总索引中直接链接正文入口, 标注内容状态. 首次加入插图时创建 `<topic>/figures/`.
- 主题目录使用小写 ASCII 字母和数字, 词段之间使用单个连字符. 图文件主名使用相同字符, 需要分隔语义字段时使用 `__`, 扩展名使用与实际格式相符的小写形式.
- 路径各级应避开空格, 控制字符, Windows 保留字符和设备名, 以及末尾句点. 核对同级名称忽略大小写后仍可区分. [路径可移植性](https://github.com/bojuewang/engineering-dictionary/blob/main/protocols/file-naming.md#path-portability)

### 阅读指南

- 按总索引或上下文定位手册, 仅在目标不唯一时询问. 先读本册 `booklet.md` 和适用的 `AGENTS.md`, 再创建 `<topic>/reading-guide.md`, 初始版本用 `1.0.0`, 标题写作「册名 阅读指南」.
- 指南用相对链接指向正文, 根据正文或提纲写简短概览, 按已有资料补充阅读建议, 延伸读物或进度. 在总索引以「阅读指南」链接指南.
- 保留已有指南内容, 补齐正文链接或概览并核对索引. 更新手册时同步更新受影响的指南入口, 概览和阅读建议. 有明确进度时更新章节和页码.
- 核对指南后, 清除本次仅为更新指南存放在工作区的临时来源副本. 保留原始附件, 仓库已有资料及指南引用的文件.

### 文档页首和版本

- 每份 Markdown 文档在标题前依次写入三行, 字段名加粗. `Email` 固定为 `bojue.math@gmail.com`, `Version` 使用 `MAJOR.MINOR.PATCH` 格式, `Last Updated` 记录实际修改的当地日期和时间, 使用 24 小时制 `YYYY-MM-DD HH:mm:ss`. [文档布局](https://github.com/bojuewang/engineering-dictionary/blob/main/SPECIFICATION.md#document-layout)
- 首次登记版本使用 `1.0.0`. 页首版本省略 `v` 前缀, `MAJOR` 不补零, `MINOR` 和 `PATCH` 各占一位. 每次更新将 `PATCH` 加 1, 同日更新也递增. `PATCH` 满 10 时归零并将 `MINOR` 加 1, `MINOR` 满 10 时归零并将 `MAJOR` 加 1. [文档修订版本](https://github.com/bojuewang/engineering-dictionary/blob/main/protocols/versioning.md#document-revision-version)
- 日常工作文件使用稳定文件名, 由 Git 记录修订历史. 提交, 创建发布标签, 推送和发布需维护者授权. [版本管理协议](https://github.com/bojuewang/engineering-dictionary/blob/main/protocols/versioning.md)

### 文件与引用

- 保留已有用户改动. 重命名现有路径时, 同步更新受影响的引用.
- 文本使用 UTF-8. 仓库内部使用大小写准确的相对链接, 引用外部标准时注明来源.

## 中文写作与术语格式

- 正文使用英文半角标点. 下列中文术语引号规则优先适用. 直接引文, 代码和公式保留原有标点与符号.
- 普通英文术语和缩写直接写在正文中, 例如 distance correlation 和 GFM. 文件名, 路径, 命令, 代码标识符及字段名使用 Markdown 行内代码格式, 例如 `dcor` 和 `rank_ic`.
- 中文关键词和需要加引号的中文术语使用直角引号 `「」`, 例如「动力波」和「参数估计」.
- 中英文并列时, 写作「距离相关」(distance correlation, `dcor`).

## GitHub Markdown 与数学公式

- 使用 GitHub Flavored Markdown (GFM) 语法编写 Markdown 文档. [GitHub Flavored Markdown 规范](https://github.github.com/gfm/)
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

- 行内公式和独立公式中的除法一律用 `\frac{分子}{分母}` 表示, 不使用斜杠 `/` 或除号 `\div` 表示除法.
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

本节的记号示例统一使用 `$...$` 定界.

- gradient $\nabla$
- Hessian $\nabla^2$
- Laplacian $\Delta$
- differential $df_p[v]$
- derivative $\frac{\partial F}{\partial x}$, 满足 $\langle\frac{\partial F}{\partial x},dh\rangle = dF_x[h]$.
- time variable $t$
- space variable $x = (x_1,...,x_n)$
- partial derivative $u_t$, $u_{xx}$
- curvature $\kappa$
- fundamental form $d^n f_p[h_1,...,h_n]$

## 技术插图与图注

- 标题点明对象, 图内标注识别曲线, 轴, 箭头和几何对象, 图注解释它们的关系. 优先就近直接标注曲线.
- 中文书册使用中文图内说明, 保留标准数学符号和单位. 同组图统一标题层级, 字号, 单位格式和对齐方式.
- 从现有绘图源码或矢量源修改图源或标注, 保留原始数据, 数学关系, 坐标方向, 单位和符号含义.

## 渲染验证与交付

### 通用核查

- 编辑后检查 diff, 核对受影响的链接和锚点, 术语一致性, 命名及其例外, 以及文本编码. [仓库内容规范](https://github.com/bojuewang/engineering-dictionary/blob/main/SPECIFICATION.md#repository-content)

### 公式渲染

1. 从 Markdown 源码和 diff 核对定界符, 下标, 花括号, 反斜杠和矩阵换行. 从源码取用下标.
2. 优先打开仓库预览或构建结果, 其次使用 VS Code Markdown Preview. 检查公式和相邻正文, 矩阵尺寸, 下标和希腊字母. 排查裸露的美元符号, LaTeX 命令和宏报错. 有二级 Agent 时, 交其复核预览和预期结构.
3. 发现问题时, 搜索并逐处核对同类公式, 仅修复有误的公式, 保留原意, 记号和周围正文. 修复后重渲染并复查.
4. 推送后可访问时, 以对应提交的 GitHub 文件页预览为准, 确认无 MathJax 报错. 本地无法预览时, 核对源码并在交付摘要注明原因和待验证项.

### 技术插图审查

- 仅改图注时, 对照现有成图核对对象, 符号, 单位和关系, 修订后复查.
- 新增插图或修改图源, 图内标注时, 主 Agent 重新导出, 将成图, 正文和图注交二级 Agent 复核. 无法使用二级 Agent 时由主 Agent 复核.
- 在 GitHub 文件页常见宽度和窄窗口下检查标题间距, 文字遮挡, 标注对应及文字和单位的可读性. 多面板图另查共享轴和跨图参考线对齐.
- 审查意见写明「位置 / 可见问题 / 建议改法」, 涉及科学含义时指出具体符号或关系. 主 Agent 核对并修正后复查. 图源或标注有改动时先重新导出.

### 交付摘要

- 汇报改动路径, 实际完成的检查及其限制.
- 涉及公式时, 说明核对了源码还是实际预览, 列出使用的渲染环境, 通过的样例和待验证项. 仅检查源码或本地预览时, 注明 GitHub 预览待验证.
- 涉及技术插图时, 说明实际检查过的显示环境和待验证项.
