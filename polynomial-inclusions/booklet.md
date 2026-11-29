**Email:** bojue.math@gmail.com\
**Version:** 1.0.3\
**Last Updated:** 2026-11-28 22:17:07

# 多项式夹杂

「多项式夹杂」 (polynomial inclusion) 是内部 「牛顿势」 (Newtonian potential) 为多项式的均匀夹杂. 本册从三维 「泊松方程」 (Poisson equation) 和 「传输问题」 (transmission problem) 出发, 再用球壳说明内部势为代数函数时会出现什么新现象.

## 牛顿势与传输问题

设 $\Omega\subset\mathbb R^3$ 是有界, 连通, 光滑的开区域, 材料密度取 $`\chi_\Omega`$. 取 $`\Delta=\sum_{i=1}^3\partial_{x_i}^2`$, 则

$$
U_\Omega(x)=\frac{1}{4\pi}\int_\Omega\frac{dy}{|x-y|},
\qquad -\Delta U_\Omega=\chi_\Omega
$$

在 「分布」 意义下成立. 核 $\frac{1}{4\pi\lVert x\rVert}$ 是 $-\Delta$ 的 「基本解」 (fundamental solution). 在夹杂内有 $`\Delta U_\Omega=-1`$, 在 $\mathbb R^3\setminus\overline\Omega$ 的每个分支上有 $`\Delta U_\Omega=0`$, 包括任何有界空腔.

![夹杂内外的方程, 界面条件和远场条件](figures/transmission-problem.svg)

若从候选内部势 $`u_{\mathrm{in}}`$ 反求区域, 还要构造外部调和势 $`u_{\mathrm{out}}`$. 在整个边界上两者的迹相等, 沿同一个由 $\Omega$ 指向外部的单位法向 $\nu$ 的导数相等, 并且 $`u_{\mathrm{out}}(x)\to 0`$($`|x|\to\infty`$). 前两个匹配条件消除拼接后的界面分布项. 所得全局解与 $`U_\Omega`$ 的差是趋于零的整空间调和函数, 由 「刘维尔定理」 (Liouville theorem) 可知该差为零.

仅解内部方程时, $u=-\frac{\lVert x\rVert^2}{6}+h$ 对任意调和函数 $h$ 都成立. 例如可以取三次 「调和多项式」 (harmonic polynomial) $`h=x_1^3-3x_1x_2^2`$, 得到三次候选势. 区域能否实现该势, 还要检查上面的界面和远场条件.

Tianyu Yuan 与 Liping Liu 将内部牛顿势的总次数恰为 $p$ 的夹杂称为 $p$ 次 「多项式夹杂」. 椭球是二次情形, 论文还通过 「变分不等式」 (variational inequality) 构造了某些高次例子. 夹杂的势及其导数也用于处理连续介质力学中的 「埃谢尔比夹杂问题」 (Eshelby inclusion problem).[Yuan 与 Liu,*Polynomial inclusions: Definitions, applications, and open problems*](https://www.sciencedirect.com/science/article/abs/pii/S0022509623002442)

## 函数类别与局部展开

设 $k$ 为特征零域, $`A=k[x_1,\ldots,x_n]`$, $K=\mathop{\mathrm{Frac}}(A)$. 下表用一元例子说明各类函数.

| 类别 | 一元表示 | 与方程有关的性质 |
| --- | --- | --- |
| 「多项式」 (polynomial) | $1+x+x^3\in k[x]$ | 固定总次数后可通过比较系数求解 |
| 「洛朗多项式」 (Laurent polynomial) | $x^{-2}+1+x^3\in k[x,x^{-1}]$ | 允许有限个负整数幂, 定义时需指定变量 |
| 「有限分数幂和」 | $1+x^{\frac{1}{2}}+x^{\frac{2}{3}}\in k[x^{\frac{1}{6}}]$ | 令 $x=t^6$ 并选定分支后得到 $1+t^3+t^4$ |
| 「有理函数」 (rational function) | $\frac{1+x^2}{x^3-1}\in k(x)$ | 分母为零处须检查能否延拓 |
| 「代数函数」 (algebraic function) | $u=\sqrt{1+x^2}$ 满足 $u^2=1+x^2$ | 由多项式关系与分支指定 |
| 「形式幂级数」 (formal power series) | $`\sum_{j\ge 0}a_jx^j\in k[[x]]`$ | 逐项比较系数, 收敛性须另行证明 |

![函数域扩张与局部环完备化的两条路线](figures/function-spaces.svg)

「局部化」 (localization) 允许坐标取逆, 得到代数环面的坐标环 $`k[x_1^{\pm1},\ldots,x_n^{\pm1}]`$, 再取分式域便得到 $K$. 选择代数闭包后, 有限分数幂和也可作为其中的元素. 另一条路线从原点的局部环 $`A_{\mathfrak m}`$ 出发, 经 「完备化」 (completion) 得到 $`k[[x_1,\ldots,x_n]]`$. 其中在 $K$ 上代数的元素称为 「代数幂级数」 (algebraic power series). 一元的 「皮瑟级数」 (Puiseux series) 可用固定公分母的有理指数描述分歧分支. 若用形式级数变形边界, 仍要分别证明收敛, 所得边界围成所需区域, 以及边界满足有限次数的多项式关系.

### 九类对象的对照

以下固定一个变量 $x$, 并取 $k=\mathbb C$ 来统一比较局部展开. 对级数 $`\sum_q a_qx^q`$, 「指数支撑」 (support) 指所有满足 $`a_q\ne0`$ 的指数 $q$.

| 类别 | 代数表达 | 指数或定义条件 |
| --- | --- | --- |
| 「多项式」 (polynomial) | $k[x]$ | 有限项, 非负整数指数 |
| 「洛朗多项式」 (Laurent polynomial) | $k[x,x^{-1}]$ | 有限项, 允许负整数指数 |
| 「有限非负分数幂和」 (Puiseux polynomial) | $`\bigcup_{m\ge1}k[x^{\frac{1}{m}}]`$ | 有限项, 非负有理指数 |
| 「有限分数幂和」 (Laurent–Puiseux polynomial) | $`\bigcup_{m\ge1}k[x^{\frac{1}{m}},x^{-\frac{1}{m}}]`$ | 有限项, 允许负有理指数 |
| 「形式幂级数」 (formal power series) | $k[[x]]$ | 可有无限项, 非负整数指数 |
| 「形式洛朗级数」 (formal Laurent series) | $k((x))$ | 整数指数有下界, 可向正方向无限延伸 |
| 「皮瑟级数」 (Puiseux series) | $`\bigcup_{m\ge1}k((x^{\frac{1}{m}}))`$ | 对每个级数存在固定的 $m$, 指数属于 $\frac1m\mathbb Z$ 且有下界 |
| 「有理函数」 (rational function) | $k(x)$ | 两个多项式之商, 在原点可展开为形式洛朗级数 |
| 「代数函数」 (algebraic function) | $k(x)$ 的代数扩张中的元素 | 满足多项式方程 $P(x,z)=0$, 选定局部分支后可作皮瑟展开 |

![九类对象的指数支撑. 圆点为非零系数所在的指数, 箭头表示仍有高次项.](figures/exponent-support.svg)

相同的指数支撑可以对应不同的代数性质. 例如, $`\frac{1}{1-x}=\sum_{n\ge0}x^n`$ 和 $`\sum_{n\ge0}n!x^n`$ 的支撑都是 $`\mathbb Z_{\ge0}`$. 前者是有理函数, 后者的收敛半径为零. 另一个例子是 $`\frac{\sqrt{x}}{1-x}=\sum_{n\ge0}x^{n+\frac{1}{2}}`$, 它满足 $(1-x)^2z^2=x$, 代数次数为二.

![函数类别与局部展开的包含关系, 箭头指向较大的类.](figures/function-class-inclusions.svg)

「牛顿–皮瑟定理」 (Newton–Puiseux theorem) 说明, 复系数一元代数函数在原点的分支可用皮瑟级数表示. 这些级数在适当的分歧坐标中收敛于去心邻域. 一般的皮瑟级数允许形式展开, 例如上面的阶乘系数级数, 因此图中 「代数皮瑟展开」 只占皮瑟级数的一部分.[Rond,*The Newton–Puiseux theorem*](https://www.journalofsing.org/volume16/rond.pdf)


## 分数幂, 有限覆盖与微分算子

### 从指数到坐标环

固定 $m\ge1$, 令 $x=t^m$. 有限非负分数幂和 $`\sum_j a_j x^{\frac{j}{m}}`$ 在 $t$ 坐标中是多项式, 允许负指数时则是 $t$ 的洛朗多项式. 例如 $1+x^{\frac{1}{2}}+x^{\frac{2}{3}}$ 在 $x=t^6$ 下化为 $1+t^3+t^4$. 英文文献对 Puiseux polynomial 的指数范围用法不一. 本册用 「有限非负分数幂和」 与 「有限分数幂和」 明确区分两类, 并保留表中的英文检索词.

取相容的形式根, 按分母的整除关系取并, 得到 「幺半群代数」 (monoid algebra) $`k[\mathbb Q_{\ge0}]`$ 和 「群代数」 (group algebra) $k[\mathbb Q]$. 它们的基元为 $x^q$, 乘法为 $x^qx^r=x^{q+r}$. 每个元素只涉及有限项, 因而位于某个固定分母的环中. 固定 $m$ 时可以区分三个层次.

| 层次 | $x=t^m$ 对应的对象 |
| --- | --- |
| 坐标环 | $k[x]\hookrightarrow k[t]$, $x\mapsto t^m$ |
| 函数域 | $k(x)\subset k(t)$, $t^m=x$ |
| 几何态射 | $`\mathbb A^1_t\to\mathbb A^1_x`$, 方向与坐标环映射相反 |

### 有限态射, 平展覆盖与覆盖群

在仿射坐标下, $A\to B$ 对应的态射是 「有限态射」 (finite morphism), 当且仅当 $B$ 是有限生成的 $A$-模. 「平坦」 (flat) 要求张量函子 $`-\otimes_A B`$ 正合. 「非分歧」 (unramified) 要求局部有限型且相对微分模 $`\Omega_{B/A}=0`$. 「平展」 (étale) 等价于平坦, 非分歧且局部有限表示. 在局部诺特基空间上, 有限态射自动局部有限表示, 因而 「有限平展」 等价于有限, 平坦, 非分歧三者同时成立. 原点闭嵌入 $`\mathop{\mathrm{Spec}} k\hookrightarrow\mathbb A^1_k`$ 是有限且非分歧的, 但 $k[x]/(x)$ 作为 $k[x]$-模有挠元, 因而不平坦.[Stacks Project, Étale morphisms](https://stacks.math.columbia.edu/tag/02GH)

对连通带几何基点的概形 $(X,\bar x)$, 令 $`\Pi=\pi_1^{\mathrm{\acute et}}(X,\bar x)`$. 连通有限平展覆盖对应开子群 $H\le\Pi$ 的共轭类. 覆盖为 「伽罗瓦覆盖」 (Galois cover) 当且仅当 $H$ 正规, 此时覆盖变换群同构于 $\Pi/H$, 并在几何纤维上单传递地作用. 依次限制该群为循环群, 阿贝尔群或可解群, 得到循环 $\Rightarrow$ 阿贝尔 $\Rightarrow$ 可解伽罗瓦 $\Rightarrow$ 伽罗瓦的包含链. 取 $H$ 的 「正规核」 $`\bigcap_{g\in\Pi}gHg^{-1}`$ 对应一个支配原覆盖的有限平展伽罗瓦覆盖. 这套基本群对应适用于有限平展覆盖. 允许分歧时, 也可以在函数域层面讨论伽罗瓦扩张.[Stacks Project, Galois covers of connected schemes](https://stacks.math.columbia.edu/tag/03SF)

### 乘法型与加法型覆盖

若 $\mathop{\mathrm{char}}k$ 不整除 $m$, $x=t^m$ 是有限自由的, 基为 $1,t,\ldots,t^{m-1}$. 当 $m>1$ 时, $\frac{dx}{dt}=mt^{m-1}$ 在 $t=0$ 消失, 原点纤维为 $\mathop{\mathrm{Spec}}k[t]/(t^m)$. 限制到 $`\mathbb G_m`$ 后得到有限平展的 「库默尔覆盖」 (Kummer cover). 若 $k$ 含全体 $m$ 次单位根, 覆盖变换为 $t\mapsto\zeta t$, 群为 $`\mu_m(k)\cong\mathbb Z/m\mathbb Z`$. 相应的平展层正合列为 $`1\to\mu_m\to\mathbb G_m\xrightarrow{(\cdot)^m}\mathbb G_m\to1`$.[Stacks Project, Kummer theory](https://stacks.math.columbia.edu/tag/03PK)

![三重库默尔覆盖的复纤维及原点的分歧](figures/kummer-fibers.svg)

在特征 $p>0$ 中, 「阿廷–施赖尔覆盖」 (Artin–Schreier cover) $x=t^p-t$ 的导数恒为 $-1$, 因此在整条仿射直线上有限平展. 覆盖变换 $t\mapsto t+a$($`a\in\mathbb F_p`$) 组成加法群 $`(\mathbb F_p,+)`$. 相应的平展层正合列为 $`0\to\mathbb Z/p\mathbb Z\to\mathbb G_a\xrightarrow{F-1}\mathbb G_a\to0`$. 若 $k$ 包含 $`\mathbb F_{p^r}`$, $t^{p^r}-t$ 同理给出群为 $`(\mathbb F_{p^r},+)`$ 的覆盖, $r>1$ 时该群是非循环的阿贝尔群. 「阿贝尔覆盖」 描述覆盖群, 「加法型」 在这里描述方程及群作用.[Stacks Project, The Artin–Schreier sequence](https://stacks.math.columbia.edu/tag/0A3J)

### 正规化, 局部分支与方程

设 $X$ 为正规整代数簇, $K=k(X)$. 给定有限可分扩张 $L/K$, 取 $X$ 在 $L$ 中的 「正规化」 (normalization), 得到有限占优态射 $Y\to X$, 且 $k(Y)=L$. 取 $L=K(u)$ 后, 代数函数 $u$ 可以视为 $Y$ 上的有理函数. 若 $u$ 在某仿射开集的坐标环上整, 则它在该开集的逆像上正则. 对代数闭的特征零域, 一元牛顿–皮瑟定理给出 $k((x))$ 的代数闭包 $`\bigcup_{m\ge1}k((x^{\frac{1}{m}}))`$. 在平面曲线的正规化上, 这对应局部分支 $`x=t^m,\ z=\sum_j a_jt^j`$, 其中 $t$ 是局部参数, $x$ 的原点已平移到所考察的基点. 该定理的这一表述以一个基变量为前提.[Stacks Project, Normalization](https://stacks.math.columbia.edu/tag/035E) · [Rond, The Newton–Puiseux theorem](https://www.journalofsing.org/volume16/rond.pdf)

覆盖上的函数表达式变简单时, 微分算子也要随坐标改变. 若 $v(t)=u(t^m)$, 则在 $t\ne0$ 处

$$
u_x(t^m)=\frac{v_t(t)}{mt^{m-1}},\qquad
u_{xx}(t^m)=
\frac{v_{tt}(t)}{m^2t^{2m-2}}-
\frac{m-1}{m^2t^{2m-1}}v_t(t).
$$

例如只变换三维泊松方程的第一个坐标 $`x_1=t^m`$, 保留 $`x_2,x_3`$, 则 $\Delta u=-1$ 变为

$$
\frac{v_{tt}}{m^2t^{2m-2}}-\frac{m-1}{m^2t^{2m-1}}v_t
+v_{x_2x_2}+v_{x_3x_3}=-1,\qquad t\ne0.
$$

即使 $v$ 是多项式, 算子的系数在分歧点仍可能出现极点. 清分母只能直接给出远离分歧点的等价方程. 用于夹杂问题时, 还要选定底空间上的实分支, 检查它在分歧点或极点附近的正则性, 并核对界面匹配与远场条件.

## 内部牛顿势为代数函数的夹杂

本文考察满足下式的夹杂, 并以 「内部牛顿势为代数函数」 作为工作定义.

$$
P(x,U_\Omega(x))=0\quad(x\in\Omega),\qquad
0\ne P\in\mathbb R[x_1,x_2,x_3,z].
$$

这个条件包含多项式势情形 (取 $P=z-u(x)$). 若势写作有理式, 则需在分母非零处核对表达式, 并验证它在整个夹杂内部延拓为同一个光滑分支. 「边界包含于实代数超曲面」 则是另一个条件, 写作 $\partial\Omega\subseteq\lbrace F=0\rbrace$, 其中 $F$ 为非零实多项式. 研究时可同时施加这两个条件.

### 球壳的显式解

令 $\Omega=\lbrace x:a<r<b\rbrace$, 其中 $`r=|x|`$, $0<a<b$. 用半径 $b$ 的实心球的势减去半径 $a$ 的实心球的势, 得到

$$
U_\Omega(r)=
\begin{cases}
\frac{b^2-a^2}{2},&0\le r\le a,\\
\frac{b^2}{2}-\frac{r^2}{6}-\frac{a^3}{3r},&a<r<b,\\
\frac{b^3-a^3}{3r},&r\ge b.
\end{cases}
$$

也可由径向方程 $`(r^2 U_\Omega')'=-r^2\chi_\Omega`$ 求解. 球心处的正则性给出空腔内的常数势. 界面的势和径向导数连续, 无穷远处的势衰减为 $O(r^{-1})$.

![球壳截面及跨越两道界面的径向势与径向导数](figures/spherical-shell.svg)

球壳内的表达式是 $r$ 的洛朗多项式. 取 $`s=x_1^2+x_2^2+x_3^2`$, 消去 $\sqrt{s}$ 可得

$$
s(6U_\Omega-3b^2+s)^2-4a^6=0.
$$

$s$ 是实多项式环中的不可约二次式, 在分式域中具有奇数重数, 因而在 $`K=\mathbb R(x_1,x_2,x_3)`$ 中不是平方. 由于 $a>0$, 势生成的域恰为 $K(\sqrt{s})$, 所以势的代数次数为二. 球壳是连通且有两个边界分支的例子, 说明在允许这类边界的区域中, 代数势条件严格推广了多项式势条件.

![球壳的两个代数分支和实际势所在的分支](figures/algebraic-branches.svg)

## 将内部方程化为整除条件

令 $P$ 为内部势的不可约关系多项式, 可由 $K[z]$ 中的最小多项式清除分母并取本原部分得到. 势的图像落在 $\lbrace P(x,z)=0\rbrace$ 上. 记 $`P_i=\partial_{x_i}P`$, 并令 $`\Delta_x`$ 仅作用于 $x$. 在 $`P_z(x,u(x))\ne0`$ 处, 「隐函数定理」 (implicit function theorem) 给出 $`u_i=-\frac{P_i}{P_z}`$. 再求导, 求和并代入 $\Delta u=-1$, 得到

$$
Q_P=P_z^2\Delta_xP-2P_z\sum_i P_{iz}P_i+
P_{zz}\sum_i P_i^2-P_z^3.
$$

在正则分支上, $`Q_P(x,u(x))=0`$ 等价于 $\Delta u=-1$. 由最小多项式的性质以及 「高斯引理」 (Gauss lemma), 该恒等式给出 $`P\mid Q_P`$. 反过来, 整除条件保证每个满足 $`P_z\ne0`$ 的实分支解内部方程. 若要跨过 $`P_z=0`$, 需在选定分支上检查延拓和正则性.

固定次数后, 可写 $`Q_P=PH`$ 并比较系数, 将候选势的构造转成方程组. 接下来需选取实际的实分支, 确定有界区域并验证全局传输条件.

## 边界次数与相关边值问题

可用不同的次数记录几何和势的信息.

| 量 | 定义 |
| --- | --- |
| $d$ | 在整个边界上消失的非零多项式 $F$ 的最小总次数 |
| $p$ | 内部势为多项式时, 该多项式的总次数 |
| $m$ | 内部势为代数函数时的扩张次数 $`[K(U_\Omega):K]`$ |
| $D$ | 本原不可约关系多项式 $P$ 的总次数 |

对于球壳, 边界由 $(s-a^2)(s-b^2)=0$ 给出, $m=2$, 上面的本原不可约关系给出 $D=6$. 对三次多项式势, 可问在满足 $p=3$ 且具有代数边界的区域中, $d$ 最小是多少. 指定边界是否连通会影响允许参与比较的区域.

在拉普拉斯方程中, 可以提出一个 「狄利克雷问题」 (Dirichlet problem). 对每个多项式边界数据, 是否存在与其边界值相同的调和多项式? 「哈文森–夏皮罗猜想」 (Khavinson–Shapiro conjecture) 问具有这一性质的有界区域是否只能是椭球. 对满足论文中 「可容许性」 条件的开集, Render 证明该性质等价于存在多项式 $\psi$, 使 $\partial\Omega\subseteq\lbrace\psi=0\rbrace$, 同时 「费舍尔算子」 (Fischer operator) $q\mapsto\Delta(\psi q)$ 在多项式环上满射. 该性质要求每个多项式边界数据都具有调和多项式延拓.[Render,*A characterization of the Khavinson–Shapiro conjecture via Fischer operators*](https://arxiv.org/abs/1511.01894)

## 统一的边值问题与验证方法

### 研究对象

用 $\mathcal P=(X,\Omega,L,B,f,g,\mathcal A)$ 记录一个带函数类别约束的边值问题. $X$ 是环境空间, $\Omega\subset X$ 是求解区域, $L$ 和 $B$ 分别是微分算子与边界算子, $f$ 和 $g$ 分别是源项与边界数据, $\mathcal A$ 是允许的解类.

$$
Lu=f\quad\text{于 }\Omega,\qquad
Bu=g\quad\text{于 }\partial\Omega,\qquad u\in\mathcal A.
$$

多项式, 有理函数和代数函数描述解的代数性质. 使用有理式时须指定其在区域内的定义或延拓, 使用代数函数时须选定实分支. 形式级数属于某个基点的完备局部环, 适合求局部系数和渐近展开. 「索伯列夫空间」 (Sobolev space) 则用于规定可积性, 弱导数和迹. 例如, 对有界光滑区域上的泊松方程, 齐次狄利克雷问题的标准能量空间为 $`H_0^1(\Omega)`$, 其弱形式由分部积分得到. 实际问题可以同时要求解属于能量空间并具有某种代数表达.

对夹杂问题, 取 $X=\mathbb R^3$, $L=-\Delta$ 和源项 $`\chi_\Omega`$. 边界条件是内外势的迹与法向导数匹配, 另加远场衰减. 函数类别约束施加于 $`u|_\Omega`$. 如果还把 $\Omega$ 视为未知量, 问题就从给定区域上的 「传输问题」 变为反求区域的 「逆势问题」 (inverse potential problem).

### 从候选解到计算验证

| 阶段 | 在夹杂问题中检查什么 |
| --- | --- |
| 符号推导 | 多项式势通过比较系数检查 $\Delta u=-1$. 代数势先检查 $`P\mid Q_P`$, 再选择符合定义域和正则性要求的实分支. |
| 分析验证 | 检查每个外部连通分支上的调和性, 整个界面上的匹配以及无穷远处的衰减. 满足这些条件后可用唯一性确定所得势. |
| 几何与离散化 | 记录边界的隐式方程, 分支与空腔. 使用 「有限元法」 (finite element method) 时明确外部区域的截断方式. 使用 「边界元法」 (boundary element method) 时明确界面积分方程和远场条件. |
| 误差测量 | 用精确势比较 $L^2$ 误差和 $H^1$ 半范数误差. 分片近似时还可测量势与法向导数的界面跳量. 改变网格尺寸与外边界半径, 以区分离散误差和截断误差. |

### 精确基准与可检验的问题

| 基准 | 已知结构 | 可检查的量 |
| --- | --- | --- |
| 实心球 | 内势为二次式, 外势为 $\frac{b^3}{3r}$ | 内外势, 法向导数及衰减 |
| 椭球 | 内势为二次式, 海森矩阵为常矩阵 | 内势的二次系数及其与轴长的关系 |
| 球壳 | 空腔内势为常数, 夹杂内势在笛卡尔坐标下的代数次数为二 | 两个界面的跳量, 空腔内梯度及代数关系的残差 |
| 分歧坐标 | $`x_1=t^m`$, 变换后的系数在 $t=0$ 附近可有极点 | 在远离分歧点的子域比较原式与变换后的解, 再检查近分歧点的误差和正则性 |

例如, 对半径为 $b$ 的实心球和内外半径分别为 $a,b$ 的球壳, 可以把计算域截断在 $r=R>b$, 分别在外边界施加 $\frac{b^3}{3R}$ 和 $\frac{b^3-a^3}{3R}$ 的精确迹. 此时外边界数据不引入截断误差, 可直接研究网格细化. 若改用近似的外边界条件, 则可固定网格精度, 增大 $R$ 来测量其影响.

对未知区域, 数值逼近可以筛选候选形状, 并给出残差和收敛数据. 要证明某个区域具有三次多项式势, 仍需建立精确的势关系和全局传输条件. 要证明某个边界次数是最小值, 还需构造达到该次数的例子并排除更低次数的边界. 离散化基础可参见["Numerical PDEs"](../numerical-pdes/booklet.md), 代数背景可参见["Algebraic Geometry"](../algebraic-geometry/booklet.md).
