**Email:** bojue.math@gmail.com\
**Version:** 1.2.1\
**Last Updated:** 2026-11-30 02:48:29

# Booklet 编辑规范

## 适用范围与仓库约定

### 阅读入口

- 本文件适用于整个仓库. 进入有独立指令的主题目录前, 先查阅该目录的 `AGENTS.md`.
- 编辑前查阅根目录 [README.md](../README.md), 确认相关手册的正文入口和内容状态. [文档架构协议](https://github.com/bojuewang/engineering-dictionary/blob/491ee67/protocols/documentation-architecture.md)

### 工程词典

- 本仓库采用「工程词典」的文档架构, 文件与目录命名, 文档页首与修订版本, 中文写作与术语格式, 以及 GitHub Markdown 与数学公式规范. 开始相关工作时先查阅「外部项目使用」, 再按任务读取对应协议. [外部项目使用](https://github.com/bojuewang/engineering-dictionary/blob/491ee67/README__agents.md#外部项目使用)
- 优先读取本地副本 `$env:USERPROFILE\engineering-dictionary`, 不可用时读取 GitHub 上的对应文档. 本仓库引用工程词典修订版 `491ee67`. 本地副本修订版不同时, 读取该提交中的对应文件. 本文件及主题目录的 `AGENTS.md` 记录 `booklets` 的目录约定和适用例外.
- 收到「根据工程字典更新」时, 以 `booklets` 为目标仓库, 按外部项目指南确认交付与验收, 更新获授权的目标文档, 并报告规则来源与检查结果. 如任务明确要求维护工程词典本身, 从词典仓库的 `AGENTS.md` 进入其维护流程. [工作命令](https://github.com/bojuewang/engineering-dictionary/blob/491ee67/README.md#工作命令) · [词典维护入口](https://github.com/bojuewang/engineering-dictionary/blob/491ee67/AGENTS.md)
- 修改中文正文, Markdown 或公式时, 查阅规范中的对应章节. [中文写作与术语格式](https://github.com/bojuewang/engineering-dictionary/blob/491ee67/SPECIFICATION.md#中文写作与术语格式) · [GitHub Markdown 与数学公式](https://github.com/bojuewang/engineering-dictionary/blob/491ee67/SPECIFICATION.md#github-markdown-与数学公式)

### 目录结构

- 文件与目录命名遵循 "工程词典" 的协议. 外部工具规定的名称 (如作用域指令文件 `AGENTS.md`) 及第三方资料原名适用命名例外. [文件命名](https://github.com/bojuewang/engineering-dictionary/blob/491ee67/protocols/file-naming.md) | [目录命名](https://github.com/bojuewang/engineering-dictionary/blob/491ee67/protocols/directory-naming.md)
- 新增一册时使用 `<topic>/booklet.md` 作为正文入口, 并在根目录 `README.md` 总索引中直接链接正文入口, 标注内容状态. 首次加入插图时创建 `<topic>/figures/`.
- 主题目录使用小写 ASCII 字母和数字, 词段之间使用单个连字符. 图文件主名使用相同字符, 需要分隔语义字段时使用 `__`, 扩展名使用与实际格式相符的小写形式.
- 路径各级应避开空格, 控制字符, Windows 保留字符和设备名, 以及末尾句点. 核对同级名称忽略大小写后仍可区分. [路径可移植性](https://github.com/bojuewang/engineering-dictionary/blob/491ee67/protocols/file-naming.md#path-portability)

### 阅读指南

- 按总索引或上下文定位手册, 仅在目标不唯一时询问. 先读本册 `booklet.md` 和适用的 `AGENTS.md`, 再创建 `<topic>/reading-guide.md`, 初始版本用 `1.0.0`, 标题写作「册名 阅读指南」.
- 指南用相对链接指向正文, 根据正文或提纲写简短概览, 按已有资料补充阅读建议, 延伸读物或进度. 在总索引以「阅读指南」链接指南.
- 保留已有指南内容, 补齐正文链接或概览并核对索引. 更新手册时同步更新受影响的指南入口, 概览和阅读建议. 有明确进度时更新章节和页码.
- 核对指南后, 清除本次仅为更新指南存放在工作区的临时来源副本. 保留原始附件, 仓库已有资料及指南引用的文件.

### 文档页首和版本

- 每份 Markdown 文档在标题前依次写入三行, 字段名加粗. `Email` 固定为 `bojue.math@gmail.com`, `Version` 使用 `MAJOR.MINOR.PATCH` 格式, `Last Updated` 记录实际修改的当地日期和时间, 使用 24 小时制 `YYYY-MM-DD HH:mm:ss`. [文档布局](https://github.com/bojuewang/engineering-dictionary/blob/491ee67/SPECIFICATION.md#document-layout)
- 首次登记版本使用 `1.0.0`. 页首版本省略 `v` 前缀, `MAJOR` 不补零, `MINOR` 和 `PATCH` 各占一位. 每次更新将 `PATCH` 加 1, 同日更新也递增. `PATCH` 满 10 时归零并将 `MINOR` 加 1, `MINOR` 满 10 时归零并将 `MAJOR` 加 1. [文档修订版本](https://github.com/bojuewang/engineering-dictionary/blob/491ee67/protocols/versioning.md#document-revision-version)
- 日常工作文件使用稳定文件名, 由 Git 记录修订历史. 提交, 创建发布标签, 推送和发布需维护者授权. [版本管理协议](https://github.com/bojuewang/engineering-dictionary/blob/491ee67/protocols/versioning.md)

### 文件与引用

- 保留已有用户改动. 重命名现有路径时, 同步更新受影响的引用.
- 文本使用 UTF-8. 仓库内部使用大小写准确的相对链接, 引用外部标准时注明来源.

## 中文写作与术语格式

按工程词典的[中文写作与术语格式](https://github.com/bojuewang/engineering-dictionary/blob/491ee67/SPECIFICATION.md#中文写作与术语格式)编辑正文.

## GitHub Markdown 与数学公式

按工程词典的[GitHub Markdown 与数学公式](https://github.com/bojuewang/engineering-dictionary/blob/491ee67/SPECIFICATION.md#github-markdown-与数学公式)编写和核查公式. 各册另有记号约定时, 同时查阅主题目录的作用域指令.

## 技术插图与图注

- 标题点明对象, 图内标注识别曲线, 轴, 箭头和几何对象, 图注解释它们的关系. 优先就近直接标注曲线.
- 中文书册使用中文图内说明, 保留标准数学符号和单位. 同组图统一标题层级, 字号, 单位格式和对齐方式.
- 从现有绘图源码或矢量源修改图源或标注, 保留原始数据, 数学关系, 坐标方向, 单位和符号含义.

## 渲染验证与交付

### 通用核查

- 编辑后检查 diff, 核对受影响的链接和锚点, 术语一致性, 命名及其例外, 以及文本编码. [仓库内容规范](https://github.com/bojuewang/engineering-dictionary/blob/491ee67/SPECIFICATION.md#repository-content)

### 公式渲染

新增或修改评分规则, 指标定义, 推导或其他计算关系前, 先查阅工程词典的[GitHub Markdown 与数学公式](https://github.com/bojuewang/engineering-dictionary/blob/491ee67/SPECIFICATION.md#github-markdown-与数学公式). 按内容识别数学定义, 包括写在纯文本代码块或伪代码中的计算关系.

1. 从 diff 逐项核对新增或修改的计算关系, 包括代码块中的数学定义. 确认这些定义采用规范的 LaTeX 写法, 再核对定界符, 下标, 花括号, 反斜杠和矩阵换行. 从源码取用下标. 有数值示例时, 按修改后的公式复算.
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
