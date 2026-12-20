#import "template.typ": *

= 第七章 插值与数值积分

#block(fill: rgb("#F3F6FA"), stroke: (left: 3pt + navy), inset: 1em, radius: (right: 3pt))[
  #set par(first-line-indent: 0em)
  #text(size: 9.8pt)[
    #strong[本章主线]：插值是用一个简单函数（多项式 / 分段多项式）通过已知节点，去近似未知函数#linebreak() 
    数值积分是用节点函数值的加权和近似定积分。两者通过#hl[插值型求积]紧密相连：
    对插值多项式积分就得到求积公式#linebreak() 插值余项积分就得到求积误差。
    高次多项式插值会 Runge 振荡，所以实际用分段低次#linebreak() Newton–Cotes 求积在 $n >= 8$ 出现负系数不稳定，所以实际用复化低阶公式 + Romberg 外推。
  ]
]

#exam("本章重点分级")[
  #table(
    columns: (1.8fr, 0.6fr, 2.2fr),
    align: (left, center, left),
    stroke: 0.4pt + rgb("#C9D3E0"),
    fill: (_, y) => if y == 0 { rgb("#E8EEF6") },
    table.header([知识点], [等级], [常见考法]),
    [插值存在唯一性与余项], [★★★], [余项公式#linebreak() 误差估计#linebreak() Rolle 证明],
    [Lagrange 插值], [★★★], [写 $l_i(x)$#linebreak() 求 $L_n(x)$#linebreak() 误差],
    [差商与 Newton 插值], [★★★], [差商表#linebreak() $N_n(x)$#linebreak() 增加节点#linebreak() 差商性质],
    [Runge 现象与分段线性], [★★★], [Runge 函数#linebreak() 分段线性公式与 $M_2 h^2/8$ 误差],
    [分段三次 Hermite / 三次样条], [★★], [定义#linebreak() 光滑性#linebreak() $C^2$ 条件],
    [代数精度与插值型求积], [★★★], [用 $1,x,x^2,dots$ 验证#linebreak() 求 $A_i$ 使精度最高],
    [Newton–Cotes 公式], [★★★], [梯形 / Simpson / Cotes#linebreak() 精度#linebreak() 误差#linebreak() 稳定性],
    [复化求积], [★★★], [复化梯形 / 复化 Simpson 公式与误差阶#linebreak() 递推],
    [Romberg 算法], [★★★], [外推公式#linebreak() 列表计算#linebreak() 误差阶],
    [Gauss 求积（扩展）], [★], [2 点 Gauss 节点权重#linebreak() $2n+1$ 精度],
  )
]

#insight("本章一句话")[
  插值题就三件事：#hl[存在唯一]（$n+1$ 个节点定 $n$ 次多项式）、#hl[怎么构造]（Lagrange 基 / Newton 差商 / 分段）、#hl[误差多大]（余项里 $omega_(n+1)(x)$ 与 $f^((n+1))$）。
  #linebreak()
  积分题就两件事：#hl[代数精度]（把 $1,x,x^2,dots$ 代入求积公式，看能精确到几次）与#hl[误差阶]（插值余项积分#linebreak() 复化后 $h$ 的幂次）。
  遇到“精度尽量高”的待定系数题，就依次令公式对 $1, x, x^2, dots$ 精确成立，解线性方程组。
]

== 插值问题与插值余项

#defn("多项式插值问题")[
  给定 $n+1$ 个互异节点 $x_0 < x_1 < dots < x_n$ 及函数值 $y_i = f(x_i)$，寻找次数不超过 $n$ 的多项式 $P_n(x)$ 使
  $ P_n(x_i) = y_i, quad i = 0, 1, dots, n. $
  $P_n$ 称为插值多项式，$x_i$ 为插值节点，$R_n(x) = f(x) - P_n(x)$ 为#strong[插值余项]。
]

#thm("插值多项式的存在唯一性")[
  $n+1$ 个互异节点唯一确定一个次数不超过 $n$ 的插值多项式。
]
#proofidea("Vandermonde 行列式")[
  设 $P_n(x) = a_0 + a_1 x + dots + a_n x^n$，插值条件给出线性方程组
  $ mat(1, x_0, dots, x_0^n; 1, x_1, dots, x_1^n; dots.v, dots.v, dots.down, dots.v; 1, x_n, dots, x_n^n) vec(a_0, a_1, dots.v, a_n) = vec(y_0, y_1, dots.v, y_n). $
  系数矩阵是 Vandermonde 矩阵，行列式 $product_(0 <= i < j <= n) (x_j - x_i) != 0$（节点互异），故解存在唯一。
  #linebreak()
  更本质的证明：若 $P_n, Q_n$ 都满足条件，则 $P_n - Q_n$ 是次数 $<= n$ 的多项式却有 $n+1$ 个不同零点，只能恒为 0。
]

#thm("插值余项公式")[
  设 $f in C^(n+1)[a, b]$，$x_0, dots, x_n in [a, b]$ 互异，$P_n$ 是 $n$ 次插值多项式，则对任意 $x in [a, b]$，存在 $xi in (a, b)$（依赖于 $x$）使
  $ R_n(x) = f(x) - P_n(x) = (f^((n+1))(xi))/((n+1)!) omega_(n+1)(x), quad omega_(n+1)(x) = product_(i=0)^n (x - x_i). $
  当 $x$ 恰为节点时 $omega_(n+1)(x) = 0$，余项为 0，公式仍视为成立。
]
#proofidea("余项证明（Rolle 定理）")[
  固定 $x in [a, b]$。若 $x$ 是节点，结论显然。否则令
  $ phi(t) = f(t) - P_n(t) - (f(x) - P_n(x))/(omega_(n+1)(x)) omega_(n+1)(t). $
  则 $phi$ 在包含 $x, x_0, dots, x_n$ 的最小区间上有 $n+2$ 个零点（$x_0, dots, x_n$ 以及 $t = x$）。
  反复用 Rolle 定理：$phi^((n+1))(t)$ 在该区间内至少有一个零点 $xi$。而 $P_n^((n+1)) = 0$，$omega_(n+1)^((n+1)) = (n+1)!$，故
  $ 0 = phi^((n+1))(xi) = f^((n+1))(xi) - (f(x) - P_n(x))/(omega_(n+1)(x)) (n+1)!, $
  解出 $R_n(x)$ 即得。
]

#note("余项的用法")[
  + 误差估计：$|R_n(x)| <= (M_(n+1))/((n+1)!) |omega_(n+1)(x)|$，其中 $M_(n+1) = max |f^((n+1))|$。
  + 注意 $xi$ 依赖 $x$，不能把 $f^((n+1))(xi)$ 当成常数提到积分外（除非被积函数符号不变，用积分中值定理）。
  + 若 $f$ 是次数 $<= n$ 的多项式，则 $f^((n+1)) equiv 0$，插值精确（$R_n equiv 0$）#linebreak() 若 $f$ 是 $n+1$ 次多项式，首项系数为 $a_(n+1)$，则 $R_n(x) = a_(n+1) omega_(n+1)(x)$。
]

== Lagrange 插值与 Newton 插值

#defn("Lagrange 插值基函数")[
  $ l_i(x) = product_(j=0, j != i)^n (x - x_j)/(x_i - x_j), quad i = 0, 1, dots, n. $
  性质：$l_i(x_j) = delta_(i j)$（在 $x_i$ 为 1，其他节点为 0）#linebreak() $deg l_i = n$#linebreak() $sum_(i=0)^n l_i(x) equiv 1$。
  Lagrange 插值多项式：
  $ L_n(x) = sum_(i=0)^n y_i l_i(x). $
  误差即 $R_n(x) = (f^((n+1))(xi))/((n+1)!) omega_(n+1)(x)$。
]

#example("Lagrange 插值基与线性 / 二次插值")[
  + 两点 $x_0, x_1$：$l_0(x) = (x - x_1)/(x_0 - x_1)$，$l_1(x) = (x - x_0)/(x_1 - x_0)$，
    $L_1(x) = y_0 (x - x_1)/(x_0 - x_1) + y_1 (x - x_0)/(x_1 - x_0)$。
  + 三点 $0, 1, 2$，$y = (1, 4, 9)$（对应 $f(x) = x^2 + 3x + 1$）：
    $l_0(x) = ((x-1)(x-2))/((-1)(-2)) = 1/2(x^2 - 3x + 2)$，$l_1(x) = (x(x-2))/(1*(-1)) = -x^2 + 2x$，$l_2(x) = (x(x-1))/2$。
    $L_2(x) = 1*l_0 + 4*l_1 + 9*l_2 = x^2 + 3x + 1$，正是原二次多项式（次数 $<= 2$ 时插值精确）。
]

#defn("差商（均差）")[
  $ f[x_i] = f(x_i), quad f[x_i, x_j] = (f(x_i) - f(x_j))/(x_i - x_j), $
  $ f[x_0, x_1, dots, x_k] = (f[x_1, dots, x_k] - f[x_0, dots, x_(k-1)])/(x_k - x_0). $
  （分子是后 $k$ 个点的 $k-1$ 阶差商减去前 $k$ 个点的 $k-1$ 阶差商，分母是首尾节点之差 $x_k - x_0$。）
]

#thm("差商的性质")[
  + #strong[对称性]：$f[x_0, dots, x_k]$ 与节点顺序无关#linebreak() 
  + #strong[与导数的关系]：若 $f in C^k[a, b]$，则存在 $xi in (a, b)$ 使
    $ f[x_0, x_1, dots, x_k] = (f^((k))(xi))/(k!); $
  + #strong[多项式性质]：$k$ 次多项式的 $k$ 阶差商为常数（等于首项系数）#linebreak() $k$ 次多项式的 $k+1$ 阶及以上差商为 0#linebreak() 
  + #strong[差商表]：按行递推，不用先算基函数#linebreak() 同一张表可读出各阶 Newton 系数 $f[x_0, dots, x_k]$。
]

#algo("差商表构造")[
  列 $x_i$，$f[x_i]$#linebreak() 第 1 阶差商用相邻两行 $f$ 值计算#linebreak() 第 2 阶差商用第 1 阶相邻两行计算#linebreak() 依次向上三角填表。
  #linebreak()
  例（作业 8.1）：
  #table(
    columns: (0.8fr, 0.9fr, 1.0fr, 1.0fr, 1.0fr),
    align: (center, center, center, center, center),
    stroke: 0.4pt + rgb("#C9D3E0"),
    fill: (_, y) => if y == 0 { rgb("#E8EEF6") },
    table.header([$x_i$], [$f(x_i)$], [1 阶], [2 阶], [3 阶]),
    [$-2$], [$17$], [ ], [ ], [ ],
    [$0$], [$1$], [$-8$], [ ], [ ],
    [$1$], [$2$], [$1$], [$3$], [ ],
    [$2$], [$17$], [$15$], [$7$], [$1$],
  )
  其中 $f[-2,0] = (1-17)/2 = -8$，$f[0,1] = 1$，$f[1,2] = 15$，$f[-2,0,1] = (f[0,1] - f[-2,0])/(1 - (-2)) = (1 + 8)/3 = 3$#linebreak() 
  $f[0,1,2] = (15 - 1)/(2 - 0) = 7$#linebreak() $f[-2,0,1,2] = (7 - 3)/(2 - (-2)) = 1$。
]

#thm("Newton 插值公式")[
  $ N_n(x) = f(x_0) + f[x_0, x_1](x - x_0) + f[x_0, x_1, x_2](x - x_0)(x - x_1) + dots + f[x_0, dots, x_n] product_(j=0)^(n-1) (x - x_j). $
  也可写成 $N_n(x) = sum_(k=0)^n f[x_0, dots, x_k] product_(j=0)^(k-1)(x - x_j)$（约定空积为 1）。
  余项：
  $ R_n(x) = f[x_0, x_1, dots, x_n, x] omega_(n+1)(x) = (f^((n+1))(xi))/((n+1)!) omega_(n+1)(x). $
  由于插值多项式唯一，$N_n(x) = L_n(x)$（同一组节点的 Lagrange 与 Newton 插值多项式完全一致）。
  #linebreak()
  优点：#hl[增加节点只需在末尾追加一项]，不必重算之前的系数#linebreak() 差商表可同时读出系数。
]

#example("Newton 插值（作业 8.1）")[
  用上表系数：
  $ N_1(x) = 17 + (-8)(x + 2) = 1 - 8x, $
  $ N_2(x) = N_1(x) + 3(x + 2)x = 3x^2 - 2x + 1, $
  $ N_3(x) = N_2(x) + 1(x + 2)x(x - 1) = x^3 + 4x^2 - 4x + 1. $
  验证：$N_3(-2) = -8 + 16 + 8 + 1 = 17$#linebreak() $N_3(0) = 1$#linebreak() $N_3(1) = 1 + 4 - 4 + 1 = 2$#linebreak() $N_3(2) = 8 + 16 - 8 + 1 = 17$。
]

#example("Taylor 插值与 Lagrange 插值误差比较（作业 8.2）")[
  $f(x) = x^4$，区间 $[-1, 1]$。
  #linebreak()
  (1) 在 $x = 0$ 处的三阶 Taylor 多项式：$f(0) = f'(0) = f''(0) = f'''(0) = 0$，故 $T_3(x) = 0$#linebreak() 误差
  $ max_(x in [-1,1]) |x^4 - 0| = 1. $
  #linebreak()
  (2) 取四个节点 $x_0 = -2, x_1 = -1, x_2 = 1, x_3 = 2$（在 $[-1,1]$ 外也允许），$f$ 值为 $16, 1, 1, 16$。
  构造 $L_3(x) = 16 l_0 + l_1 + l_2 + 16 l_3$。由对称性可算得 $L_3(x) = 5x^2 - 4$。
  误差 $R_3(x) = x^4 - 5x^2 + 4 = (x^2 - 1)(x^2 - 4)$#linebreak() 在 $[-1, 1]$ 上 $R_3'(x) = 4x^3 - 10x = 2x(2x^2 - 5)$，唯一驻点 $x = 0$，
  $R_3(0) = 4$，$R_3(+-1) = 0$，故 $max_(x in [-1,1]) |R_3| = 4$。
  #linebreak()
  结论：节点可以任取，答案不唯一#linebreak() 这个例子中 Taylor 多项式在 $[-1,1]$ 上误差反而更小（因为 $x^4$ 在 0 处前 3 阶导数为 0）。
]

== 高次插值的病态与分段低次插值

#note("Runge 现象")[
  对 Runge 函数
  $ f(x) = 1/(1 + x^2), quad x in [-5, 5], quad x_i = -5 + i (10)/n, quad i = 0, dots, n, $
  用等距节点的 $n$ 次 Lagrange 插值 $L_n(x)$。当 $n$ 增大时，$L_n(x)$ 在区间中部收敛到 $f$，
  但在两端附近出现剧烈振荡且不收敛于 $f$（$n = 10, 20$ 时端点附近误差可达数倍甚至几十）。
  #linebreak()
  原因：高次多项式插值的误差界含 $max |omega_(n+1)(x)|$ 与 $|f^((n+1))|/(n+1)!$#linebreak() 等距节点下 $omega_(n+1)$ 在端点附近很大，Lebesgue 常数指数增长。
  结论：#hl[插值多项式并非次数越高越好]。
]

#defn("分段线性插值")[
  设 $a = x_0 < x_1 < dots < x_n = b$，$y_i = f(x_i)$。在每个小区间 $[x_i, x_(i+1)]$ 上用线性函数：
  $ I_h(x) = y_i (x - x_(i+1))/(x_i - x_(i+1)) + y_(i+1) (x - x_i)/(x_(i+1) - x_i), quad x in [x_i, x_(i+1)]. $
  等价地，用“帽子基函数” $I_h(x) = sum_(i=0)^n Q_i(x) y_i$，其中 $Q_i$ 在 $x_i$ 为 1、其余节点为 0、且在相邻区间线性。
]

#thm("分段线性插值的误差")[
  设 $f in C^2[a, b]$，$h = max_i (x_(i+1) - x_i)$，$M_2 = max_(a <= x <= b) |f''(x)|$。则
  $ |f(x) - I_h(x)| <= (M_2)/(2!) |(x - x_i)(x - x_(i+1))| <= (M_2 h^2)/(8), quad x in [x_i, x_(i+1)]. $
  #linebreak()
  证明：在小区间上 $I_h$ 是 $f$ 的线性插值，由余项 $R_1(x) = f''(xi)/2 (x - x_i)(x - x_(i+1))$#linebreak() 
  而 $max |(x - x_i)(x - x_(i+1))| = h_i^2/4$（在中点取到），故 $<= M_2 h_i^2/8 <= M_2 h^2/8$。
  #linebreak()
  因此函数值误差是 $O(h^2)$（若 $h -> 0$，误差按步长平方下降#linebreak() 节点加密一倍，误差约降到 $1/4$）。
]

#defn("分段三次 Hermite 插值与三次样条")[
  + #strong[分段三次 Hermite]：在每个小区间 $[x_i, x_(i+1)]$ 上构造三次多项式，不仅通过端点函数值 $f(x_i), f(x_(i+1))$，还匹配端点导数 $f'(x_i), f'(x_(i+1))$。
    需要知道每个节点的函数值和导数值，整体 $C^1$。
  + #strong[三次样条]：在每个小区间上是三次多项式，且在整个 $[a, b]$ 上 $S in C^2$（二阶导数连续）#linebreak() 加上插值条件 $S(x_i) = y_i$、
    端点边界条件（如自然边界 $S''(x_0) = S''(x_n) = 0$，或给定端点一阶导数）后唯一确定。
    共有 $4n$ 个系数、$3n-3$ 个内节点光滑条件 + $n+1$ 个插值条件 + 2 个边界条件，恰好确定。
  #linebreak()
  直观：分段线性只有 $C^0$（折线），Hermite 有 $C^1$，样条有 $C^2$（曲线光滑）#linebreak() 节点越多越逼近，但每段仍低次，避免 Runge 振荡。
]

== 数值积分：代数精度与插值型求积

#defn("机械求积公式与代数精度")[
  数值积分（机械求积）用节点函数值的加权和近似定积分：
  $ I[f] = integral_a^b f(x) dif x approx sum_(k=0)^n A_k f(x_k), quad x_k in [a, b]. $
  $A_k$ 称为求积系数，$x_k$ 称为求积节点。
  #linebreak()
  若对#hl[所有次数不超过 $m$ 的多项式] $f$，公式精确成立（余项为 0），而对某些 $m+1$ 次多项式不精确成立，则称该公式具有 #strong[$m$ 次代数精度]。
  #linebreak()
  验证方法：依次取 $f(x) = 1, x, x^2, dots, x^m$ 代入，检验
  $ sum_(k=0)^n A_k x_k^j = integral_a^b x^j dif x = (b^(j+1) - a^(j+1))/(j+1), quad j = 0, 1, dots, m, $
  再取 $f(x) = x^(m+1)$ 验证不精确。
]

#thm("插值型求积公式")[
  取 $n+1$ 个节点 $x_0, dots, x_n$，对 $f$ 的 $n$ 次插值多项式 $L_n(x) = sum_(k=0)^n f(x_k) l_k(x)$ 积分：
  $ integral_a^b f(x) dif x approx integral_a^b L_n(x) dif x = sum_(k=0)^n A_k f(x_k), quad A_k = integral_a^b l_k(x) dif x. $
  这称为#strong[插值型求积公式]。
  + 性质：插值型求积公式至少有 $n$ 次代数精度（因为 $n$ 次插值多项式对次数 $<= n$ 的多项式精确）#linebreak() 
  + 充要条件：具有至少 $n$ 次代数精度的求积公式必为插值型（$A_k = integral l_k$）#linebreak() 
  + 权重和：$sum_(k=0)^n A_k = b - a$（取 $f equiv 1$）#linebreak() 
  + 余项 / 截断误差：
    $ R[f] = integral_a^b R_n(x) dif x = integral_a^b (f^((n+1))(xi_x))/((n+1)!) omega_(n+1)(x) dif x. $
]
#proofidea("插值型充要条件")[
  若公式对 $1, x, dots, x^n$ 精确，则对任意次数 $<= n$ 的多项式 $f = L_n$（节点插值就是它自己），
  $integral f = integral L_n = sum_k (integral l_k) f(x_k)$，故 $A_k = integral l_k$，即插值型。
  反之插值型对 $n$ 次多项式 $L_n = f$ 精确。
]

#example("待定系数使代数精度最高（课件例）")[
  求 $A_0, A_1, A_2$ 使 $integral_(-1)^1 f(x) dif x approx A_0 f(-1) + A_1 f(0) + A_2 f(1)$ 代数精度尽可能高。
  #linebreak()
  令 $f = 1$：$A_0 + A_1 + A_2 = 2$。
  $f = x$：$-A_0 + A_2 = 0$。
  $f = x^2$：$A_0 + A_2 = 2/3$。
  解得 $A_0 = A_2 = 1/3$，$A_1 = 4/3$。公式为 $integral_(-1)^1 f approx 1/3 f(-1) + 4/3 f(0) + 1/3 f(1)$（Simpson 公式）。
  #linebreak()
  检验 $f = x^3$：左边 $0$，右边 $-1/3 + 1/3 = 0$，精确成立#linebreak() $f = x^4$：左边 $2/5$，右边 $1/3 + 1/3 = 2/3 != 2/5$，不精确。
  故该公式有 #strong[3 次代数精度]。
  #linebreak()
  另一例：$integral_(-1)^1 f approx A_0 f(0) + A_1 f(1)$。令 $f = 1$：$A_0 + A_1 = 2$#linebreak() $f = x$：$A_1 = 0$，得 $A_1 = 0, A_0 = 2$#linebreak() 
  即 $integral_(-1)^1 f approx 2 f(0)$（中点公式），对 $x$ 精确，对 $x^2$ 左边 $2/3$ 右边 $0$，精度 1。
]

== Newton–Cotes 公式

#defn("Newton–Cotes 求积公式")[
  在插值型求积公式中取#strong[等距节点] $x_i = a + i h$，$h = (b-a)/n$，$i = 0, dots, n$，得到 Newton–Cotes 公式：
  $ integral_a^b f(x) dif x approx sum_(i=0)^n A_i f(x_i) = (b - a) sum_(i=0)^n C_i^((n)) f(x_i), $
  其中 Cotes 系数
  $ C_i^((n)) = (A_i)/(b - a) = (-1)^(n-i)/(n i! (n-i)!) integral_0^n product_(j=0, j != i)^n (t - j) dif t, quad sum_(i=0)^n C_i^((n)) = 1. $
  Cotes 系数只依赖 $n$ 和 $i$，与 $f$、$[a, b]$ 无关，可查表。
]

#table(
  columns: (0.6fr, 1.0fr, 1.9fr, 1.0fr, 1.6fr),
  align: (center, left, left, center, left),
  stroke: 0.4pt + rgb("#C9D3E0"),
  fill: (_, y) => if y == 0 { rgb("#E8EEF6") },
  table.header([$n$], [名称], [公式], [代数精度], [余项]),
  [1], [梯形], [$(b-a)/2 [f(a) + f(b)]$], [1], [$-((b-a)^3)/12 f''(xi)$],
  [2], [Simpson], [$(b-a)/6 [f(a) + 4 f((a+b)/2) + f(b)]$], [3], [$-((b-a)^5)/2880 f^((4))(xi)$],
  [4], [Cotes], [$(b-a)/90 [7 f_0 + 32 f_1 + 12 f_2 + 32 f_3 + 7 f_4]$], [5], [$-8 h^7/945 f^((6))(xi)$, $h = (b-a)/4$],
)

#thm("Newton–Cotes 公式的代数精度与稳定性")[
  + $n$ 阶 Newton–Cotes 公式至少有 $n$ 次代数精度#linebreak() 当 $n$ 为偶数时，至少有 #hl[$n+1$ 次]代数精度。
    （证明：取 $f = x^(n+1)$，余项积分中 $omega_(n+1)$ 关于区间中点奇对称，积分为 0#linebreak() 故 $n+1$ 次多项式精确。）
  + 稳定性：若所有求积系数 $A_i > 0$，则求积公式稳定（函数值的小扰动 $delta$ 只引起 $<= (b-a) delta$ 的误差）#linebreak() 
    若出现负系数，则可能不稳定。
  + Cotes 系数表：$n <= 7$ 时全为正（稳定）#linebreak() $n >= 8$ 时出现负系数，稳定性与收敛性都无法保证（同时高次插值有 Runge 现象）。
  + 因此实际#key[不采用高阶 Newton–Cotes 公式]（一般只用 $n = 1, 2, 4$），高阶精度靠复化低阶公式 + 外推实现。
]

#note("低阶公式的另一种记法（h 为步长）")[
  单区间上，若记 $h = b - a$：梯形余项 $-h^3/12 f''(xi)$#linebreak() 若 Simpson 区间长 $b-a = 2h$（步长 $h$），则
  $R_S = -h^5/90 f^((4))(xi)$（因为 $-(2h)^5/2880 = -32 h^5/2880 = -h^5/90$）。
  Cotes 取 $h = (b-a)/4$，余项 $-8 h^7/945 f^((6))(xi)$。
  考试时看清题目把 $h$ 定义成总区间长还是子区间长，别把系数套错。
]

== 复化求积公式

#defn("复化梯形公式")[
  把 $[a, b]$ 分成 $n$ 个等长小区间，$h = (b-a)/n$，节点 $x_i = a + i h$。每个小区间用梯形公式再相加：
  $ T_n = (h)/(2) [f(a) + 2 sum_(i=1)^(n-1) f(x_i) + f(b)] = h [1/2 f(a) + sum_(i=1)^(n-1) f(x_i) + 1/2 f(b)]. $
  余项：
  $ R_T[f] = -(b - a)/(12) h^2 f''(eta), quad eta in (a, b), $
  即误差是 $O(h^2)$#linebreak() 要使误差 $<= epsilon$，需要 $h = O(sqrt(epsilon))$，即 $n = O(1/sqrt(epsilon))$。
]

#defn("复化 Simpson 公式")[
  把 $[a, b]$ 分成 $2n$ 个等长小区间（每两个小区间组成一个 Simpson 面板，共 $n$ 个面板），步长 $h = (b-a)/(2n)$，节点 $x_i = a + i h$，$i = 0, dots, 2n$：
  $ S_n = (h)/(3) [f(a) + 4 sum_(i=0)^(n-1) f(x_(2i+1)) + 2 sum_(i=1)^(n-1) f(x_(2i)) + f(b)]. $
  余项：
  $ R_S[f] = -(b - a)/(180) h^4 f^((4))(eta), quad eta in (a, b), $
  误差 $O(h^4)$#linebreak() 需要 $n = O(epsilon^(-1/4))$（比复化梯形高阶得多）。
  #linebreak()
  若改用“$n$ 个面板、面板宽 $H = (b-a)/n$、半宽 $h = H/2$”的记法：
  $ S_n = (H)/(6) [f(a) + 4 sum f("中点") + 2 sum f("内节点") + f(b)], quad R_S = -(b - a)/(2880) H^4 f^((4))(eta). $
  与上式等价（$H = 2h$）。
]

#thm("复化梯形递推公式（用于 Romberg）")[
  记 $T_n$ 为步长 $h = (b-a)/n$ 的复化梯形值。把区间对分（步长减半）得 $T_(2n)$：
  $ T_(2n) = (1)/(2) T_n + (h)/(2) sum_(i=0)^(n-1) f(x_(i+1/2)), quad x_(i+1/2) = a + (i + 1/2) h. $
  即只需在旧节点基础上加算每个小区间中点的函数值，旧函数值全部复用。
]
#proofidea("递推公式")[
  $T_(2n)$ 的节点为旧节点 $x_i$ 与中点 $x_(i+1/2)$，步长 $h/2$。展开 $T_(2n)$：
  $T_(2n) = (h/4)[f(a) + 2 sum f(x_(i+1/2)) + 2 sum f(x_i("内")) + f(b)] = (1/2) T_n + (h/2) sum f(x_(i+1/2))$。
]

== Romberg 积分法

#thm("Richardson 外推与 Romberg 公式")[
  复化梯形误差按 $h^2$ 展开：
  $ T(h) = I + c_2 h^2 + c_4 h^4 + c_6 h^6 + dots. $
  消去 $h^2$ 项：用 $T(h)$ 与 $T(h/2)$ 线性组合，
  $ S(h) = (4 T(h/2) - T(h))/3, $
  即得 Simpson 公式（误差从 $O(h^2)$ 提高到 $O(h^4)$）。
  再消去 $h^4$ 项：
  $ C(h) = (16 S(h/2) - S(h))/15 quad ("Cotes 型，误差 " O(h^6)), $
  再消去 $h^6$ 项：
  $ R(h) = (64 C(h/2) - C(h))/63 quad ("误差 " O(h^8)). $
  #linebreak()
  统一记号：令 $R_(k,0) = T_(2^k)$（$k = 0, 1, 2, dots$，第 $k$ 行用 $2^k$ 个小区间的复化梯形值），
  $ R_(k,j) = R_(k,j-1) + (R_(k,j-1) - R_(k-1,j-1))/(4^j - 1), quad j = 1, dots, k. $
  表中第 $j$ 列误差阶为 $O(h^(2j+2))$，对角线 / 最接近的是最高精度近似。
]
#proofidea("外推消项")[
  设 $T(h) = I + c_2 h^2 + c_4 h^4 + O(h^6)$，则 $T(h/2) = I + c_2 h^2/4 + c_4 h^4/16 + O(h^6)$。
  $4 T(h/2) - T(h) = 3 I + (4*(c_4/16) - c_4) h^4 + O(h^6) = 3 I - 3/4 c_4 h^4 + O(h^6)$，除以 3 得 $I + O(h^4)$，$h^2$ 项被消掉。
  同理，$4^j$ 的权重正好消去 $h^(2j)$ 项。
]
#note("Romberg 计算次序")[
  先算 $T_1, T_2, T_4, T_8, dots$（每行用复化梯形递推加中点）#linebreak() 再按列算 $S, C, R$。表中每一列是上一列的外推，$R_(k,j)$ 只依赖 $R_(k,j-1)$ 与 $R_(k-1,j-1)$。
  #linebreak()
  例：$f(x) = 1/(1+x)$ 在 $[0, 1]$ 上，精确值 $ln 2 approx 0.693147$。
  #table(
    columns: (1fr, 1.2fr, 1.2fr, 1.2fr),
    align: (center, center, center, center),
    stroke: 0.4pt + rgb("#C9D3E0"),
    fill: (_, y) => if y == 0 { rgb("#E8EEF6") },
    table.header([$k$], [$T_(2^k)$], [外推 1 阶（Simpson）], [外推 2 阶（Cotes）]),
    [0], [$T_1 = 0.750000$], [ ], [ ],
    [1], [$T_2 = 0.708333$], [$S_1 = 0.694444$], [ ],
    [2], [$T_4 = 0.697024$], [$S_2 = 0.693254$], [$C_1 = 0.693175$],
  )
  可见 $T_4$ 误差约 $4 times 10^(-3)$，$S_2$ 约 $1.1 times 10^(-4)$，$C_1$ 约 $2.8 times 10^(-5)$，每外推一次误差阶提高 2。
]

#extend("Gauss 型求积（提纲补充）")[
  插值型公式用 $n+1$ 个节点最多达到 $n$ 次精度#linebreak() 若允许#hl[节点也自由选取]，$n+1$ 个节点可达到 $2n+1$ 次代数精度，
  这类最优公式称为 Gauss 型求积公式，节点是 $[a, b]$ 上关于权函数 1 的 $n+1$ 次正交多项式的零点。
  #linebreak()
  最简单的两点 Gauss–Legendre 公式（$[-1, 1]$）：
  $ integral_(-1)^1 f(x) dif x approx f(-1/sqrt(3)) + f(1/sqrt(3)), $
  代数精度 3（对 $1, x, x^2, x^3$ 精确，对 $x^4$ 不精确）。一般区间 $[a, b]$ 作线性变换
  $x = (a+b)/2 + (b-a)/2 t$ 后套用。
  #linebreak()
  考试若出现“$n+1$ 节点求积公式最高代数精度是多少”，答案是 #key[$2n+1$]（Gauss 型），而 Newton–Cotes 等距最多 $n+1$（$n$ 偶）或 $n$（$n$ 奇）。
]

#method("插值题的标准套路")[
  + #strong[给节点求插值多项式]：节点少用 Lagrange（直接写 $l_i$）#linebreak() 节点多用 Newton 差商表（更省、可加节点）。
  + #strong[给数据求差商]：画表，按“相邻两列作差 / 节点跨度”递推#linebreak() 别忘记分母是首尾节点之差 $x_k - x_0$。
  + #strong[求余项 / 误差界]：写 $R_n = f^((n+1))(xi)/(n+1)! omega_(n+1)(x)$#linebreak() 求 $max |omega_(n+1)|$，取 $M_(n+1)$#linebreak() 若 $f$ 是高次多项式，直接用 $omega$ 表达。
  + #strong[分段线性]：在对应小区间代两点公式#linebreak() 误差界给 $M_2 h^2/8$，注意 $h$ 是最大区间长度。
  + #strong[检查]：$P_n(x_i) = y_i$#linebreak() 插值多项式次数 $<= n$#linebreak() $R_n(x_i) = 0$。
]

#method("数值积分题的标准套路")[
  + #strong[给公式求代数精度]：从 $f = 1$ 开始逐个代入 $x^j$ 直到不成立，精度 $m$ = 最后一个成立次数#linebreak() 注意 $sum A_k = b-a$ 先检验。
  + #strong[待定系数使精度最高]：令对 $1, x, dots, x^n$ 精确，解方程组得 $A_k$（或节点 / 系数）#linebreak() 再检验 $x^(n+1)$ 是否精确（可能额外高一次）。
  + #strong[求积公式构造（插值型）]：$A_k = integral_a^b l_k(x) dif x$#linebreak() 写出 $l_k$ 再积分。
  + #strong[误差阶 / 步长选择]：复化梯形 $O(h^2)$，复化 Simpson $O(h^4)$#linebreak() 若要求误差 $<= epsilon$，解 $C h^p <= epsilon$ 得 $h$，再 $n = (b-a)/h$ 向上取整。
  + #strong[Romberg]：先列 $T_1, T_2, T_4$（用递推加中点），再用 $S = (4T_(2n) - T_n)/3$、$C = (16S_(2n) - S_n)/15$、$R = (64C_(2n) - C_n)/63$。
  + #strong[检查]：权重和 $= b-a$#linebreak() 代数精度是否符合已知（梯形 1、Simpson 3、Cotes 5、Gauss 2 点 3）。
]

#summary("第七章")[
  + 插值唯一性：$n+1$ 个互异节点唯一确定 $n$ 次插值多项式#linebreak() Lagrange 基 $l_i(x_j) = delta_(i j)$，$sum l_i = 1$。
  + 余项：$R_n(x) = (f^((n+1))(xi))/((n+1)!) omega_(n+1)(x)$，$omega_(n+1) = product (x - x_i)$。
  + 差商：$f[x_0, dots, x_k] = (f[x_1, dots, x_k] - f[x_0, dots, x_(k-1)])/(x_k - x_0)$#linebreak() 对称#linebreak() $= f^((k))(xi)/k!$#linebreak() $k$ 次多项式 $k$ 阶差商为常数。
  + Newton 插值：$N_n(x) = f(x_0) + sum_(k=1)^n f[x_0, dots, x_k] product_(j<k)(x - x_j)$#linebreak() 增加节点只加一项。
  + Runge 现象：等距高次插值在端点振荡不收敛#linebreak() 分段线性 $I_h$ 误差 $<= M_2 h^2/8$#linebreak() Hermite $C^1$、三次样条 $C^2$。
  + 代数精度：对 $<= m$ 次多项式精确、对 $m+1$ 次不精确#linebreak() 插值型公式至少 $n$ 次#linebreak() 权重和 $b-a$。
  + Newton–Cotes：梯形（$n=1$，精度 1，$-h^3/12 f''$）、Simpson（$n=2$，精度 3，$-(b-a)^5/2880 f^((4))$）、Cotes（$n=4$，精度 5）#linebreak() $n$ 偶至少 $n+1$ 次#linebreak() $n>=8$ 负系数不稳定。
  + 复化：$T_n = h[1/2 f(a) + sum_(i=1)^(n-1) f(x_i) + 1/2 f(b)]$，误差 $-(b-a)h^2/12 f''$#linebreak() 
    $S_n = h/3[f(a) + 4 sum_("奇") + 2 sum_("偶内") + f(b)]$（$2n$ 个子区间，$h=(b-a)/(2n)$），误差 $-(b-a)h^4/180 f^((4))$。
  + Romberg：$S_n = (4T_(2n) - T_n)/3$，$C_n = (16S_(2n) - S_n)/15$，$R_n = (64C_(2n) - C_n)/63$#linebreak() 统一 $R_(k,j) = R_(k,j-1) + (R_(k,j-1) - R_(k-1,j-1))/(4^j - 1)$。
]

#warn("本章高频易错清单")[
  + Lagrange 基 $l_i(x_j) = delta_(i j)$#linebreak() $sum l_i(x) = 1$，不是 $sum l_i(x) = x$。
  + 差商分母是 $x_k - x_0$（首尾差），不是 $x_k - x_(k-1)$#linebreak() 差商表列与列之间不要错位。
  + 余项中 $omega_(n+1)(x) = product_(i=0)^n (x - x_i)$ 有 $n+1$ 个因子#linebreak() $n$ 次插值对应 $f^((n+1))$，别写成 $f^((n))$。
  + 分段线性误差 $M_2 h^2/8$，不是 $M_2 h/8$ 或 $M_2 h^2/4$（$h^2/4$ 是 $omega_2$ 最大值，还要除以 2!）。
  + 代数精度验证：$f = 1$ 时 $sum A_k = b-a$#linebreak() 若公式对 $x^(m+1)$ 精确，则精度至少 $m+1$，要写到第一个不精确的次幂。
  + Simpson 公式的代数精度是 3，不是 2#linebreak() 因为 $n=2$ 为偶数，额外多 1 次。
  + Simpson 公式分母是 6（单区间）或 $h/3$（复化，$h$ 是子区间半宽）#linebreak() $-(b-a)^5/2880$ 中 $b-a$ 是总区间长，别和步长混淆。
  + 复化梯形误差是 $O(h^2)$，复化 Simpson 是 $O(h^4)$#linebreak() Simpson 用 $2n$ 个子区间时 $h = (b-a)/(2n)$，误差公式里 $h$ 是这个步长。
  + Romberg 外推系数是 $4^j - 1$（$j=1$: 3，$j=2$: 15，$j=3$: 63），别写成 $2^j - 1$。
  + $n >= 8$ 的 Newton–Cotes 出现负系数，不稳定#linebreak() 不要用高阶 NC，改用复化。
]
