**Email:** bojue.math@gmail.com\
**Version:** 1.0.8\
**Last Updated:** 2026-11-29 12:32:59

# Fake Projective Planes

本册研究 「假射影平面」 (fake projective plane, FPP) 的基本群, 公共覆盖和双典范显式方程.

## 登记与记号

沿用研究项目与 Cartwright–Steger 登记册 (CS) 的记号. $`X_{m,n}`$ 表示第 $m$ 个 「可公度类」 中的第 $n$ 对复共轭假射影平面. 在讨论方程或覆盖时, 先选定其中一个复方向的代表, 再记它的格子为 $`\Pi_{m,n}=\pi_1(X_{m,n})`$. 写 $U(L)=\mathbb B^2/L$ 表示格子 $L$ 的球商, 于是 $`X_{m,n}=U(\Pi_{m,n})`$. $`\bar\Gamma_{01},\ldots,\bar\Gamma_{25}`$ 是登记所用的母格子. 商曲面用 $`Q_{m,n}`$ 表示, 其中 $m$ 沿用 `Fields` 的分组, $n$ 按组内商曲面登记顺序编号.

对假射影平面, `Fields` 的九组对应九个可公度类. `Class` 记录组内的登记分类, `Label` 记录当前登记行的标签. 算术数域扩张记作 $\ell/k$, 其中 $k$ 是全实数域, $\ell$ 是 $k$ 的全虚二次扩张. 方程的系数域单独记为 $K$. [logbook.md](https://github.com/bojuewang/fake-projective-planes/blob/main/logbook.md) · [commensurability-technique.md](https://github.com/bojuewang/fake-projective-planes/blob/main/commensurability-technique.md)

## 算术格子与基本群

「假射影平面」 是与复射影平面 $`\mathbb{P}^2_{\mathbb{C}}`$ 具有相同 Betti number, 但与它不双全纯的光滑紧复曲面. 它可以写成 $X=U(\Pi)$, 其中 $\Pi\leq\mathrm{PU}(2,1)$ 是无挠, 余紧的 「算术格子」 (arithmetic lattice). [Cartwright–Steger](https://www.numdam.org/articles/10.1016/j.crma.2009.11.016/)

「算术性」 把 $\Pi$ 与数域上代数群的整点联系起来. 分类所用的代数群定义在全实数域 $k$ 上, 在一个实嵌入处给出非紧因子, 其射影像作用于球, 在其余实嵌入处给出紧因子. 整点群在这一非紧因子中的射影像与 $\Pi$ 可公度. [Prasad–Yeung](https://arxiv.org/abs/math/0512115)

### 拓扑基本群

「拓扑基本群」 (topological fundamental group) $`\pi_1(X,x)`$ 由基于 $x$ 的闭路在固定端点的同伦下取等价类得到. 乘法是依次走两条闭路, 逆元是沿原路反向走. 把一条闭路提升到 「万有覆盖」 上, 其终点确定一个覆盖变换. 对 $X=U(\Pi)$, 万有覆盖是可缩的 $\mathbb B^2$, 因此 $`\pi_1(X,x)\cong\Pi`$. 这里 $`b_1(X)=0`$ 意味着 abelianization $`\Pi^{\mathrm{ab}}\cong H_1(X,\mathbb{Z})`$ 有限.

## 有限覆盖与可公度性

有限指数子群 $H\leq\Pi$ 给出连通 「有限无分歧覆盖」 $f\colon Y=U(H)\to X$, 次数为 $[\Pi:H]$. 连通有限覆盖的同构类对应于有限指数子群的共轭类. 当 $H\triangleleft\Pi$ 时, $f$ 是 Galois cover, 覆盖变换群为 $\Pi/H$. 一般的覆盖变换群是 $`N_\Pi(H)/H`$, 其中 $`N_\Pi(H)`$ 是 「正规化子」.

记 $`K_X`$ 和 $`K_Y`$ 为 「典范除子」. 对曲面 $Z$ 上的除子 $D$, 用 $H^i(Z,D)$ 简写除子层的上同调 $`H^i(Z,\mathscr{O}_Z(D))`$, 并记 $h^i(Z,D)=\dim H^i(Z,D)$. 正规情形下, 由 $`K_Y\sim f^{\ast}K_X`$ 和截面下降, 拉回给出

$$
H^0(X,2K_X)\cong H^0(Y,2K_Y)^{\Pi/H}.
$$

因此, 已知覆盖空间的双典范截面及覆盖变换在截面上的作用时, 求群作用的 「不变子空间」 就能得到 $X$ 的双典范截面.

若存在 $g\in\mathrm{PU}(2,1)$, 使 $`H=\Pi_a\cap g\Pi_bg^{-1}`$ 在两侧都有有限指数, 就称 $`\Pi_a`$ 和 $`\Pi_b`$ 在 $\mathrm{PU}(2,1)$ 中 「可公度」 (commensurable, 允许共轭). 此时 $U(H)$ 是 $`X_a`$ 与 $`X_b`$ 的 「公共有限 étale 覆盖」. 反过来, 把公共覆盖的两个映射提升到万有覆盖, 可用球自同构对齐两套格子, 使它们包含同一个有限指数子群.

公共覆盖证书记录单射 $`\iota_a\colon H\hookrightarrow\Pi_a`$, $`\iota_b\colon H\hookrightarrow\Pi_b`$ 及两侧次数 $`d_a=[\Pi_a:\iota_a(H)]`$, $`d_b=[\Pi_b:\iota_b(H)]`$. 当两侧位于同一离散母格子 $\Lambda$ 且 $H$ 在 $\Lambda$ 中指数有限时, 取 $H$ 在 $\Lambda$ 中的 「正规核」, 再取球商, 可得到两侧的公共 Galois cover. [commensurability-technique.md](https://github.com/bojuewang/fake-projective-planes/blob/main/commensurability-technique.md)

## 代数基本群与手算例子

选定几何基点 $\bar x$ 后, 每个 「有限 étale 覆盖」 $Y\to X$ 都给出一个有限集合, 即 $\bar x$ 上方的纤维 $`Y_{\bar x}`$. 把覆盖映到纤维的规则称为 「纤维函子」 (fiber functor). 「代数基本群」 (algebraic fundamental group) $`\pi_1^{\mathrm{alg}}(X,\bar x)`$ 是该函子的自同构群. 一个元素是在每个纤维上选一个置换, 并且所有置换都与覆盖之间的映射相容.

在 $\mathbb{C}$ 上, Riemann existence theorem 将有限 étale 覆盖与解析空间的有限拓扑覆盖对应起来. 对于 $`\Pi=\pi_1(X,x)`$, 连通 Galois cover 的覆盖变换群是有限商 $\Pi/N$. 覆盖之间的因子分解给出有限商之间的映射, 取 「逆极限」 得到 「预有限完备化」 (profinite completion)

$$
\pi_1^{\mathrm{alg}}(X,\bar x)\cong\widehat\Pi
=\varprojlim_{N\triangleleft\Pi,\;[\Pi:N]<\infty}\Pi/N.
$$

| 复代数簇 | 拓扑基本群 | 代数基本群及计算 |
| --- | --- | --- |
| $`\mathbb{P}^1_{\mathbb{C}}`$ | $1$, 因为复射影直线同胚于二球面 | $1$, 因为有限商只有平凡群 |
| $`\mathbb{G}_{m,\mathbb{C}}`$ | $\mathbb{Z}$, 由绕原点一周的闭路生成 | $\widehat{\mathbb{Z}}$, 覆盖 $z\mapsto z^r$ 对应商 $\mathbb{Z}/r\mathbb{Z}$ |
| 椭圆曲线 $E=\mathbb{C}/M$ | $M\cong\mathbb{Z}^2$, 覆盖变换是沿周期格 $M$ 的平移 | $\widehat{\mathbb{Z}}^{\,2}$, 乘法映射 $[r]$ 对应商 $M/rM$, 且每个有限指数子群都包含某个 $rM$ |

例如, $`\mathbb{G}_m`$ 的三重覆盖 $z\mapsto z^3$ 上, 绕原点一周会把选定的立方根乘以 $\exp(\frac{2\pi i}{3})$. 绕三周才回到原来的根, 因此该覆盖记录绕行次数模 $3$. 把所有 $r$ 的余数及其相容关系都保留下来, 就得到 $\widehat{\mathbb{Z}}$.

## Galois conjugation 与 Stover 的分类

设 $X$ 有定义在数域 $K$ 上的模型. 将嵌入 $K\hookrightarrow\mathbb{C}$ 与域自同构 $\sigma\in\mathop{\mathrm{Aut}}(\mathbb{C})$ 复合, 再做基变换, 就得到 Galois conjugate 曲面 $X^\sigma$. 对显式模型而言, 这一步就是对方程的系数施加 $\sigma$. 取通常的复共轭时, 坐标复共轭给出底层拓扑空间的同胚, 因而拓扑基本群同构.

对一般的 $\sigma$, 把曲面和覆盖映射一起做基变换, 会给出两边有限 étale 覆盖范畴的等价. 因此 $`\pi_1^{\mathrm{alg}}(X)\cong\pi_1^{\mathrm{alg}}(X^\sigma)`$.

CS 分类给出 100 个双全纯同构类, 组成 50 对复共轭曲面. Mostow rigidity 保证不同复共轭对的拓扑基本群不同构. Stover 证明, 其中恰有四组各包含两个复共轭对, 而每组内两对的代数基本群同构. 因此有 50 个拓扑基本群同构类和 $50-4=46$ 个代数基本群同构类. 下表按论文附录与 CS 登记的 `Fields`, `Class` 和 `Label` 对照. [Stover, 定理 1.1 与附录](https://ems.press/journals/jems/articles/14298108) · [logbook.md](https://github.com/bojuewang/fake-projective-planes/blob/main/logbook.md)

| Stover 附录编号 $j$ | 项目曲面编号 |
| --- | --- |
| $34,\ 35$ | $`X_{6,6},\ X_{6,3}`$ |
| $43,\ 44$ | $`X_{8,4},\ X_{8,3}`$ |
| $47,\ 49$ | $`X_{9,3},\ X_{9,5}`$ |
| $48,\ 50$ | $`X_{9,2},\ X_{9,4}`$ |

### 从群展示到有限覆盖计数

给定 $`\Pi_{m,n}`$ 的 「有限展示」, 把每条关系写成各生成元的指数和向量. 对所得整数矩阵求 Smith normal form, 即可计算 $`\Pi_{m,n}^{\mathrm{ab}}`$. 要进一步比较两个群的有限商, 可以固定有限群 $G$, 检查生成元到 $G$ 的赋值是否满足所有关系并生成 $G$. 每个满射的核给出一个 Galois cover. 两个满射恰在相差一个 $G$ 的自同构时有相同的核, 所以按覆盖计数时要按核去重.

例如, $`X_{3,13}`$ 和 $`X_{4,2}`$ 的基本群对应 Stover 的 $`\Gamma_{12}`$ 和 $`\Gamma_{20}`$. 两者的 abelianization 都是 $\mathbb{Z}/2\mathbb{Z}\times\mathbb{Z}/14\mathbb{Z}$. 论文计算得到 $`\Pi_{3,13}`$ 有一个 $`S_3`$ 商, 而 $`\Pi_{4,2}`$ 有四个, 按核计数. 换成曲面语言, 两边分别有一个和四个次数为 $6$, 覆盖变换群为 $`S_3`$ 的连通 Galois cover. 这足以区分它们的代数基本群. 对上表中的四组, 论文通过 Shimura variety 的共轭与辅助覆盖辨认相应的 Galois conjugate 曲面, 从而证明整个代数基本群同构. [Algebraic fundamental groups of fake projective.pdf](<Algebraic fundamental groups of fake projective.pdf>), 表 1, 事实 4.2, 第 7 节及附录.

## 多重典范嵌入

### 符号规范化

曲面, 曲线及除子用普通大写字母表示. 这里 $X$, $Y$, $Z$ 表示曲面, $D$ 表示一般除子, $`K_X`$ 表示 $X$ 的典范除子.

设 $X$ 是 「假射影平面」. 记 $`\mathscr{\Omega}_X^1`$ 为 「余切层」, 在局部坐标 $`z_1,z_2`$ 下由 $`dz_1,dz_2`$ 生成. 记 $`\mathcal{K}_X`$ 为 「典范线丛」, 其截面层为 「典范层」 $`\mathscr{\omega}_X=\bigwedge^2\mathscr{\Omega}_X^1`$. 这个层由 $`dz_1\wedge dz_2`$ 局部生成. 换坐标时, 生成元乘上坐标变换的 Jacobian determinant. 取一个非零有理 $2$-形式, 其零极点除子给出 「典范除子」 $`K_X`$, 且 $`\mathscr{\omega}_X\cong\mathscr{O}_X(K_X)`$.

对正整数 $m$, 典范线丛的 「$m$ 次张量幂」 $`\mathcal{K}_X^{\otimes m}`$ 的截面层为 $`\mathscr{\omega}_X^{\otimes m}\cong\mathscr{O}_X(mK_X)`$. 记 $`V_m=H^0(X,\mathscr{\omega}_X^{\otimes m})\cong H^0(X,mK_X)`$ 为其 「全局截面空间」. 「完全线性系」 $`|mK_X|`$ 由 $`V_m`$ 中的非零截面按比例取等价得到, 每个等价类对应一个截面的零点除子.

一般地, 给定线丛 $\mathcal{L}$ 及其全局截面空间中的非零线性子空间 $V$, 「线性系」 (linear system) 由 $V$ 中的非零截面按非零常数倍识别得到. 取全部全局截面时, 得到 「完全线性系」 (complete linear system). 对于除子 $D$, $`|D|`$ 读作 「$D$ 的完全线性系」, 由所有与 $D$ 线性等价的有效除子组成. 这里 $`|D|`$ 两侧各是一条竖线. 双竖线记号 $\lVert D\rVert$ 的含义取决于上下文.

在光滑代数曲面上, 除子可写成有限和 $`E=\sum_i n_i C_i`$, 其中 $`C_i`$ 是互不相同的不可约曲线, $`n_i`$ 是整数. 若每个 $`n_i\ge 0`$, 就称 $E$ 为 「有效除子」 (effective divisor), 记作 $E\ge 0$. 例如, $`2C_1+C_2`$ 是有效除子, $`C_1`$ 的重数为 $2$. $`C_1-C_2`$ 的系数有负值.

线丛的非零全局截面在局部平凡化中由正则函数表示. 这些函数沿各不可约曲线的消失阶数给出截面的有效零点除子. 如果截面处处不为零, 得到的是零除子. 因此可将 「完全线性系」 写为 $`|D|=\lbrace E\ge 0\mid E\sim D\rbrace`$, 其中 $E\sim D$ 表示 「线性等价」.

#### 除子对应的线丛与张量积

在光滑复代数曲面 $X$ 上, 除子 $D$ 对应的线丛的截面层记作 $`\mathscr{O}_X(D)`$. 它在非空开集 $U$ 上的截面可写成有理函数:

$$
\mathscr{O}_X(D)(U)=\lbrace0\rbrace\cup
\left\lbrace h\in\mathbb{C}(X)^\times\mid
\mathop{\mathrm{div}}(h)|_U+D|_U\ge 0\right\rbrace.
$$

若 $D$ 在一条不可约曲线 $C$ 上的系数为 $a$, 截面沿 $C$ 的阶数就必须至少为 $-a$. 例如, $a=2$ 时允许至多二阶极点, $a=-2$ 时要求至少二阶零点.

在同一个局部坐标图上, 若 $D$ 和 $E$ 的局部方程分别是 $f$ 和 $g$, 则 $`\mathscr{O}_X(D)`$ 与 $`\mathscr{O}_X(E)`$ 的局部生成元分别为 $\frac{1}{f}$ 和 $\frac{1}{g}$. 乘法把 $(\frac{1}{f})\otimes(\frac{1}{g})$ 送到 $\frac{1}{fg}$. 由于 $fg$ 是 $D+E$ 的局部方程, 乘积生成 $`\mathscr{O}_X(D+E)`$. 有理函数的乘法在重叠的开集上一致, 因此这些局部同构拼成

$$
\mathscr{O}_X(D)\otimes_{\mathscr{O}_X}\mathscr{O}_X(E)
\cong \mathscr{O}_X(D+E).
$$

![三个局部坐标图画出同一条曲线及其横截面, 局部方程分别为 u 的二次, 三次和五次方](figures/divisor-multiplicity.svg)

在 $C$ 的光滑点附近, 取局部坐标 $(u,v)$, 使曲线 $C$ 由 $u=0$ 定义. 图中橙色虚线 $v=0$ 横穿 $C$, 在交点处, $u^2$, $u^3$ 和 $u^5$ 分别消失 $2$, $3$ 和 $5$ 阶. 三幅图的蓝线是同一条曲线, 重数由横截面上的消失阶数给出. 同理, 两个 $`2K_X`$ 的截面相乘, 得到 $`4K_X`$ 的截面.

#### 从截面到多重典范映射

当 $`V_m\ne 0`$ 时, 记 「$m$ 重典范映射」 为

$$
\varphi_m=\varphi_{|mK_X|}\colon X\dashrightarrow\mathbb{P}(V_m^\vee).
$$

这里 $`V_m^\vee`$ 是 $`V_m`$ 的 「对偶空间」, $`\mathbb{P}(V_m^\vee)`$ 参数化其中的一维子空间. 对 $x\in X$, 截面取值 $s\mapsto s(x)$ 落在线丛 $`\mathcal{K}_X^{\otimes m}`$ 在 $x$ 处的一维纤维 $`(\mathcal{K}_X^{\otimes m})_x`$ 中. 选定纤维生成元后, 这个取值映射就是 $`V_m`$ 上的线性泛函. 换生成元只会把泛函乘上非零常数, 所以只要它非零, 就确定同一个射影点. 选定截面基 $`s_0,\ldots,s_N`$ 后, 该点写成 $`[s_0(x):\cdots:s_N(x)]`$.

虚箭头 $\dashrightarrow$ 表示 「有理映射」. 在所有截面同时为零的 「基点」 处, 上述射影坐标无定义. 没有基点时, $`\varphi_m`$ 是态射, 可用实箭头 $\to$. 当 $`mK_X`$「很充足」 时, $`\varphi_m`$ 是闭嵌入, 称为 「多重典范嵌入」 (pluricanonical embedding).

当 $m=1$ 时, 若 $`|K_X|`$ 给出的映射是闭浸入, 称为 「典范嵌入」 (canonical embedding). 若用正整数 $p$ 表示倍数, 则由 $`|pK_X|`$ 给出的闭浸入称为 「$p$ 重典范嵌入」 (p-canonical embedding). 其中 $p=2$ 时称为 「双典范嵌入」 (bicanonical embedding). 假射影平面的 $`|K_X|`$ 为空, 所以没有由 $`|K_X|`$ 给出的典范映射.

### 「浸入」 与 「射影嵌入」

态射 $f\colon X\to Y$ 称为 「浸入」 (immersion), 如果它可以分解为 $X\xrightarrow{i}U\xrightarrow{j}Y$, 其中 $i$ 是 「闭浸入」 (closed immersion), $j$ 是 「开浸入」 (open immersion). 这意味着 $X$ 可视为 $Y$ 的 「局部闭子概形」 (locally closed subscheme). 在 $U$ 的仿射开集上, 定义 $X$ 的理想给出它的概形结构.

例如, 取 $`\mathbb{P}^2_{\mathbb{C}}`$ 中的一条直线 $L$ 和一点 $p\in L$. 包含映射 $`L\setminus\lbrace p\rbrace\to\mathbb{P}^2_{\mathbb{C}}`$ 是浸入, 因为 $L\setminus\lbrace p\rbrace$ 在开子概形 $`U=\mathbb{P}^2_{\mathbb{C}}\setminus\lbrace p\rbrace`$ 中仍由 $L$ 的线性方程定义.

![直线去掉一点后, 经闭浸入进入去点射影平面, 再经开浸入进入射影平面](figures/locally-closed-immersion.svg)

#### 「开浸入」 与 「闭浸入」 的定义

- 「开浸入」 (open immersion) 是通过态射 $f\colon X\to Y$ 将 $X$ 同构到某个开子概形 $`(U,\mathscr{O}_Y|_U)`$, 其中 $U$ 是 $Y$ 的开子集. 若 $Y=\mathop{\mathrm{Spec}} A$, 基本开集 $D(g)$ 给出例子 $`\mathop{\mathrm{Spec}} A_g\hookrightarrow\mathop{\mathrm{Spec}} A`$, 其中 $`A_g`$ 是将 $g$ 变成可逆元所得的 「局部化」 (localization).
- 「闭浸入」 (closed immersion) 要求 $f$ 在底层拓扑空间上给出 $X$ 到 $Y$ 的某个闭子集的同胚, 且自然层态射 $`\mathscr{O}_Y\to f_{\ast}\mathscr{O}_X`$ 是满射. 它的核是定义该闭子概形的 「理想层」 (ideal sheaf). 若 $Y=\mathop{\mathrm{Spec}} A$, 每个闭浸入都可写为 $\mathop{\mathrm{Spec}}(A/\mathfrak{a})\hookrightarrow\mathop{\mathrm{Spec}} A$.

对坐标环取谱时, 空间上的箭头与环同态的方向相反.

![上排比较开浸入和闭浸入, 下排展示平方映射的两个局部坐标表达式](figures/immersion-atlas.svg)

例如, $\mathop{\mathrm{Spec}}(\mathbb{C}[t]/(t))$ 和 $\mathop{\mathrm{Spec}}(\mathbb{C}[t]/(t^2))$ 在仿射直线上有相同的底层闭点. 第二个商环中 $t$ 的像是非零的 「幂零元」 (nilpotent element), 所以两者的概形结构不同. 前面的射影平面示意图中, $U$ 直接继承射影平面的结构层, 而 $L\cap U$ 的结构层由 $L$ 的定义方程在 $U$ 上取商得到.

#### 「概形态射」 与 「流形态射」

「概形态射」 (scheme morphism) 是 「局部环化空间」 (locally ringed space) 的态射. 它由连续映射 $f\colon X\to Y$ 和 「结构层」 (structure sheaf) 的层态射 $`f^\#\colon\mathscr{O}_Y\to f_{\ast}\mathscr{O}_X`$ 组成. 对每个 $x\in X$, 诱导的茎映射

$$
f_x^\#\colon\mathscr{O}_{Y,f(x)}\longrightarrow\mathscr{O}_{X,x}
$$

必须是 「局部环同态」 (local ring homomorphism), 即 $`(f_x^\#)^{-1}(\mathfrak{m}_{X,x})=\mathfrak{m}_{Y,f(x)}`$, 其中 $`\mathfrak{m}_{X,x}`$ 和 $`\mathfrak{m}_{Y,f(x)}`$ 分别是两个局部环的极大理想. 等价地, $Y$ 上的函数芽在 $f(x)$ 处消失, 当且仅当它拉回后在 $x$ 处消失.

光滑流形的态射是 「光滑映射」 (smooth map), 它把光滑函数拉回为光滑函数. 复流形的态射是 「全纯映射」 (holomorphic map), 它把全纯函数拉回为全纯函数. 两者也有局部环化空间的描述, 分别使用光滑函数层和全纯函数层. 概形的结构层还可以记录奇点处的局部环以及幂零元.

流形意义下的 「浸入」 要求每一点的微分 $`df_x\colon T_xX\to T_{f(x)}Y`$ 都是单射. 光滑复代数簇之间的概形浸入经 「解析化」 (analytification) 后是复流形意义下的浸入. 反过来, 平方映射 $`\mathbb{G}_{m,\mathbb{C}}\to\mathbb{G}_{m,\mathbb{C}}`$ 在复点上给出 $z\mapsto z^2$. 其导数 $2z$ 在 $\mathbb{C}^\times$ 上处处非零, 所以它是复流形意义下的浸入. 由于 $z$ 和 $-z$ 有相同的像, 而概形浸入在点上是单射, 该映射不是概形浸入.

在 $1$ 附近选取一个足够小的开圆盘. 平方映射将 $1$ 和 $-1$ 各自附近的一个开邻域双全纯地映到该圆盘.

上面坐标图册的下排给出平方映射在两个局部坐标图中的表达式. 两个坐标图的中心都映到目标图的中心.

#### 「嵌入」 与 「浸入」

在拓扑学中, 「拓扑嵌入」 (topological embedding) 要求 $f\colon X\to f(X)$ 是同胚, 其中像 $f(X)$ 取目标空间的 「子空间拓扑」 (subspace topology).

在微分几何中, 「浸入」 要求每一点的微分单射, 因此允许不同的点映到同一点, 如前面的平方映射. 「光滑嵌入」 (smooth embedding) 要求这个浸入同时是拓扑嵌入.

在代数几何中, 「浸入」 已经把源概形同构到目标中的一个局部闭子概形, 因此在点上是单射, 并保留像的概形结构. 单独使用 「嵌入」 (embedding) 时, 具体含义取决于上下文. 「闭嵌入」 (closed embedding) 指闭浸入. 「射影嵌入」 (projective embedding) 是到射影空间的闭浸入, 其像在整个目标射影空间中闭.

回到射影平面中的直线, $`L\setminus\lbrace p\rbrace\hookrightarrow\mathbb{P}^2_{\mathbb{C}}`$ 是浸入, 其像的闭包是整条直线 $L$. 整条直线的包含映射 $`L\hookrightarrow\mathbb{P}^2_{\mathbb{C}}`$ 是射影嵌入, 由一个齐次线性方程定义.

#### 多重典范映射的嵌入判据

对无基点的 $`|mK_X|`$, 由于 $X$ 是射影曲面, $`\varphi_m`$ 是 「固有态射」 (proper morphism). 固有的浸入必为闭浸入, 因此在此只需证明 $`\varphi_m`$ 是浸入. 具体检验时, 可检查 $`|mK_X|`$ 是否分离任意两个不同的点, 以及是否分离每一点的切向量. 微分处处单射只保证切向量的分离.

设 $`Y=\mathbb{P}(V_m^\vee)`$, 且 $`|mK_X|`$ 无基点. 对复射影曲面 $X$, $`\varphi_m\colon X\to Y`$ 是闭浸入, 当且仅当它把不同的闭点映到不同的点, 且对每个闭点 $x$, 诱导的 「切空间」 (Zariski tangent space) 映射 $`d\varphi_{m,x}\colon T_xX\to T_yY`$ 是单射, 其中 $`y=\varphi_m(x)`$.

由 $`T_xX=(\mathfrak{m}_{X,x}/\mathfrak{m}_{X,x}^2)^\vee`$ 可知, 切空间映射单射等价于 「余切空间」 上的拉回满射:

$$
\mathfrak{m}_{Y,y}/\mathfrak{m}_{Y,y}^2
\longrightarrow
\mathfrak{m}_{X,x}/\mathfrak{m}_{X,x}^2.
$$

闭浸入使局部环映射 $`\mathscr{O}_{Y,y}\to\mathscr{O}_{X,x}`$ 满射, 因而满足这个一阶条件. 反过来, 在这里可用 $`\varphi_m`$ 的固有性将点分离与切向量分离合起来推出闭浸入.

实际计算时, 取一组截面基 $`s_0,\ldots,s_N`$, 并令 $`s_0(x)\ne 0`$. 在对应的目标仿射坐标图中, $`\varphi_m`$ 的坐标函数是 $`\frac{s_i}{s_0}`$. 切向量分离等价于

$$
d(\frac{s_1}{s_0})_x,\ldots,d(\frac{s_N}{s_0})_x
\quad\text{张成}\quad T_x^{\ast}X.
$$

由于 $X$ 是光滑曲面, $`T_x^{\ast}X`$ 为二维. 因此在每个点找到两个线性无关的截面比值微分即可验证切向量分离. 点分离须另行检查. 前面的平方映射处处满足切空间条件, 但 $1$ 和 $-1$ 映到同一点.

### 不规则度与规则曲面

对光滑连通复射影曲面 $X$, 「不规则度」 (irregularity) 定义为

$$
q(X)=h^1(X,\mathscr{O}_X)
=\dim_{\mathbb{C}}H^1(X,\mathscr{O}_X).
$$

由 Hodge decomposition 和 Hodge symmetry, $`q(X)=h^{0,1}(X)=h^{1,0}(X)=h^0(X,\mathscr{\Omega}_X^1)`$, 且第一 Betti number 满足 $`b_1(X)=2q(X)`$. 因此 $q$ 数线性无关的全局全纯 $1$-形式, $`p_g`$ 则数全局全纯 $2$-形式. $q$ 也是 $X$ 的 Albanese variety 的维数.

$q=0$ 的曲面称为 「规则曲面」 (regular surface), $q>0$ 的称为 「不规则曲面」 (irregular surface). 两类曲面都可以是光滑的. 例如, 设 $E$ 是椭圆曲线. 光滑曲面 $E\times\mathbb{P}^1$ 的全局全纯 $1$-形式都由 $E$ 上的全纯 $1$-形式沿投影拉回, 因为 $\mathbb{P}^1$ 没有非零的全局全纯 $1$-形式. 因此 $q(E\times\mathbb{P}^1)=1$.

### Hodge 菱形与数值不变量

对光滑复射影曲面, Hodge number $`\,h^{p,q}(X)=\dim_{\mathbb C}H^q(X,\mathscr{\Omega}^p_X)`$ 按总次数 $p+q$ 排成 Hodge diamond. 假射影平面的 Betti number 依次为 $(1,0,1,0,1)$. 每行之和等于相应的 Betti number. 由 Hodge symmetry 和射影性给出的非零超平面类, 得到

$$
\begin{array}{ccccc}
&&h^{0,0}=1&& \\
&h^{1,0}=0&&h^{0,1}=0& \\
h^{2,0}=0&&h^{1,1}=1&&h^{0,2}=0 \\
&h^{2,1}=0&&h^{1,2}=0& \\
&&h^{2,2}=1&&
\end{array}
$$

由图读出 $q(X)=h^{0,1}=0$ 和 $`p_g(X)=h^{2,0}=0`$. 取 $p=0$ 的三项作交错和, 得到 holomorphic Euler characteristic. 对各行之和作交错和, 则得到 topological Euler characteristic.

$$
\begin{aligned}
\chi(X,\mathscr{O}_X)&=h^{0,0}-h^{0,1}+h^{0,2}=1-q+p_g=1, \\
e(X)&=\sum_{i=0}^4(-1)^i b_i(X)=1-0+1-0+1=3.
\end{aligned}
$$

「第二 Chern 数」 $`c_2(X)=\int_X c_2(T_X)`$ 由切丛的第二 Chern 类积分得到. 由 Chern–Gauss–Bonnet theorem, $`c_2(X)=e(X)=3`$. Noether formula 给出

$$
12\chi(X,\mathscr{O}_X)=K_X^2+c_2(X),
\qquad K_X^2=12-3=9.
$$

这里 $`K_X^2=K_X\cdot K_X`$ 是典范除子的自交数. 若 $`|2K_X|`$ 给出嵌入, 超平面类为 $`2K_X`$, 所以曲面次数为 $`(2K_X)^2=36`$. 普通射影平面有相同的 Hodge diamond, 而双典范截面维数不同.

#### Néron–Severi 群与 Picard number

Néron–Severi 群由除子模「代数等价」得到. 用线丛表示时, $\mathrm{Pic}(X)$ 是线丛的同构类在张量积下组成的群, $`\mathrm{Pic}^0(X)`$ 是与平凡线丛代数等价的线丛组成的子群.

$$
\mathrm{NS}(X)=\frac{\mathrm{Pic}(X)}{\mathrm{Pic}^0(X)},
\qquad \rho(X)=\mathrm{rk}\,\mathrm{NS}(X).
$$

例如, $`\mathrm{NS}(\mathbb P^2)=\mathbb Z\cdot[H]`$, 其中 $H$ 是一条直线. 对假射影平面, $q(X)=0$ 使 $`\mathrm{Pic}^0(X)`$ 平凡. 由于 $`b_2(X)=1`$, Picard number 至多为 $1$, 而充足除子类提供一个非零的数值类, 因此 $`\rho(X)=1`$. 任意除子类在实数值除子空间中都与充足类成比例. 这个秩只计自由部分, 群中仍可能有「挠元」.

#### 线性等价与数值等价

设 $D,E$ 是光滑射影曲面 $X$ 上的除子.

- 「线性等价」 (linear equivalence) 记作 $D\sim E$. 这表示存在非零有理函数 $f$, 使 $D-E=\mathop{\mathrm{div}}(f)$. 等价地, 两个除子对应的线丛同构, 即 $`\mathscr{O}_X(D)\cong\mathscr{O}_X(E)`$.
- 「数值等价」 (numerical equivalence) 记作 $D\equiv E$. 这表示对 $X$ 上每条不可约曲线 $C$, 都有 $D\cdot C=E\cdot C$.

线性等价推出代数等价, 进而推出数值等价. 例如, 若 $D$ 对应一个非平凡「挠线丛」 (torsion line bundle), 则存在正整数 $n$ 使 $nD\sim 0$. 对任意不可约曲线 $C$, 有

$$
n(D\cdot C)=(nD)\cdot C=0.
$$

因此 $D\equiv 0$, 而该线丛的非平凡性给出 $D\not\sim 0$. 前面的「完全线性系」 $`|D|`$ 由与 $D$ 线性等价的有效除子组成. 假射影平面的 Picard number 为 $1$, 表示实数值除子空间为一维. 因此, 具有相同交数的两个除子仍可能对应不同的线丛.

### 复球度量与典范线丛的正曲率

复球一致化给出 $`X=\mathbb B^2/\Pi`$, 其中 $\mathbb B^2$ 是 $\mathbb C^2$ 中的开单位球. 无挠余紧格子 $\Pi$ 的作用自由且适当不连续, 因此商是紧致光滑复曲面. 复球的标准 Kähler 度量下降到商, 其 Ricci 形式满足 $\mathrm{Ric}(\omega)=-\lambda\omega$, 其中 $\lambda>0$. [Prasad–Yeung](https://arxiv.org/abs/math/0512115)

#### 从对偶度量到 Chern 曲率

说「$`K_X`$ 的曲率」时, 指典范除子所对应的典范线丛 $`\mathcal{K}_X=\bigwedge^2 T_X^\vee`$ 在给定 Hermitian 度量下的 Chern 曲率. 在局部复坐标 $`z_1,z_2`$ 中, 设切丛度量矩阵为 $`g=(g_{j\bar k})`$, 典范线丛的局部全纯生成元为 $`\sigma=dz_1\wedge dz_2`$. 余切丛使用对偶度量, 所以其度量行列式是切丛度量行列式的倒数. 取最高外幂便得到

$$
\lVert\sigma\rVert^2=\frac{1}{\det g},
\qquad
\log\lVert\sigma\rVert^2=-\log\det g.
$$

在此曲率约定下, Ricci 形式为 $`\mathrm{Ric}(\omega)=-i\,\partial\bar\partial\log\det g`$. 代入线丛的 Chern 曲率公式, 得到

$$
\begin{aligned}
i\Theta_{\mathcal K_X}
&=-i\,\partial\bar\partial\log\lVert\sigma\rVert^2 \\
&=i\,\partial\bar\partial\log\det g \\
&=-\mathrm{Ric}(\omega).
\end{aligned}
$$

换局部全纯生成元时, 长度平方乘上某个处处非零的全纯函数的模平方. 这个因子的对数经 $\partial\bar\partial$ 后为零, 因此上式给出全局曲率形式. [Demailly, *Structure Theorems for Compact Kähler Manifolds*](https://www-fourier.univ-grenoble-alpes.fr/~demailly/manuscripts/kscv10.pdf)

#### 从复球度量到充足性

对复球商的度量, $`\mathrm{Ric}(\omega)=-\lambda\omega`$, 因而

$$
i\Theta_{\mathcal{K}_X}=\lambda\omega>0.
$$

正性表示这张曲率形式在每个非零复切方向上都给出正值. 在紧致的 $X$ 上, Kodaira embedding theorem 于是保证 $`\mathcal{K}_X`$ 的充分高次张量幂给出射影嵌入, 从而 $X$ 是射影曲面且 $`K_X`$ 充足. 上一节的数值等式 $`K_X^2=3c_2(X)`$ 与复球商相符. [Demailly, *Analytic Methods in Algebraic Geometry*](https://www-fourier.ujf-grenoble.fr/~demailly/manuscripts/analmeth.pdf)

### 假射影平面上的典范倍数

假射影平面满足 $`b_1=0`$, 故 $q=0$, 是规则曲面. 这里 $`p_g=0`$, $`K_X`$ 充足且 $`K_X^2=9`$. 由 $`p_g=0`$ 可知 $`|K_X|`$ 为空. 对光滑射影曲面 $X$ 上的除子 $D$, Riemann–Roch theorem 给出

$$
\chi(\mathscr{O}_X(D))=\chi(\mathscr{O}_X)+\frac12 D\cdot(D-K_X).
$$

Euler characteristic $\chi$ 是上同调维数的交错和 $h^0-h^1+h^2$. 对假射影平面, $`\chi(\mathscr{O}_X)=1-q+p_g=1`$. 代入 $`D=mK_X`$, 交数项为 $`m(m-1)K_X^2=9m(m-1)`$. 当 $m\ge 2$ 时, $`mK_X=K_X+(m-1)K_X`$ 且 $`(m-1)K_X`$ 充足, 所以 Kodaira vanishing theorem 给出 $`H^i(X,mK_X)=0`$($i>0$). 因此

$$
\dim V_m=h^0(X,mK_X)=1+\frac{9m(m-1)}{2}.
$$

- $m=2$ 时, 「双典范映射」 (bicanonical map) 总是到 $\mathbb{P}^9$ 的态射, 且与其像双有理. 对 Keum 的假射影平面, 它是闭嵌入, 像的次数为 $`(2K_X)^2=36`$. 此时 Reider's theorem 的很充足性判据要求辅助除子的自交至少为 $10$, 而辅助除子 $`K_X`$ 的自交为 $9$. [Di Brino 与 Di Cerbo](https://pure.mpg.de/rest/items/item_3117660_2/component/file_3117662/content) · [Borisov 与 Keum 的显式方程](https://arxiv.org/abs/1710.04501)
- $m\ge 3$ 时, 取辅助除子 $`A=(m-1)K_X`$, 则 $A^2\ge 36$. 由于 $X$ 的 Picard number 为 $1$, 每个非零有效除子 $D$ 都满足 $D^2>0$, 并且 $`(K_X\cdot D)^2=9D^2`$, 所以 $`K_X\cdot D\ge 3`$. 于是 $A\cdot D\ge 6$, 排除了 Reider's theorem 在 $A^2\ge 10$ 时列出的所有障碍, 故 $`K_X+A=mK_X`$ 很充足. 特别地, 「三重典范嵌入」 (tricanonical embedding) 把 $X$ 嵌入 $\mathbb{P}^{27}$, 像的次数为 $`(3K_X)^2=81`$. [Reider's theorem](https://annals.math.princeton.edu/1988/127-2/p04)

### Kodaira dimension 与曲面的双有理分类

大写 $H^0(X,\mathscr{F})$ 表示层 $\mathscr{F}$ 的 「全局截面空间」, 小写 $`h^0(X,\mathscr{F})=\dim_{\mathbb{C}} H^0(X,\mathscr{F})`$ 表示该空间的维数. 记

$$
p_m(X)=h^0(X,\mathscr{O}_X(mK_X)),\qquad m\ge 1.
$$

$`p_m`$ 称为 「第 $m$ 重典范亏格」 (m-th plurigenus), 即 $`\mathcal{K}_X^{\otimes m}`$ 的线性无关全局截面的最大数目. 其中 $`p_1=p_g`$, 对曲面就是全局全纯 $2$-形式空间的维数. 当 $`p_m>0`$ 时, 选取 $`p_m`$ 个基截面, 可在没有基点的地方用截面取值写出射影坐标. 截面数决定目标射影空间的维数 $`p_m-1`$, 而实际像的维数至多为 $\dim X$.

看整列 $`p_1,p_2,\ldots`$ 有两个用途. 先看哪些次数有截面, 就知道哪些完全线性系可以给出有理映射. 例如, 假射影平面在 $m=1$ 时没有典范截面, 但 $m=2$ 时已有十个截面可用来写双典范坐标. 再看截面数的长期增长, 就能区分双有理类型. 比如, K3 surface 的典范线丛平凡, 因此每个 $m\ge 1$ 都有 $`p_m=1`$. 其典范映射始终只有一个点作为像.

对光滑连通复射影曲面, 若所有 $`p_m`$ 都为零, 定义 $\kappa(X)=-\infty$. 否则, Kodaira dimension $\kappa(X)$ 是这些多重典范映射的像闭包的最大维数. 等价地, 沿充分大的, 可被某个固定正整数整除的 $m$, $`p_m`$ 的增长量级为 $m^{\kappa(X)}$. 这个限定允许某些次数没有截面. 考察较高次的 $`mK_X`$, 可以看出典范截面最终能给出多少维的信息. [Reid, *Chapters on Algebraic Surfaces*](https://mreid.warwick.ac.uk/surf/Reid_Park_City_chapters.pdf)

$`p_m`$ 和 $\kappa(X)$ 都是 「双有理不变量」 (birational invariant), 所以在曲面上吹起一点不会改变它们. 先取 「极小模型」 (minimal model), 再按 $\kappa$ 区分下列几种结构. [Reid, *Chapters on Algebraic Surfaces*](https://mreid.warwick.ac.uk/surf/Reid_Park_City_chapters.pdf)

| $\kappa(X)$ | $`p_m`$ 的行为 | 曲面结构与例子 |
| --- | --- | --- |
| $-\infty$ | 所有 $`p_m=0`$ | 双有理等价于直纹曲面, 如 $\mathbb{P}^2$ 与 $\mathbb{P}^1\times C$. |
| $0$ | 有截面的次数上 $`p_m=1`$ | 极小模型包括 K3 surface, Enriques surface, 阿贝尔曲面和双椭圆曲面. |
| $1$ | 线性量级增长 | 高次典范映射给出以曲线为底的椭圆纤维化. 例如 $E\times C$, 其中 $E$ 是椭圆曲线且 $g(C)\ge 2$. |
| $2$ | 二次量级增长 | 「一般型曲面」 (surface of general type), 例如假射影平面. |

普通射影平面与假射影平面都满足 $`p_1=0`$. 在普通射影平面上, 若 $H$ 是直线除子, 则 $`K_{\mathbb{P}^2}\sim-3H`$, 所以所有 $`p_m`$ 都为零, $\kappa=-\infty$. 假射影平面则有 $`p_m=1+\frac{9m(m-1)}{2}`$($m\ge 2$), 故 $`p_2=10`$, $`p_3=28`$, 而二次增长给出 $\kappa=2$. 这个比较说明同一个 $`p_g`$ 可以对应不同的双有理分类. [Borisov 与 Keum, *Explicit Equations of a Fake Projective Plane*](https://arxiv.org/abs/1802.06333)

假射影平面的前六项依次是 $0,10,28,55,91,136$. 对双典范嵌入, 三次齐次多项式限制到 $X$ 后是 $`6K_X`$ 的截面. 目标截面空间的维数为 $`p_6(X)=136`$. 若这 $220$ 个三次单项式的限制张成该空间, 则三次关系空间的维数为 $`220-p_6(X)=84`$.

### 齐次方程空间的维数

设 $`|mK_X|`$ 给出到 $\mathbb{P}^N$ 的闭嵌入, 其中 $`N=\dim V_m-1`$. 取 $d\ge 1$. 射影坐标 $`x_0,\ldots,x_N`$ 中的 $d$ 次单项式 $`x_0^{a_0}\cdots x_N^{a_N}`$ 对应非负整数解 $`a_0+\cdots+a_N=d`$. 这些单项式构成 「$d$ 次齐次多项式空间」 的一组基, 故其维数为 $\binom{N+d}{d}$.

将每个 $`x_i`$ 换成对应的截面 $`s_i`$, 就得到 「限制映射」, 也就是截面的乘法映射

$$
\mu_d\colon \mathop{\mathrm{Sym}}^d V_m\longrightarrow V_{dm}.
$$

在曲面上恒为零的齐次多项式恰好构成 $`\ker\mu_d`$. 由 「秩–零化度定理」 得

$$
\dim\ker\mu_d=\binom{N+d}{d}-\mathop{\mathrm{rank}}\mu_d
\ge \binom{N+d}{d}-\left(1+\frac92 dm(dm-1)\right).
$$

当 $`\mu_d`$ 满射时取等号. 对 $\mathbb{P}^9$ 中的 「双典范嵌入」, $m=2$, 于是

| 次数 $d$ | 齐次多项式空间的维数 | 截面空间 $`V_{2d}`$ 的维数 | 方程空间 |
| --- | ---: | ---: | --- |
| $2$ | $\binom{11}{2}=55$ | $`h^0(X,4K_X)=55`$ | 当且仅当 $`\mu_2`$ 满射时没有二次方程 |
| $3$ | $\binom{12}{3}=220$ | $`h^0(X,6K_X)=136`$ | 至少有 $220-136=84$ 个线性独立的三次方程 |

设 $`S=\mathbb{C}[x_0,\ldots,x_N]`$, 记嵌入像 $X\subset\mathbb{P}^N$ 的 「齐次定义理想」 为 $`\mathfrak{a}_X\subset S`$. 它的 $d$ 次部分是 $`(\mathfrak{a}_X)_d=\ker\mu_d`$. 其关联的 「理想层」 记为 $`\mathscr{I}_X=\widetilde{\mathfrak{a}_X}\subset\mathscr{O}_{\mathbb{P}^N}`$. 因此, 要计算 $`\mathfrak{a}_X`$ 在三次需要多少新生成元, 就求商空间 $`(\mathfrak{a}_X)_3/(S_1(\mathfrak{a}_X)_2)`$ 的维数, 其中 $`S_1`$ 是一次齐次多项式空间.

### 两个显式模型的系数矩阵

取 Borisov 与 Lihn 所研究的 Keum 假射影平面 $`(a=7,p=2,\lbrace7\rbrace,D_3 2_7)`$. 它有两个显式嵌入. 一个取 「超平面除子」 $`L=2K_X`$, 另一个取 $L=5H$, 其中 $H$ 是满足 $`K_X\sim 3H`$ 的除子, 故 $`H^2=\frac{K_X^2}{9}=1`$. 两个模型都由 $`|L|`$ 给出. [Borisov 与 Lihn 的构造](https://arxiv.org/abs/2301.09155)

将每条 $d$ 次齐次方程按固定顺序展开成单项式, 系数排成一行. 每列对应一个单项式, 每行对应一条显式方程. 对一般的超平面除子 $L$, 只要 $`dL-K_X`$ 充足, Kodaira vanishing theorem 和曲面的 Riemann–Roch theorem 便给出 $`h^0(X,dL)=1+\tfrac12(dL)\cdot(dL-K_X)`$. 两个模型在 $d=1$ 以及下表的方程次数都满足此条件.

| 计算项 | 双典范嵌入 | 次数 $25$ 的嵌入 |
| --- | --- | --- |
| 超平面除子 $L$ | $`2K_X`$ | $5H$ |
| $h^0(X,L)$ 与目标空间 | $1+\tfrac12(2\cdot 9)=10$, 故为 $\mathbb{P}^9$ | $1+\tfrac12(5\cdot 2)=6$, 故为 $\mathbb{P}^5$ |
| 曲面次数 $L^2$ | $`4K_X^2=36`$ | $25H^2=25$ |
| 方程次数 $d$ | $3$ | $6$ |
| 单项式数, 即矩阵列数 | $\binom{12}{3}=220$ | $\binom{11}{6}=462$ |
| 限制映射的目标维数 $h^0(X,dL)$ | $`h^0(X,6K_X)=1+\tfrac12(6\cdot 5\cdot 9)=136`$ | $h^0(X,30H)=1+\tfrac12(30\cdot 27)=406$ |
| 方程空间的维数下界 | $220-136=84$ | $462-406=56$ |
| 论文所给方程组的系数矩阵 | $84\times220$ | $56\times462$ |

曲面次数 $L^2$ 来自两个一般超平面与曲面的交数. 方程空间的维数则由限制映射 $`H^0(\mathbb{P}^N,\mathscr{O}_{\mathbb{P}^N}(d))\to H^0(X,dL)`$ 的秩决定. 要把表中的下界变成精确维数, 须验证限制映射满射, 也就是分别验证秩为 $136$ 和 $406$. 显式系数矩阵的行数来自论文构造的方程组. [双典范模型](https://arxiv.org/abs/1802.06333) · [次数 $25$ 的模型](https://arxiv.org/abs/2301.09155)

#### 双典范坐标替换与三次关系

$`C_3`$ 的输入是 $10\times10$ 的可逆坐标变换矩阵 $T$, 输出是 $220\times220$ 的可逆矩阵 $`C_3(T)`$.

$$
C_3\colon\mathop{\mathrm{GL}}_{10}(k)\longrightarrow\mathop{\mathrm{GL}}_{220}(k),
\qquad T\longmapsto C_3(T).
$$

输出只由 $T$ 和固定的三次单项式顺序决定. 每一行记录一个三次单项式代入 $Tx$ 后的展开系数.

本节矩阵公式中的 $k$ 表示方程的系数域, 即开篇的 $K$. 设 $`x=(x_0,\ldots,x_9)^{\mathsf T}`$ 为齐次坐标列. 可逆矩阵 $`T=(t_{ij})\in\mathop{\mathrm{GL}}_{10}(k)`$ 在射影空间上作用为 $[x]\mapsto[Tx]$. 写 $y=Tx$, 则 $`y_i=\sum_{j=0}^9 t_{ij}x_j`$. 例如, 代入 $`x_0^2x_1`$ 得到

$$
y_0^2y_1=\left(\sum_{j=0}^9 t_{0j}x_j\right)^2
\left(\sum_{j=0}^9 t_{1j}x_j\right).
$$

将全部 $220$ 个三次单项式 $`m_1,\ldots,m_{220}`$ 按固定顺序排成列向量 $`v_3(x)`$. 把每个 $`m_i(Tx)`$ 展开成 $`\sum_j c_{ij}m_j(x)`$, 系数按行组成 $`C_3(T)=(c_{ij})`$. 于是 $`v_3(Tx)=C_3(T)v_3(x)`$. 上例对应的行在 $`x_0^3`$ 列的系数为 $`t_{00}^2t_{10}`$, 在 $`x_0^2x_1`$ 列的系数为 $`t_{00}^2t_{11}+2t_{00}t_{01}t_{10}`$.

研究仓库的三次系数数据按非降三元组 $(a,b,c)$ 的 「字典序」 (lexicographic order) 排列, 其中 $0\le a\le b\le c\le 9$, 每个三元组对应单项式 $`x_ax_bx_c`$. 代码用 `combinations_with_replacement(range(10), 3)` 生成列表, 数据中的编号从 $1$ 开始. 等价地, 取变量序 $`x_0>x_1>\cdots>x_9`$, 把三次单项式按 `lex` 从大到小排列. 构造 $`C_3(T)`$ 时, 行与列均采用这份列表. [生成代码](https://github.com/bojuewang/fake-projective-planes/blob/main/src/fpp_tex_protocol.py#L15) · [数据格式说明](https://github.com/bojuewang/fake-projective-planes/blob/main/Project_3_Equations/report.md)

| 列编号 | 三元组 | 单项式 |
| ---: | --- | --- |
| $1$ | $(0,0,0)$ | $`x_0^3`$ |
| $2$ | $(0,0,1)$ | $`x_0^2x_1`$ |
| $10$ | $(0,0,9)$ | $`x_0^2x_9`$ |
| $11$ | $(0,1,1)$ | $`x_0x_1^2`$ |
| $55$ | $(0,9,9)$ | $`x_0x_9^2`$ |
| $56$ | $(1,1,1)$ | $`x_1^3`$ |
| $220$ | $(9,9,9)$ | $`x_9^3`$ |

例如, 在两变量情形, 取

$$
T=\begin{pmatrix}
1 & 1 \\
0 & 1
\end{pmatrix}
$$

代入后得到

$$
\begin{pmatrix}
(x_0+x_1)^3 \\
(x_0+x_1)^2x_1 \\
(x_0+x_1)x_1^2 \\
x_1^3
\end{pmatrix}
=
\begin{pmatrix}
1 & 3 & 3 & 1 \\
0 & 1 & 2 & 1 \\
0 & 0 & 1 & 1 \\
0 & 0 & 0 & 1
\end{pmatrix}
\begin{pmatrix}
x_0^3 \\
x_0^2x_1 \\
x_0x_1^2 \\
x_1^3
\end{pmatrix}.
$$

在十变量情形, $T$ 是一个可逆线性变换. 整个规则 $`T\mapsto C_3(T)`$ 是 「群表示」 (group representation). 依次代入给出 $`v_3(T_1T_2x)=C_3(T_1)C_3(T_2)v_3(x)`$, 由单项式的线性无关性可知 $`C_3(T_1T_2)=C_3(T_1)C_3(T_2)`$. $`C_3(T)`$ 的条目是 $`t_{ij}`$ 的三次多项式. 固定 $T$ 后, 代入对方程的系数却是线性的: 若 $`F(x)=a v_3(x)`$, 则 $`F(Tx)=(aC_3(T))v_3(x)`$.

设 $A,B\in k^{84\times220}$ 的行分别是两个完全双典范模型三次关系空间的基, 且这些关系生成各自的齐次理想. 记 $`A\sim_{X,k}B`$ 表示两矩阵定义的曲面 $`X_A`$ 与 $`X_B`$ 在 $k$ 上同构. 在这些假设下,

$$
\boxed{A\sim_{X,k}B\quad\Longleftrightarrow\quad
B=UAC_3(T)\quad
\text{对某些 }T\in\mathop{\mathrm{GL}}_{10}(k),\;
U\in\mathop{\mathrm{GL}}_{84}(k).}
$$

右乘 $`C_3(T)`$ 将 $A$ 的每条方程改写为代入 $Tx$ 后的方程, 左乘 $U$ 在所得的关系空间中换基. 因此 $[x]\mapsto[Tx]$ 从 $B$ 定义的模型映到 $A$ 定义的模型. 反过来, 任一 $k$ 上的同构 $`X_B\to X_A`$ 都通过拉回诱导 $`H^0(X_A,2K_{X_A})\cong H^0(X_B,2K_{X_B})`$. 由于两个嵌入都使用完整截面空间, 该同构在射影坐标中由某个 $T$ 给出, 代入后的三次关系基与 $B$ 的行由某个 $U$ 相联系.

用上面的两变量矩阵检验右乘. 取 $`F(x_0,x_1)=x_0^3-x_1^3`$, 其系数行为 $a=(1,0,0,-1)$. 代入 $`(x_0+x_1,x_1)`$ 后,

$$
aC_3(T)=(1,3,3,0),\qquad
F(x_0+x_1,x_1)=x_0^3+3x_0^2x_1+3x_0x_1^2.
$$

在双典范模型中, 同一次右乘 $`AC_3(T)`$ 将这个代入操作施加到全部 $84$ 条三次方程.

#### 张量幂, 对称幂与外幂

设 $V$ 是 $k$ 上的 $n$ 维向量空间, $d\ge 1$. 三个空间都可以从 $d$ 个向量的多线性乘积构造:

| 空间 | 构造 | 基的下标 | 维数 |
| --- | --- | --- | --- |
| 「张量幂」 (tensor power) $V^{\otimes d}$ | 纯张量 $`u_1\otimes\cdots\otimes u_d`$ 对每个因子线性, 保留因子所在的位置. | 所有有序下标 $`(i_1,\ldots,i_d)`$ | $n^d$ |
| 「对称幂」 (symmetric power) $\mathop{\mathrm{Sym}}^d V$ | 对张量幂取商, 把交换相邻因子前后的张量识别起来. 纯张量的像写作 $`u_1\cdots u_d`$. | $`i_1\le\cdots\le i_d`$ | $\binom{n+d-1}{d}$ |
| 「外幂」 (exterior power) $\bigwedge^d V$ | 对张量幂取商, 令任意两个因子相同的纯张量为零. 纯张量的像写作 $`u_1\wedge\cdots\wedge u_d`$. | $`i_1<\cdots<i_d`$ | $\binom nd$, 当 $d>n$ 时为 $0$ |

外幂的 「交替性」 (alternating property) 可从 $(u+v)\wedge(u+v)=0$ 看出. 展开得到 $u\wedge v=-v\wedge u$. 在较高次外幂中, 对相邻两个位置作同样的展开, 也得到交换相邻因子会变号. 若基域的特征为 $2$, 仍须用重复因子为零来定义外幂.

对称幂和外幂也有特征零下的子空间描述. 记 $`P_\sigma`$ 为置换 $`\sigma\in S_d`$ 对张量位置的作用, 令第 $i$ 个位置的新因子为原先第 $\sigma^{-1}(i)$ 个因子. 对称化与反对称化的投影分别为

$$
\frac{1}{d!}\sum_{\sigma\in S_d} P_\sigma,
\qquad
\frac{1}{d!}\sum_{\sigma\in S_d}\mathop{\mathrm{sgn}}(\sigma)P_\sigma.
$$

第一个投影的像由置换位置后保持不变的张量组成, 第二个的像由置换位置后乘上置换符号的张量组成. 两个像分别与上述对称幂和外幂的商空间自然同构.

#### 群作用如何诱导三个表示

设 $\rho\colon G\to\mathop{\mathrm{GL}}(V)$ 是一个 「线性表示」 (linear representation). 对 $g\in G$, 用同一个 $\rho(g)$ 作用于每个位置, 得到张量幂表示

$$
\rho(g)^{\otimes d}(u_1\otimes\cdots\otimes u_d)
=\rho(g)u_1\otimes\cdots\otimes\rho(g)u_d.
$$

逐因子作用与置换位置可交换, 因此它保留对称幂的商关系. 相同的因子经过同一个线性变换后仍相同, 因此它也保留外幂的商关系. 于是诱导出 $\mathop{\mathrm{Sym}}^d(\rho(g))$ 和 $\bigwedge^d(\rho(g))$. 例如, 在外幂中, $`u_1\wedge\cdots\wedge u_d`$ 被送到 $`\rho(g)u_1\wedge\cdots\wedge\rho(g)u_d`$.

对 $g,h\in G$, 先逐因子作用 $\rho(h)$, 再逐因子作用 $\rho(g)$, 等于逐因子作用 $\rho(gh)$. 三个空间上的算子都满足表示的乘法律. 取 $G=\mathop{\mathrm{GL}}(V)$, $\rho(T)=T$, 就得到标准表示的张量幂, 对称幂和外幂表示.

例如, 若 $`Te_0=ae_0+ce_1`$, $`Te_1=be_0+de_1`$, 则在外幂中

$$
(Te_0)\wedge(Te_1)=(ad-bc)e_0\wedge e_1.
$$

所以二维空间的最高外幂是一维表示, 作用的标量是 $\det T$. 同理, $n$ 维空间的最高外幂 $\bigwedge^n V$ 给出 「行列式表示」 (determinant representation). 这也对应曲面上局部生成元 $`dz_1\wedge dz_2`$ 换坐标时乘上 Jacobian determinant.

#### 对称幂的单项式计数

设 $V$ 的一组基为 $`e_0,\ldots,e_{n-1}`$. 「第 $d$ 次对称幂」 (symmetric power) $\mathop{\mathrm{Sym}}^d V$ 的基由乘积 $`e_0^{a_0}\cdots e_{n-1}^{a_{n-1}}`$ 组成, 其中 $`a_i\ge 0`$ 且 $`\sum_i a_i=d`$. 这些乘积允许重复取因子, 并忽略因子的顺序. 例如, $`e_0e_1e_0=e_0^2e_1`$, 只计一次.

用 「插板法」 (stars and bars) 计数. 将 $d$ 颗星用 $n-1$ 根竖线分成 $n$ 组, 允许空组. 第 $i$ 组的星数就是指数 $`a_i`$. 例如, $n=4$, $d=3$ 时, $\star\star\mid\star\mid\mid$ 对应 $(2,1,0,0)$, 也就是 $`e_0^2e_1`$. 从 $n+d-1$ 个位置任选 $d$ 个放星, 便得到

$$
\dim\mathop{\mathrm{Sym}}^d V=\binom{n+d-1}{d}.
$$

对双典范坐标, $n=10$, $d=3$, 所以维数为 $\binom{12}{3}=220$. 每组指数也唯一对应一个非降三元组 $(a,b,c)$, 只需把每个下标按其出现次数列出来. 这就是仓库的单项式编号所使用的同一批基元素.

线性变换 $T$ 在对称幂上逐因子作用, 将 $`u_1u_2u_3`$ 送到 $`(Tu_1)(Tu_2)(Tu_3)`$. 在特征零的系数域上, 按仓库顺序使用基向量 $`\frac{3!}{\alpha_0!\cdots\alpha_9!}e_0^{\alpha_0}\cdots e_9^{\alpha_9}`$, 其中 $`\sum_i\alpha_i=3`$. 这样三次方 $`(\sum_i x_i e_i)^3`$ 的坐标列恰好是 $`v_3(x)`$, 而 $\mathop{\mathrm{Sym}}^3(T)$ 在这组基下的矩阵就是 $`C_3(T)`$.

#### 求解坐标变换与验证等价

先求矩阵 $`N_B\in k^{220\times136}`$, 使其列构成 $\ker B$ 的一组基. 引入辅助标量 $z$, 在所选的域上求解

$$
AC_3(T)N_B=0,\qquad z\det T=1.
$$

第一式要求 $`AC_3(T)`$ 的每一行都与 $\ker B$ 中的每个列向量配对为零, 即属于 $B$ 的行空间. 第二式保证 $T$ 可逆, 因此 $`C_3(T)`$ 也可逆. $`AC_3(T)`$ 与 $B$ 的行空间均为 $84$ 维, 故行空间的包含关系就是相等.

找到 $T$ 后, 记 $`M=AC_3(T)`$. 选取一组使 $`M_J`$ 可逆的 $84$ 个列指标 $J$, 并以相同顺序取出 $B$ 的对应列 $`B_J`$. 由 $`B_J=UM_J`$ 得

$$
U=B_JM_J^{-1}.
$$

一对 $(T,U)$ 可作为 「精确等价证书」. 用证书所在域的精确运算检查 $\det T$ 和 $\det U$ 均非零, 并验证完整矩阵等式 $`B=UAC_3(T)`$. 若两个模型已经使用同一组射影坐标, 可取 $T=I$, 直接比较 $A$ 与 $B$ 在 $k$ 上的 「行最简阶梯形」 (reduced row echelon form).

允许换坐标时, 应注明证书所在的域. 在 $\mathbb{Q}(\sqrt{-7})$ 上找到解, 证明模型在该数域上同构. 在其代数闭包中找到解, 证明模型 「几何同构」 (geometrically isomorphic).

#### 在数域上判定两个矩阵是否属于同一轨道

固定一个以不可约多项式给出的 「数域」 $k=\mathbb{Q}[u]/(f)$. 给定上述假射影平面模型的矩阵 $A$ 和任一满秩候选 $R\in k^{84\times220}$, 要判定是否存在 $`T\in\mathop{\mathrm{GL}}_{10}(k)`$ 使 $`AC_3(T)`$ 与 $R$ 有相同的行空间. 以下计算在有解时还给出一个这样的 $T$.

记 $`W_A`$ 为 $A$ 在代数闭包 $\bar k$ 上的行空间. 保持 $`W_A`$ 的射影变换保持它生成的齐次理想, 因而限制为 $`X_A`$ 的自同构. 这个限制是忠实的. 若一个变换逐点固定 $`X_A`$, 则 $`X_A`$ 落在其矩阵的各个特征子空间的射影化之并中. $`X_A`$ 几何不可约, 故落在其中一个子空间内. 又因十个坐标截面线性无关, $`X_A`$ 张成 $\mathbb{P}^9$, 所以该矩阵是标量. 假射影平面的几何自同构群有限, 故 $`W_A`$ 的 「射影稳定子」 也有限. [Keum, 引言](https://msp.org/gt/2008/12-4/gt-v12-n4-p15-s.pdf) · [Borisov 与 Keum, 引言第 2 页](https://sites.math.rutgers.edu/~borisov/pubs/pdf/FPP.pdf)

若 $`T_0`$ 是一个几何解, 则对任何其他解 $T$, $`[TT_0^{-1}]`$ 都稳定 $`W_A`$. 因此候选 $R$ 的射影变换解集或者为空, 或者是这个有限稳定子的一个陪集. 有限性所需的几何假设由输入 $A$ 提供, 下面的判定适用于每一个满秩候选 $R$.

1. 求 $\ker R$ 的基矩阵 $`N_R`$. 可逆矩阵的首行至少有一个非零条目. 依次取 $j=0,\ldots,9$, 令 $`t_{0j}=1`$ 且令所有 $`t_{0i}=0`$($i<j$). 这十种情形各取首行首个非零条目为 $1$ 的代表, 每个射影变换恰好出现一次.
2. 在每一片上, 用 $`AC_3(T)N_R`$ 的各条目和 $z\det T-1$ 生成多项式理想 $`\mathfrak{a}_j`$, 其中已固定的条目直接代入. 计算 Gröbner basis. 若得到单位理想, 该片无解. 其余各片只有有限多个几何点, 因为 $[T]$ 确定后, 归一化的 $T$ 与 $z$ 都唯一, 所以理想是 「零维理想」.
3. 对零维片的每个剩余变量 $v$(包括 $z$), 用消元序消去其余变量, 取 $`\mathfrak{a}_j\cap k[v]`$ 中一个非零多项式 $`p_v`$. 这样的多项式一定存在, 因为商代数在 $k$ 上有限维, $1,v,v^2,\ldots$ 的剩余类线性相关. 在 $k[v]$ 中分解 $`p_v`$, 取一次因子给出的全部 $k$ 中根. 枚举各变量根集的笛卡尔积, 逐组代回该片的原方程. 每个 $k$-解都在其中, 代回又排除了彼此不相容的坐标.
4. 一旦代回成功就返回 $T$. 十片全部查完仍无解就返回 「不在同一 $k$-轨道」. 消元, 数域上一元多项式分解和有限组代回都可终止. 用 Magma 实现时, 也可以直接对上述单位理想或零维理想调用 `Variety(I)`, 它返回系数域上的全部解.[「Magma 手册」, Computation of Varieties](https://docs.magma-maths.org/CommutativeAlgebra/PolynomialRingIdealOperations/variety.html)

#### 以可重建性选择标准代表

对假射影平面的复现任务, 先问独立复现者能否从公开来源出发, 重建指定的双典范坐标和 $84\times220$ 系数矩阵. 参考模型优先选用来源可追溯, 十个双典范截面的定义和顺序明确, 已有精确核验的模型. 若若干模型都满足这些条件, 可优先采用原始方程较稀疏, 系数较小或对称性容易辨认的坐标.

登记时固定基域 $k$, 系数生成元及其定义关系, 十个截面的有序基, $220$ 个单项式的列序和系数序列化格式. 同时保存原始方程和重建步骤, 并发布参考矩阵

$$
A_X^{\mathrm{ref}}=\mathop{\mathrm{RREF}}_k(A_X).
$$

固定坐标后, 行最简阶梯形消去三次关系的选基自由. 换射影坐标会改变关系空间在 $220$ 维空间中的位置. 给定登记项 $X$, 按提交矩阵 $B$ 所用的坐标选择验收步骤.

- **参考坐标.** 输入重建矩阵 $B$, 计算 $`R=\mathop{\mathrm{RREF}}_k(B)`$. 若 $`R=A_X^{\mathrm{ref}}`$, 输出 $R$, 否则报告与该登记项不符.
- **其他坐标, 附变换.** 输入 $B$ 与 $`T\in\mathop{\mathrm{GL}}_{10}(k)`$, 检查 $T$ 可逆并计算 $`R=\mathop{\mathrm{RREF}}_k(BC_3(T))`$. 若 $`R=A_X^{\mathrm{ref}}`$, 输出登记矩阵 $`A_X^{\mathrm{ref}}`$, 否则报告证书未通过. 按此代入约定, $[x]\mapsto[Tx]$ 在点上从参考模型到提交模型, 方程则从提交坐标拉回参考坐标.

这两种验收都只需有限次精确矩阵运算. 若只提交 $B$ 而指定了数域上的登记项, 先检查 $B$ 的尺寸和秩, 再以已核验的 $`A_X^{\mathrm{ref}}`$ 为输入模型, $`\mathop{\mathrm{RREF}}_k(B)`$ 为候选做轨道判定. 若求得变换 $S$, 取 $T=S^{-1}$ 即可按上述协议输出登记矩阵. 若无解, 则报告与该登记项不符. 要在登记表声明的范围内使用这些输出作为标准型, 还须核验该范围内每个 $k$-同构类恰有一个登记代表.

#### 从任意双典范坐标计算全轨道最小标准型矩阵

**输入与输出.** 固定数域 $k$ 的上述表示和 $220$ 列的单项式顺序. 输入只有任意双典范坐标下的矩阵 $B\in k^{84\times220}$, 其行构成假射影平面完全双典范嵌入的三次关系空间的一组基, 并生成齐次理想. 输出为一个同样大小的矩阵

$$
\mathop{\mathrm{Can}}_k(B)=
\min_{\prec}\left\lbrace\mathop{\mathrm{RREF}}_k(BC_3(T))\mid T\in\mathop{\mathrm{GL}}_{10}(k)\right\rbrace.
$$

**系数编码与候选次序.** 令 $\theta$ 为 $u$ 在 $k$ 中的剩余类, $d=\deg f$. 在固定的幂基 $1,\theta,\ldots,\theta^{d-1}$ 下, 每个系数 $a$ 唯一写作

$$
a=\frac{p_0+p_1\theta+\cdots+p_{d-1}\theta^{d-1}}{q},
\qquad q>0,\quad p_i,q\in\mathbb{Z},\quad \gcd(q,p_0,\ldots,p_{d-1})=1.
$$

取编码 $`e(a)=(p_0,\ldots,p_{d-1},q)`$ 和高度 $`h(a)=\max(q,|p_0|,\ldots,|p_{d-1}|)`$. 零的编码是 $(0,\ldots,0,1)$. 例如, 在 $k=\mathbb{Q}(r)$, $r^2=-7$ 上, 既约系数 $\frac{a+br}{c}$ 编码为 $(a,b,c)$, 高度为 $`\max(|a|,|b|,c)`$. 记 $H(R)$ 为矩阵中各系数高度的最大值, $E(R)$ 为逐行, 从左到右拼接的系数编码. 次序 $\prec$ 先比较 $H(R)$, 相等时按通常的有符号整数 「字典序」 比较 $E(R)$.

**计算步骤.**

1. 计算 $`R_0=\mathop{\mathrm{RREF}}_k(B)`$, 取 $`h_0=H(R_0)`$.
2. 对 $`h=1,\ldots,h_0`$, 用 $1\le q\le h$, $`-h\le p_i\le h`$ 及上述互素条件列出有限的系数表, 按 $e(a)$ 排序. 用表中系数依行序填写 $84\times220$ 矩阵, 按 $E(R)$ 从小到大遍历, 仅保留满秩, 已是行最简阶梯形且 $H(R)=h$ 的候选 $R$.
3. 对每个候选 $R$, 以 $B$ 为输入模型, 用前述十个归一化片判定 $`BC_3(T)N_R=0`$ 是否有可逆的 $k$ 解.**首个通过的候选就是输出矩阵 $R$.** 保存该次求得的 $T$, 按前述可逆列子矩阵公式恢复 $U$, 即可复核 $`R=UBC_3(T)`$.

**终止性与唯一性.** 高度不超过 $`h_0`$ 的系数, 矩阵均只有有限多个, 每个候选的轨道判定都会终止. 单位变换给出 $`R_0`$ 本身, 所以最迟在检查 $`R_0`$ 时就返回. 此前的每个候选都已被排除, 高度更大的候选都排在后面, 故返回的是整个轨道的最小元. 两个 $k$-等价输入有相同的轨道, 输出逐项相等. 反过来, 相同的输出属于两者的轨道, 故两输入 $k$-等价.

独立核验时, 证书 $(T,U)$ 证明输出属于输入轨道. 要核验最小性, 可按相同编码重放所有更早候选的无 $k$ 解判定. 枚举规模可能很大. 例如在 $\mathbb{Q}$ 上, 形如 $`[I_{84}\mid D]`$ 的行最简阶梯形在高度 $1$ 就有 $3^{84\cdot136}$ 个, 因为 $D$ 的每个条目均可取 $-1,0,1$. 本册对 $84\times220$ 模型给出终止证明, 实际枚举用下面的二元三次式检验.

**手算一个标准型.** 取 $k=\mathbb{Q}$, 沿用前面二元三次的四列 $(x^3,x^2y,xy^2,y^3)$. 输入 $B=(0,1,1,0)$ 表示 $xy(x+y)$, 它在 $\mathbb{P}^1$ 上有三个互异的有理零点. 这里 $`h_0=1`$, 可填的系数是 $-1,0,1$. 按上述次序, 排在 $(0,1,-1,0)$ 之前的满秩行最简阶梯形恰有五个.

| 较早的候选行 | 排除理由 |
| --- | --- |
| $(0,0,0,1)$ 以及 $(0,0,1,c)$, 其中 $c=-1,0,1$ | 多项式含因子 $y^2$, 在 $[1:0]$ 有重根. 可逆代换保持零点的重数. |
| $(0,1,-1,-1)$ | 多项式为 $y(x^2-xy-y^2)$. 二次因子的判别式为 $5$, 故只有 $[1:0]$ 是有理零点. 它在 $\bar{\mathbb{Q}}$ 上有三个互异零点, 与输入几何等价, 但有理零点个数排除了 $\mathbb{Q}$ 上的等价. |

下一个候选 $(0,1,-1,0)$ 由代换 $(x,y)\mapsto(x-y,y)$ 得到, 因为 $(x-y)y((x-y)+y)=xy(x-y)$. 因此算法在第六个候选处停止, 输出以下标准代表.

$$
\mathop{\mathrm{Can}}_{\mathbb{Q}}(B)=\begin{pmatrix}
0 & 1 & -1 & 0
\end{pmatrix}
$$

#### 方向一: 以行最简阶梯形选择标准代表

固定数域, 十个双典范截面的顺序和 $220$ 列单项式顺序. 对三次关系矩阵做精确高斯消元, 输出 $`\mathop{\mathrm{RREF}}_k(A)`$. 两个输入在这一坐标协议下逐项得到相同输出, 当且仅当它们的三次关系空间相同. 复现时可登记一个参考坐标系和相应的 RREF. 其他坐标系下提交的矩阵 $B$ 可凭 $`T\in\mathop{\mathrm{GL}}_{10}(k)`$ 转入参考坐标, 再比较 $`\mathop{\mathrm{RREF}}_k(BC_3(T))`$.

如果输入只有 $A$, 而目标是在任意等价坐标下独立算出同一个矩阵, 则用上一节的全轨道枚举. 每个允许的 $T$ 给出一个行空间, 先用 RREF 消去该空间的选基自由, 再按固定的系数编码和顺序选择轨道中最小的 RREF. 此时标准型的唯一性对应于 $k$ 上的射影坐标等价. 验证最小性还需排除所有排序在前的候选.

#### 方向二: 低成本表示

固定完全双典范 $k$-模型, 参考矩阵 $`A_{\mathrm{ref}}`$ 和 $220$ 列的单项式顺序. 设 $k=\mathbb{Q}(r)$, $r^2=-7$, 并固定系数环 $S=\mathbb{Z}[r]$. 在每组允许的 $k$-射影坐标中, 令 $`W=I(X)_3`$ 为相应的三次关系空间, 并令 $L=W\cap S^{220}$. 合法矩阵 $A$ 的 $84$ 行须构成 $L$ 的一组 $S$-基. 写 $`A=A_0+rA_1`$, 其中 $`A_0,A_1`$ 为整数矩阵, 定义

$$
\mathop{\mathrm{cost}}(A)=\lVert A_0\rVert_F^2+\lVert A_1\rVert_F^2.
$$

这里成本是按固定基 $(1,r)$ 展开的所有整数系数的平方和. 允许在全部 $k$-射影坐标和全部合法格基中优化. $S$ 是 $k$ 的一个非极大整环阶, 不能仅凭 $`\dim_k W=84`$ 就断言 $L$ 有 $84$ 元 $S$-基. 原定义须以至少存在一个合法矩阵为前提, 可以随题提供一个已核验的合法样例. 若希望每组坐标都可参选, 可改用底层整数格的 $168$ 元 $\mathbb Z$-基, 并另行声明输出为 $168$ 行及相应的计分规则.

只要存在一个合法矩阵, 成本便有最小值. 每一固定成本下的整数系数矩阵只有有限多个, 可按逐行读取的系数对序列作字典序比较, 选出唯一最优矩阵. 这里把只要求达到给定成本阈值的代表称为 「低成本表示」 (low-cost representation). 同一模型可能有多份达标交付. 要求全局最小并用字典序打破并列时, 得到的是这一成本规则下的唯一代表.

| 核验对象 | 精确检查 |
| --- | --- |
| $k$ 上的模型等价 | 验证 $`A=UA_{\mathrm{ref}}C_3(T)`$, 其中 $T,U$ 均可逆. |
| $S$-格基 | 将 $A$ 的各行及其 $r$ 倍按 $(1,r)$ 展开成 $\mathbb Z^{440}$ 中的 $168$ 个整数向量. 检查其秩为 $168$, 并用 Smith normal form 验证生成的整数格是饱和的, 即全部非零不变因子为 $1$. 这些向量的有理张成空间对应于 $W$, 所以饱和性保证它们生成整个 $W\cap S^{220}$. |
| 成本阈值 | 精确计算整数平方和, 并检查 $\mathop{\mathrm{cost}}(A)\le M$. |
| 全局最小与唯一性 | 排除所有成本更低的合法矩阵, 以及同成本而字典序更靠前的合法矩阵, 或给出能核验这些结论的证明. |

若要用枚举计算唯一最优代表, 按成本再按字典序枚举整数系数矩阵. 先检查秩与格基, 再对候选的 RREF 使用前文 「在数域上判定两个矩阵是否属于同一轨道」 的判定方法. 第一个通过的候选就是最优代表, 已知合法样例的成本给出有限搜索上界. 用于自动评分的任务可以只要求阈值, 格基检查和等价证书. 若题目用共轭对编号 (pair index), 须写明优化指定的一个 $k$-模型, 还是允许对两个明确给出的参考模型共同取最小值. 共同优化时, 证书须注明它对应哪个参考模型.

##### 低成本表示基准题

输入为指定假射影平面的完全双典范参考矩阵 $`A_{\mathrm{ref}}`$, 系数域 $k=\mathbb{Q}(r)$($r^2=-7$), 固定的 $220$ 个三次单项式顺序, 以及整数阈值 $M$.

输出 $`B=B_0+rB_1`$, 其中 $`B_0,B_1\in\mathbb{Z}^{84\times220}`$, 并提交精确证书 $`T\in\mathop{\mathrm{GL}}_{10}(k)`$, $`U\in\mathop{\mathrm{GL}}_{84}(k)`$. 验收时用精确运算验证

$$
B=UA_{\mathrm{ref}}C_3(T),
\qquad
\lVert B_0\rVert_F^2+\lVert B_1\rVert_F^2\le M.
$$

此外, $B$ 的行须构成 $`\mathop{\mathrm{row}}_k(B)\cap\mathbb{Z}[r]^{220}`$ 的一组 $\mathbb{Z}[r]$-基. 满足矩阵等式, 可逆性, 成本阈值和格基条件的输出即可通过.

## 后续内容

- 记录覆盖的次数, 群作用及双典范截面的下降条件.
- 选取双典范截面的基, 推导像的齐次方程并核对其齐次定义理想 $`\mathfrak{a}_X`$.
- 给出可逆坐标变换, 验证待比较模型的齐次定义理想在代换后相同.
- 通过方程的射影稳定子计算自同构群, 并核查候选生成元.
