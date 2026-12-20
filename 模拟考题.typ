#import "template.typ": *

#set document(
  title: "计算方法与优化 模拟考题与题型套路（A/B 卷）",
  author: "wolllf (https://github.com/Ariestar)",
  keywords: ("计算方法与优化", "模拟考题", "题型套路", "Typst"),
)

#set page(
  paper: "a4", margin: (x: 2cm, y: 2.2cm), numbering: "1",
  header: context {
    set text(size: 8pt, fill: rgb("#7A8699"))
    grid(columns: (1fr, auto), align: (left, right), [计算方法与优化 · 模拟考题与题型套路], [wolllf · GitHub Ariestar])
    v(-0.35em)
    line(length: 100%, stroke: 0.4pt + rgb("#C9D3E0"))
  },
)
#set text(font: ("Times New Roman", "SimSun"), size: 10.5pt, lang: "zh", region: "cn")
#set par(justify: true, leading: 0.8em, spacing: 1.0em)
#set heading(numbering: "1.1")
#show heading.where(level: 1): it => block(above: 1.2em, below: 0.8em)[
  #line(length: 100%, stroke: 1.2pt + navy)
  #v(0.3em)
  #text(size: 18pt, weight: "bold", fill: navy, font: ("Microsoft YaHei", "SimHei"))[#it.body]
]
#show heading.where(level: 2): set text(size: 13pt, weight: "bold", fill: navy, font: ("Microsoft YaHei", "SimHei"))
#show heading.where(level: 3): set text(size: 11pt, weight: "bold", fill: blue, font: ("Microsoft YaHei", "SimHei"))

#let qhead(n, score, body) = block(above: 0.8em, below: 0.4em)[
  #text(size: 11pt, weight: "bold", fill: navy)[第 #n 题（#score 分）]
  #h(0.6em)
  #body
]
#let answer(body) = block(
  width: 100%, breakable: true, above: 0.4em, below: 0.8em,
  fill: rgb("#F4F7FB"), stroke: (left: 3pt + blue), inset: (x: 0.9em, y: 0.5em), radius: (right: 3pt),
)[#text(weight: "bold", fill: blue)[解]#h(0.5em)#body]

#let drill(title, body) = block(
  width: 100%, breakable: true, above: 0.45em, below: 0.7em,
  fill: rgb("#F2F9F4"), stroke: (left: 3pt + green), inset: (x: 0.9em, y: 0.5em), radius: (right: 3pt),
)[#text(weight: "bold", fill: green, font: ("Microsoft YaHei", "SimHei"))[随堂练｜#title]#h(0.5em)#body]

#align(center)[
  #v(0.8cm)
  #text(size: 24pt, weight: "bold", fill: navy, font: ("Microsoft YaHei", "SimHei"))[计算方法与优化 模拟考题]
  #v(0.6em)
  #text(size: 12pt, fill: blue)[题型套路 · 随堂练 · A / B 两卷 · 答案与评分要点]
  #v(0.4em)
  #text(size: 9.5pt, fill: rgb("#7A8699"))[wolllf · https://github.com/Ariestar]
]

= 题型套路总结（不限于本卷）

#block(fill: rgb("#F3F6FA"), stroke: (left: 3pt + navy), inset: 1em, radius: (right: 3pt))[
  #set par(first-line-indent: 0em)
  做题先判断三件事：#key[属于 A–H 哪一块]、#key[计算题还是证明 / 转化题]、#key[前提条件是什么]（对称正定？列满秩？凸？$0 < omega < 2$？）。
  下面按“题面信号 → 固定步骤 → 检查”整理，并配一道随堂练（答案紧随）。括号内给出本卷对应题号。
]

== 一张总决策表

#table(
  columns: (1.5fr, 1.2fr, 2.3fr),
  align: (left, left, left),
  stroke: 0.4pt + rgb("#C9D3E0"),
  fill: (_, y) => if y == 0 { rgb("#E8EEF6") },
  table.header([题面信号], [对应模型 / 工具], [第一动作]),
  [“求 $||A||_1, ||A||_infinity, ||A||_2$”], [算子范数], [列和 / 行和 / $A^T A$ 最大特征值开方],
  [“扰动 $delta b$ / $delta A$，估计误差”], [条件数], [$kappa(A) = ||A|| ||A^(-1)||$ 乘相对扰动],
  [“$A = L U$ / 解 $A x = b$ / 选主元”], [直接法], [Doolittle 行→列#linebreak() 列主元 $P A = L U$#linebreak() 回代],
  [“$A$ 对称正定 / 分解成 $G G^T$”], [Cholesky], [顺序主子式判 SPD#linebreak() 按列开方],
  [“Jacobi / GS / SOR，是否收敛”], [迭代法], [写 $B$#linebreak() 算 $rho(B)$ 或行范数 / 对角占优],
  [“最速下降 / 共轭梯度 / 手算两步”], [梯度法], [$r_0 = b - A x_0$，$p_0 = r_0$#linebreak() 五件套],
  [“拟合直线 / 最小二乘 / 残差正交”], [正规方程], [$A^T A x = A^T b$#linebreak() $r = b - A x$#linebreak() $A^T r = 0$],
  [“QR / Householder / Gram–Schmidt”], [正交化], [消列构造 $H$#linebreak() $Q^T Q=I$#linebreak() $R=Q^T A$],
  [“SVD / 伪逆 / 最小范数解”], [SVD], [算 $A^T A$ 或 $A A^T$ 特征值#linebreak() $sigma_i$ 降序#linebreak() $A^(dagger)$],
  [“二分 / 不动点 / 收敛阶 / 牛顿”], [非线性方程], [验证 $g$ 映射与导数#linebreak() 算 $g'$、$g''$#linebreak() 牛顿式],
  [“差商 / 插值多项式 / 余项”], [插值], [差商表#linebreak() $N_n$#linebreak() $omega_(n+1)$],
  [“代数精度 / 待定系数 / 复化 / Romberg”], [数值积分], [代 $1,x,x^2,dots$#linebreak() 误差阶 $h^p$#linebreak() 外推],
  [“证明集合凸 / 判断函数凸 / 强凸”], [凸分析], [定义 / 二阶 Hessian / 一阶下界],
  [“化 LP / SOCP / SDP / 松弛”], [凸优化建模], [辅助变量、松弛、Schur 补、$X = x x^T -> X >= 0$],
  [“对偶 / KKT / 投影 / 梯度下降”], [最优性理论], [$L$、$inf_x L$#linebreak() KKT 四条件#linebreak() Armijo / 二次上界],
)

== 范数与条件数

#method("算子范数 + 条件数：三步")[
  + #strong[识别]：给矩阵求三种范数 / 扰动界 / 证明范数不等式。
  + #strong[步骤]：$||A||_1$ 列和最大，$||A||_infinity$ 行和最大#linebreak() $||A||_2 = sqrt(lambda_max(A^T A))$（$A$ 对称时可取 $|lambda|_max$）#linebreak() 
    $||A||_F = sqrt(sum a_(i j)^2)$#linebreak() $kappa = ||A|| ||A^(-1)||$，谱条件数 $= sigma_max/sigma_min$。
  + #strong[检查]：$||A||_2 <= sqrt(||A||_1 ||A||_infinity)$，$||A||_2 <= ||A||_F$#linebreak() 可达界向量取 $A^T A$ 最大特征向量。
  + #strong[扰动]：$b$ 扰动给 $<= kappa (||delta b||)/(||b||)$#linebreak() $A$ 扰动给 $<= kappa (||delta A||)/(||A||)$。
]

#drill("算子范数与扰动")[
  设 $A = mat(1, 2; 2, 4)$（秩 1）。求 $||A||_1, ||A||_infinity, ||A||_2, ||A||_F$。
  #answer[$||A||_1 = max(3,6)=6$#linebreak() $||A||_infinity = max(3,6)=6$#linebreak() $A^T A = mat(5,10;10,20)$，特征值 $25,0$，$||A||_2=5$#linebreak() $||A||_F = sqrt(1+4+4+16)=5$。]
]

== 直接法（LU / 列主元 / Cholesky）

#method("分解题：按行→按列，最后两步代")[
  + #strong[Doolittle]：$L$ 单位下三角、$U$ 上三角#linebreak() 对 $k=1,dots,n$：
    $u_(k j) = a_(k j) - sum_(s<k) l_(k s) u_(s j)$（$j>=k$）#linebreak() $l_(i k) = (a_(i k) - sum_(s<k) l_(i s) u_(s k))/u_(k k)$（$i>k$）。
  + #strong[求解]：$L y = b$（前代），$U x = y$（回代）。列主元时右端先换为 $P b$。
  + #strong[Cholesky]：先判 SPD（顺序主子式全正）#linebreak() $g_(j j) = sqrt(a_(j j) - sum_(k<j) g_(j k)^2)$，$g_(i j) = (a_(i j) - sum_(k<j) g_(i k) g_(j k))/g_(j j)$。
  + #strong[检查]：$L U = A$（或 $G G^T = A$）#linebreak() $A x = b$#linebreak() $g_(i i) > 0$。
]

#drill("小型 LU + Cholesky")[
  (1) 对 $A = mat(2, 1; 4, 3)$ 做 Doolittle 分解并解 $A x = (1, 5)^T$。
  (2) 对 $B = mat(4, 2; 2, 5)$ 做 Cholesky 分解。
  #answer[(1) $L = mat(1,0;2,1)$，$U = mat(2,1;0,1)$#linebreak() $L y=(1,5)^T => y=(1,3)^T$#linebreak() $U x=y => x=(0,3)^T$。
  (2) $g_11=2$，$g_21=1$，$g_22=sqrt(5-1)=2$，故 $G = mat(2,0;1,2)$。]
]

== 迭代法（Jacobi / GS / SOR）

#method("写迭代矩阵 → 判谱半径")[
  + #strong[拆分]：$A = D + L + U$（$L,U$ 保留原符号）。
  + #strong[矩阵]：$B_J = -D^(-1)(L+U)$#linebreak() $B_(G S) = -(D+L)^(-1) U$#linebreak() $B_omega = (D+omega L)^(-1)[(1-omega)D - omega U]$。
  + #strong[判收敛]：$rho(B) < 1$（充要）#linebreak() 或 $||B||_infinity < 1$（充分）#linebreak() 或严格对角占优（Jacobi、GS 收敛）#linebreak() 或 SPD + $0 < omega < 2$（SOR 收敛）。
  + #strong[检查]：复特征值取模#linebreak() SOR 收敛必有 $0 < omega < 2$#linebreak() Jacobi 与 GS 无必然强弱。
]

#drill("2×2 迭代矩阵与谱半径")[
  对 $A = mat(3, -1; -1, 2)$ 写 Jacobi 与 GS 迭代矩阵，求谱半径并判断收敛。
  #answer[$B_J = mat(0,1/3;1/2,0)$，特征值 $plus.minus 1/sqrt(6)$，$rho = 1/sqrt(6)<1$#linebreak() 
  $B_(G S) = mat(0,1/3;0,1/6)$，$rho = 1/6<1$#linebreak() 均对任意初值收敛。]
]

== 梯度法与共轭梯度

#method("CG 手算：五件套 + 结构检查")[
  + 初始化 $r_0 = b - A x_0$，$p_0 = r_0$。
  + 每步：$A p_k$ → $p_k^T A p_k$ → $alpha_k = (r_k^T r_k)/(p_k^T A p_k)$ → $x_(k+1), r_(k+1)$ →
    若 $r_(k+1) != 0$：$beta_k = (r_(k+1)^T r_(k+1))/(r_k^T r_k)$，$p_(k+1) = r_(k+1) + beta_k p_k$。
  + 检查：$r_(k+1)^T r_k = 0$#linebreak() $p_(k+1)^T A p_k = 0$#linebreak() $n$ 步内 $r_n = 0$。
  + 收敛界：最速下降 $((kappa-1)/(kappa+1))^k$#linebreak() CG $2((sqrt(kappa)-1)/(sqrt(kappa)+1))^k$。
]

#drill("CG 一步")[
  $A = mat(2, 1; 1, 2)$，$b = (2, 0)^T$，$x_0 = 0$。求 $alpha_0, x_1, r_1$ 与 $p_1$。
  #answer[$r_0=p_0=(2,0)^T$#linebreak() $A p_0=(4,2)^T$#linebreak() $alpha_0 = 4/8 = 1/2$#linebreak() $x_1=(1,0)^T$，$r_1=(0,-1)^T$#linebreak() 
  $beta_0 = 1/4$，$p_1 = (1/2, -1)^T$。]
]

== 最小二乘、QR、SVD 与伪逆

#method("三类最小二乘 + Householder / SVD")[
  + #strong[超定列满秩]：$A^T A x = A^T b$ → $r = b - A x$ → 验证 $A^T r = 0$ → $||r||^2$。
  + #strong[欠定 / 秩亏]：求通解 $x_0 + ker A$，配方最小化 $||x||^2$ 得 $x_min$#linebreak() 或 $x_min = A^(dagger) b$。
  + #strong[Householder]：取活动列 $a$#linebreak() $alpha = -op("sgn")_+(a_1)||a||$#linebreak() $v = a - alpha e_1$#linebreak() $H = I - 2v v^T/(v^T v)$#linebreak() $H a = alpha e_1$。
  + #strong[QR 解 LS]：$Q^T b = (c_1; c_2)$，解 $R x = c_1$，最小残差 $||c_2||$。
  + #strong[SVD]：$A^T A$ 特征值开方得 $sigma_i$ 降序#linebreak() $v_i$ 单位特征向量#linebreak() $u_i = A v_i/sigma_i$#linebreak() $A^(dagger) = sum v_i u_i^T/sigma_i$。
  + #strong[检查]：奇异值降序#linebreak() $A^(dagger)b perp ker A$#linebreak() $A^T r = 0$。
]

#drill("直线拟合 + 伪逆")[
  (1) 对点 $(0,0),(1,1),(2,3)$ 拟合 $y = a + c t$，求 $a, c$ 与残差平方和。
  (2) 设 $A = mat(2,0; 0,0; 0,3)$，$b = (4,1,6)^T$，求 $A^(dagger) b$。
  #answer[(1) $A = mat(1,0;1,1;1,2)$，$A^T A = mat(3,3;3,5)$，$A^T b = (4,7)^T$，解得 $a = -1/6$，$c = 3/2$#linebreak() $r = (1/6,-1/3,1/6)^T$，$||r||^2 = 1/6$。
  (2) $sigma_1=3$（$v_1=e_2$，$u_1=e_3$），$sigma_2=2$（$v_2=e_1$，$u_2=e_1$）#linebreak() $A^(dagger)b = e_2 (6/3) + e_1 (4/2) = (2,2)^T$。]
]

== 非线性方程

#method("判收敛 → 求收敛阶 → 牛顿")[
  + #strong[不动点全局]：验证 $g([a,b]) subset [a,b]$ 与 $max |g'| = L < 1$#linebreak() 局部看 $|g'(x^*)|<1$#linebreak() 分散看 $|g'|>1$（局部排斥）。
  + #strong[收敛阶]：算 $g'(x^*)$：非零 ⇒ 1 阶#linebreak() $g'(x^*)=0$，$g''(x^*) != 0$ ⇒ 2 阶#linebreak() 一般第一个非零 $g^((p))(x^*)$ 给 $p$ 阶，常数 $|g^((p))|/p!$。
  + #strong[二分法]：每次区间减半，误差 $(b-a)/2^(k+1)$。
  + #strong[牛顿]：$x - f/f'$#linebreak() 单根二阶，常数 $|f''|/(2|f'|)$#linebreak() 重根 $m$：普通牛顿线性 $(m-1)/m$，修正牛顿乘 $m$ 恢复二阶。
  + #strong[检查]：迭代值在根附近#linebreak() 误差平方关系#linebreak() 重根先用因式分解找 $m$。
]

#drill("收敛阶与牛顿")[
  (1) 方程 $x^3 - x - 1 = 0$，迭代 $x_(k+1) = (x_k + 1)^(1/3)$ 在根附近是否收敛？几阶？
  (2) 对 $f(x) = x^3$ 用普通牛顿，误差比值是多少？
  #answer[(1) 根 $alpha$ 满足 $alpha^3 = alpha + 1$#linebreak() $g'(x) = 1/3 (x+1)^(-2/3)$，在 $alpha>1$ 处 $g'(alpha) = 1/(3 alpha^2) in (0,1)$，故收敛，1 阶，常数为 $1/(3alpha^2)$。
  (2) $x_(k+1) = x_k - x_k/3 = (2/3)x_k$，重根 $m=3$，误差比值 $(m-1)/m = 2/3$。]
]

== 插值与数值积分

#method("差商表 / 余项 / 代数精度 / 复化")[
  + #strong[插值]：节点少用 Lagrange，多 / 要加节点用 Newton 差商#linebreak() 余项 $R_n = (f^((n+1))(xi))/((n+1)!) omega_(n+1)(x)$。
  + #strong[分段线性]：$|R| <= M_2 h^2/8$#linebreak() Runge 现象说明高次等距插值不可靠。
  + #strong[代数精度]：把 $1,x,x^2,dots$ 依次代入直到不精确#linebreak() 插值型 $A_k = integral l_k$#linebreak() 权重和 $= b-a$。
  + #strong[复化]：梯形 $O(h^2)$，Simpson $O(h^4)$（$2n$ 个子区间，$h=(b-a)/(2n)$）#linebreak() Romberg $S=(4T_(2n)-T_n)/3$，$C=(16S_(2n)-S_n)/15$，$R=(64C_(2n)-C_n)/63$。
]

#drill("差商 + Simpson")[
  (1) 已知 $f(0)=1, f(1)=3, f(2)=9$，求二次 Newton 插值多项式。
  (2) 用 Simpson 公式计算 $integral_0^2 x^2 dif x$（单区间）并与精确值比较。
  #answer[(1) 差商 $f[0,1]=2$，$f[1,2]=6$，$f[0,1,2]=(6-2)/2=2$#linebreak() $N_2(x) = 1 + 2x + 2 x(x-1) = 2x^2 + 1$（验证 $x=2$ 得 9）。
  (2) $(2/6)[0 + 4(1) + 4] = (1/3)(8) = 8/3$，精确值 $8/3$，相等（Simpson 对二次精确）。]
]

== 优化：凸性、典型问题、对偶与 KKT、梯度下降

#method("凸性判定 → 建模 / 松弛 → 对偶 / KKT → 梯度下降")[
  + #strong[凸集 / 凸函数]：定义或 $nabla^2 f >= 0$#linebreak() 严格凸 $nabla^2 f > 0$#linebreak() 强凸 $nabla^2 f >= m I$#linebreak() 凹函数 $nabla^2 f <= 0$。
  + #strong[LP 转化]：松弛变量 $s >= 0$#linebreak() $x = x^+ - x^-$#linebreak() 绝对值和引入 $u_i >= |(A x-b)_i|$#linebreak() $||x||_infinity$ 引入 $t$ 使 $-t bold(1) <= A x-b <= t bold(1)$。
  + #strong[SOCP / SDP]：二次锥 $(u_0, bar(u))$：$||bar(u)||_2 <= u_0$#linebreak() SDP 松弛 $X = x x^T -> X >= 0$，$tilde(X)_(n+1,n+1)=1$#linebreak() $lambda_max(A) <= t <=> t I - A >= 0$。
  + #strong[对偶]：$L = f + sum lambda_i c_i + sum nu_i c_i$，$lambda >= 0$#linebreak() $g = inf_x L$#linebreak() 弱对偶总成立#linebreak() Slater 保证强对偶#linebreak() LP 对偶 $max -b^T nu$ s.t. $A^T nu + c >= 0$。
  + #strong[KKT]：驻点 + 原始可行 + 乘子可行 + 互补松弛 $lambda_i c_i = 0$#linebreak() 凸 + Slater 下充要。
  + #strong[梯度下降]：Armijo 回退#linebreak() $L$-光滑 $alpha <= 1/L$#linebreak() 凸 $O(1/k)$#linebreak() 强凸 $Delta_k <= (1-m alpha_min)^k Delta_0$，$O(kappa log(1/epsilon))$。
]

#drill("凸性 + LP + 对偶")[
  (1) 判断 $f(x,y) = x^2 + 2 x y + 3 y^2$ 的凸性。
  (2) 写出 $min ||A x - b||_1$ 的 LP 形式。
  (3) 写出 $min ||x||_1$ s.t. $A x = b$ 的对偶。
  #answer[(1) $nabla^2 f = mat(2,2;2,6)$，顺序主子式 $2>0$，$12-4=8>0$，正定，故严格凸。
  (2) $min sum u_i$ s.t. $-u <= A x - b <= u$，$u >= 0$（$x$ 自由#linebreak() 也可 $x = x^+ - x^-$）。
  (3) $max b^T lambda$ s.t. $||A^T lambda||_infinity <= 1$。]
]

= 补充：优化新题速览（`review_优化部分_习题版`）

#block(fill: rgb("#F3F6FA"), stroke: (left: 3pt + navy), inset: 0.9em, radius: (right: 3pt))[
  #set par(first-line-indent: 0em)
  #text(size: 9.5pt)[老师新发的优化 20 题里最典型的“题面信号 → 步骤”再练 8 道#linebreak() 完整 20 题全解见主笔记附录 9.4。]
]

#method("优化新题五类套路")[
  + #strong[收敛速度 / 复杂度]：比值 $e_(k+1)/e_k$ 判线性 / 超线性 / 次线性#linebreak() $e_(k+1)/e_k^2$ 判二次#linebreak() 由 $C/sqrt(k) <= epsilon$ 解 $k$。
  + #strong[稀疏优化]：$||x||_0$ 枚举支撑#linebreak() $||x||_1$ 用三角不等式凑下界#linebreak() $||x||_2$ 用 Cauchy–Schwarz 取等条件。
  + #strong[凸集 / 凸包 / 分离]：凸包用权重非负且和为 1 写线性不等式#linebreak() 严格分离用 $max_C < b < min_D$#linebreak() 支撑线用过边界点的半空间。
  + #strong[凸函数 / 强凸 / 下水平集]：二阶条件看 Hessian 特征值#linebreak() 下水平集均凸不能推凸（反例 $x^3$）#linebreak() 一范数下强凸两定义不等价（反例 $1/2||x||_1^2$）。
  + #strong[建模 / 对偶 / KKT]：先化简约束再判标准形#linebreak() L1 / L∞ 拟合引入 $u_i $ / $t$#linebreak() LP 对偶用 $L$ 在 $x>=0$ 上下确界#linebreak() KKT 的乘子可为 0。
]

#drill("补充练 1：收敛速度")[
  $e_k = 2^(-2^k)$ 是否二次收敛？若 $f(x_k) - f^* <= 2/sqrt(k)$，要使目标误差 $<= 0.1$ 至少取多大 $k$？
  #answer[$e_(k+1) = 2^(-2^(k+1)) = (2^(-2^k))^2 = e_k^2$，故 $e_(k+1)/e_k^2 = 1$，Q-二次收敛#linebreak() $2/sqrt(k) <= 0.1 => sqrt(k) >= 20 => k >= 400$。]
]

#drill("补充练 2：稀疏优化")[
  $x_1 + 2x_2 = 2$。分别求使 $||x||_0$、$||x||_1$、$||x||_2$ 最小的解。
  #answer[$||x||_0$：$(2,0)^T$ 或 $(0,1)^T$，最小 1#linebreak() $||x||_1$：由 $2 <= 2||x||_1 - |x_1|$ 得 $||x||_1 >= 1$，取等需 $x_1=0$，解 $(0,1)^T$#linebreak() $||x||_2$：Cauchy 得 $>= 2/sqrt(5)$，取等 $x = t(1,2)^T$，$t=2/5$，解 $(2/5,4/5)^T$。]
]

#drill("补充练 3：凸集与分离")[
  $S = {(0,0),(2,0),(0,1)}$。写出 $op("conv") S$ 的线性不等式#linebreak() 判断 $(1,1/2)$ 是否在凸包中并写出凸组合#linebreak() 用 $x_1 = b$ 严格分离圆盘 $||x||_2 <= 1$ 与 $||x-(4,0)^T||_2 <= 1$。
  #answer[$op("conv") S = {x_1 >= 0, x_2 >= 0, x_1 + 2x_2 <= 2}$#linebreak() $(1,1/2) = 0*(0,0) + 1/2*(2,0) + 1/2*(0,1)$，在斜边上#linebreak() 严格分离需 $1 < b < 3$。]
]

#drill("补充练 4：下水平集与 Jensen")[
  判断“下水平集均为凸集”能否推出函数凸，并给出反例#linebreak() 对 $f(x) = x^2$ 与 $X$ 等概率取 $-1,1,3$ 验证 Jensen 不等式。
  #answer[不能。反例 $g(x) = x^3$：下水平集 $(-infinity, root(3,alpha)]$ 均为凸集，但 $g(-1) = -1 > -4 = (g(-2)+g(0))/2$。$E X = 1$，$f(E X) = 1 <= 11/3 = E f(X)$。]
]

#drill("补充练 5：二次函数凸性")[
  $f(x_1,x_2) = x_1^2 + 2a x_1 x_2 + x_2^2 - 2x_1$。求 Hessian 特征值，确定 $f$ 凸的 $a$ 范围#linebreak() $a = 1$ 时限制在 $(t,-t)$ 上说明为什么不严格凸。
  #answer[$nabla^2 f = mat(2, 2a; 2a, 2)$，特征值 $2 plus.minus 2a$#linebreak() 半正定 $<=> -1 <= a <= 1$。$a=1$ 时 $f(t,-t) = -2t$ 为线性，取等号，故不严格凸。]
]

#drill("补充练 6：强凸一范数反例")[
  $f(x) = 1/2||x||_1^2$ 在 $RR^2$ 上。验证定义 1（$m=1$），并用 $x=(1,0)^T, y=(0,1)^T$ 说明定义 2 不成立。
  #answer[$f - 1/2||x||_1^2 = 0$ 凸，定义 1 成立#linebreak() $f(x)=f(y)=f((1/2,1/2))=1/2$，$||x-y||_1 = 2$#linebreak() 定义 2 右端 $= 1/2 - m/8 * 4 = 1/2 - m/2 < 1/2$ 对任意 $m>0$，不成立。]
]

#drill("补充练 7：LP 对偶与弱对偶")[
  $min x_1 + 2x_2$ s.t. $x_1 + x_2 = 3, x_1, x_2 >= 0$。写出对偶并求解#linebreak() 验证 $(3,0)^T$ 最优。
  #answer[引入自由乘子 $y$：$L = 3y + (1-y)x_1 + (2-y)x_2$，对偶 $max 3y$ s.t. $y <= 1, y <= 2$。$y^*=1$，对偶值 3。对任意可行 $x>=0$，$x_1+2x_2 >= 3$，$(3,0)$ 达到下界 3，故最优。]
]

#drill("补充练 8：KKT 与有效约束乘子")[
  $min 1/2(x-3)^2$ s.t. $0 <= x <= 1$。求 $x^*$ 与乘子#linebreak() 若目标换成 $1/2(x-1)^2$，乘子又如何？
  #answer[目标中心 3：$x^*=1$，$lambda_1=0$（约束 $-x<=0$），$lambda_2=2$（约束 $x-1<=0$）。目标中心 1：$x^*=1$，$lambda_1=lambda_2=0$——约束 $x<=1$ 有效但乘子为 0。]
]

= 模拟考卷 A

#block(fill: rgb("#F3F6FA"), stroke: (left: 3pt + navy), inset: 0.9em, radius: (right: 3pt))[
  #set par(first-line-indent: 0em)
  #text(size: 9.5pt)[考试时间 120 分钟，满分 100 分。允许使用计算器（仅四则运算），闭卷。请写出关键步骤与理由。]
]

#qhead(1, 8)[填空（每空 2 分）]
#block(fill: rgb("#FAFBFD"), stroke: 0.4pt + rgb("#C9D3E0"), inset: 0.8em, radius: 2pt)[
  (1) $x = (0, -3, 4)^T$ 的 $||x||_1 = underline(#h(2em))$，$||x||_2 = underline(#h(2em))$，$||x||_infinity = underline(#h(2em))$。
  #linebreak()
  (2) $A = op("diag")(3, 4)$ 的 $||A||_2 = underline(#h(2em))$，$||A||_F = underline(#h(2em))$，$kappa_2(A) = underline(#h(2em))$。
  #linebreak()
  (3) 最小二乘问题 $min ||A x - b||_2$ 的正规方程为 $underline(#h(5em))$#linebreak() 其残差 $r = b - A x$ 满足 $underline(#h(4em))$。
  #linebreak()
  (4) SOR 迭代收敛的必要条件是 $underline(#h(3em))$#linebreak() 若 $A$ 实对称正定且 $underline(#h(3em))$，则 SOR 收敛。
]

#qhead(2, 8)[范数与条件数]
设 $A = mat(2, -1; -1, 2)$。
(1) 求 $||A||_1$，$||A||_infinity$，$||A||_2$，$||A||_F$ 与 $kappa_2(A)$。
(2) 若解 $A x = b$ 时右端扰动满足 $(||delta b||_2)/(||b||_2) <= 10^(-3)$，用谱条件数估计解的相对误差上界。
(3) 证明对任意算子范数，$||A^(-1)|| >= 1/(||A||)$。

#qhead(3, 10)[直接法]
(1) 对 $A = mat(2, 1, 1; 4, 3, 3; 2, 3, 5)$ 作 Doolittle 分解 $A = L U$。（5 分）
(2) 设 $b = (1, 2, 3)^T$，用 (1) 的分解解 $A x = b$ 并验算 $A x = b$。（2 分）
(3) 判断 $B = mat(4, 2, 4; 2, 5, 4; 4, 4, 6)$ 是否对称正定#linebreak() 若是，求 Cholesky 分解 $B = G G^T$（$G$ 对角元为正）。（3 分）

#qhead(4, 8)[迭代法]
设 $A = mat(4, -1, 0; -1, 4, -1; 0, -1, 4)$，$b = (2, 0, 2)^T$。
(1) 写出 Jacobi 迭代矩阵 $B_J$，计算 $||B_J||_infinity$，判断 Jacobi 是否收敛。（3 分）
(2) 写出 Gauss–Seidel 迭代矩阵 $B_(G S)$，并说明 GS 是否收敛。（3 分）
(3) 取 SOR 松弛因子 $omega = 1.5$ 与 $omega = 2.5$，分别判断 SOR 是否收敛，说明理由。（2 分）

#qhead(5, 8)[共轭梯度法]
设 $A = mat(4, 1; 1, 3)$，$b = (1, 2)^T$，取 $x_0 = (0, 0)^T$。
(1) 用共轭梯度法计算一步，写出 $r_0, alpha_0, x_1, r_1, beta_0, p_1$。（4 分）
(2) 再计算一步，求 $x_2, r_2$，验证 $r_2 = 0$ 并检查 $A x_2 = b$。（3 分）
(3) 说明为什么 CG 在精确算术下至多 $n$ 步终止。（1 分）

#qhead(6, 10)[最小二乘与 QR]
(1) 用直线 $y = a + c t$ 拟合数据点 $(1, 2), (2, 3), (3, 5)$。写出设计矩阵 $A$ 与观测向量 $b$，解正规方程求 $a, c$，并求残差 $r$、$r^T r$，验证 $A^T r = 0$。（7 分）
(2) 设 $C = mat(1, 2; 2, 1; 2, -2)$。构造 Householder 变换 $H_1$ 使 $H_1$ 作用于 $C$ 的第一列后变为 $(-3, 0, 0)^T$，并求出 $C$ 的一个 QR 分解 $C = Q R$。（3 分）

#qhead(7, 8)[SVD 与伪逆]
设 $A = mat(6, 0; 0, 0; 0, 8)$，$b = (1, 2, 3)^T$。
(1) 求 $A^T A$ 的特征值、奇异值及对应的左右单位奇异向量，写出紧致 SVD $A = U_r Sigma_r V_r^T$。（4 分）
(2) 求 Moore–Penrose 伪逆 $A^(dagger)$ 与最小范数最小二乘解 $x_min = A^(dagger) b$。（3 分）
(3) 求残差 $r = b - A x_min$，验证 $r perp op("range")(A)$。（1 分）

#qhead(8, 8)[非线性方程]
(1) 用二分法求 $f(x) = x^3 - 2x - 5 = 0$ 在 $[2, 3]$ 内的根，做 3 次二分，写出每次的区间，并给出以第 3 次区间中点为近似根时的绝对误差上界。（3 分）
(2) 方程 $x^2 - 5x + 4 = 0$ 在 $[1, 2]$ 内有一根。取迭代 $x_(k+1) = (x_k^2 + 4)/5$，验证它在 $[1, 2]$ 上全局收敛，并求收敛阶#linebreak() 取 $x_0 = 1.5$ 计算 $x_1, x_2$。（3 分）
(3) 对 $f(x) = x^2 - 2$ 用牛顿法，取 $x_0 = 2$，计算 $x_1, x_2$，并写出该迭代的收敛阶与渐近误差常数。（2 分）

#qhead(9, 8)[插值与误差]
(1) 已知 $f(0)=1, f(1)=2, f(2)=5$，作差商表并求二次 Newton 插值多项式 $N_2(x)$#linebreak() 用 $N_2$ 计算 $f(1.5)$ 的近似值。（4 分）
(2) 设 $f in C^3[0, 2]$，用节点 $0, 1, 2$ 作二次插值，写出插值余项 $R_2(x)$ 的表达式。（2 分）
(3) 对 $f(x) = 1/(1+x)$ 在 $[0, 2]$ 上用节点 $0, 1, 2$ 作分段线性插值，利用 $|f''(x)| <= 2$ 估计最大误差上界。（2 分）

#qhead(10, 8)[数值积分]
(1) 验证求积公式 $integral_(-1)^1 f(x) dif x approx 1/3 [f(-1) + 4 f(0) + f(1)]$ 的代数精度，并指出它是什么公式。（2 分）
(2) 对 $f(x) = x^2$ 在 $[0, 1]$ 上，计算复化梯形值 $T_1, T_2, T_4$ 与复化 Simpson 值 $S_1, S_2$（利用 $T_(2n) = 1/2 T_n + h/2 sum f("中点")$），并用 Romberg 外推说明 $S_2 = 1/3$。（5 分）
(3) 说明为什么 $n >= 8$ 的高阶 Newton–Cotes 公式一般不用于实际计算。（1 分）

#qhead(11, 8)[凸性与典型优化问题]
(1) 判断下列函数在 $RR^2$ 上是否为凸函数，并说明理由：
  (a) $f_1(x, y) = x^2 + y^4$#linebreak() (b) $f_2(x, y) = x y$。（2 分）
(2) 将 $min_(x in RR^n) ||A x - b||_1 + ||x||_infinity$ 转化为线性规划，写出变量与约束。（3 分）
(3) 写出下列 QCQP 的 SDP 松弛：
  $ min_(x in RR^n) x^T A_0 x + 2 b_0^T x quad "s.t." quad x^T A_1 x + 2 b_1^T x + c_1 <= 0, $
  并说明松弛变量与秩约束。（3 分）

#qhead(12, 8)[对偶、KKT 与梯度下降]
(1) 设 $A > 0$，求 $min_(x in RR^n) x^T A x + 2 b^T x$ s.t. $||x||_2^2 <= 1$ 的拉格朗日对偶问题（先求对偶函数 $g(lambda)$）。（3 分）
(2) 用 KKT 条件求 $min_x 1/2||x - y||_2^2$ s.t. $A x = b$（$A$ 满行秩）的最优解，并说明它是 $y$ 到仿射集 ${x | A x = b}$ 的正交投影。（3 分）
(3) 设 $f(x) = 1/2 x^T Q x$，$Q = op("diag")(2, 8)$，用梯度下降 $x_(k+1) = x_k - alpha nabla f(x_k)$ 取 $alpha = 1/L$（$L = 8$）。写出误差收缩因子 $q$，并估计从任意初值把 $f(x_k) - f^*$ 降到 $10^(-6)$ 倍以下所需迭代次数。（2 分）

= 模拟考卷 B

#block(fill: rgb("#F3F6FA"), stroke: (left: 3pt + navy), inset: 0.9em, radius: (right: 3pt))[
  #set par(first-line-indent: 0em)
  #text(size: 9.5pt)[考试时间 120 分钟，满分 100 分。要求同 A 卷。]
]

#qhead(1, 8)[填空（每空 2 分）]
#block(fill: rgb("#FAFBFD"), stroke: 0.4pt + rgb("#C9D3E0"), inset: 0.8em, radius: 2pt)[
  (1) $x = (2, -1, 2)^T$ 的 $||x||_1 = underline(#h(2em))$，$||x||_2 = underline(#h(2em))$，$||x||_infinity = underline(#h(2em))$。
  #linebreak()
  (2) $A = op("diag")(2, 5)$ 的 $||A||_1 = underline(#h(2em))$，$||A||_infinity = underline(#h(2em))$，$||A||_2 = underline(#h(2em))$。
  #linebreak()
  (3) 最小二乘残差 $r = b - A x$ 与 $op("range")(A)$ 的关系是 $underline(#h(4em))$#linebreak() 解集为 $underline(#h(4em))$。
  #linebreak()
  (4) SOR 迭代中 $omega = 1$ 时退化为 $underline(#h(3em))$ 迭代#linebreak() 若 $A$ 实对称正定且 $0 < omega < 2$，则 SOR $underline(#h(3em))$。
]

#qhead(2, 8)[范数与条件数]
设 $A = mat(3, 1; 1, 3)$。
(1) 求 $||A||_1$，$||A||_infinity$，$||A||_2$，$||A||_F$ 与 $kappa_2(A)$。
(2) 若 $A$ 的扰动满足 $(||delta A||_2)/(||A||_2) <= 10^(-4)$，估计解的相对误差 $(||delta x||_2)/(||x + delta x||_2)$ 上界。
(3) 证明对可逆矩阵 $A, B$，$||A^(-1) - B^(-1)|| <= ||A^(-1)|| ||B^(-1)|| ||A - B||$。

#qhead(3, 10)[直接法]
(1) 对 $A = mat(1, 2, 1; 2, 5, 3; 1, 3, 4)$ 作 Doolittle 分解 $A = L U$。（5 分）
(2) 设 $b = (1, 2, 3)^T$，用 (1) 的分解解 $A x = b$ 并验算。（2 分）
(3) 判断 $B = mat(9, 3, 3; 3, 5, 1; 3, 1, 2)$ 是否对称正定#linebreak() 若是，求 Cholesky 分解 $B = G G^T$。（3 分）

#qhead(4, 8)[迭代法]
设 $A = mat(3, -1; -1, 2)$。
(1) 写出 Jacobi 与 Gauss–Seidel 迭代矩阵，求各自谱半径，判断是否对任意初值收敛。（5 分）
(2) 对 SOR 迭代，$omega = 1.8$ 与 $omega = 2.2$ 分别是否收敛？说明理由。（3 分）

#qhead(5, 8)[共轭梯度法]
设 $A = mat(2, 1; 1, 2)$，$b = (2, 0)^T$，$x_0 = (0, 0)^T$。
(1) 计算 $r_0, p_0, alpha_0, x_1, r_1, beta_0, p_1$。（4 分）
(2) 计算 $alpha_1, x_2, r_2$，验证 $x_2$ 是精确解 $A x = b$。（3 分）
(3) 若 $A$ 只有 $l$ 个互不相同的特征值，CG 至多几步终止？为什么？（1 分）

#qhead(6, 10)[最小二乘与 QR]
(1) 用直线 $y = a + c t$ 拟合 $(1,1), (2,2), (3,4)$，求 $a, c$、残差 $r$ 与 $r^T r$，验证 $A^T r = 0$。（7 分）
(2) 设 $C = mat(1, 2; 2, 1; 2, -2)$。构造 Householder 变换使 $C$ 的 QR 分解为 $C = Q R$，写出 $Q, R$ 并验证 $Q^T Q = I$。（3 分）

#qhead(7, 8)[SVD 与伪逆]
设 $A = mat(0, 3; 0, 0; 4, 0)$，$b = (1, 2, 3)^T$。
(1) 求奇异值、左右单位奇异向量与紧致 SVD。（4 分）
(2) 求 $A^(dagger)$ 与 $x_min = A^(dagger) b$。（3 分）
(3) 求残差并验证其与 $op("range")(A)$ 正交。（1 分）

#qhead(8, 8)[非线性方程]
(1) 用二分法求 $f(x) = x^3 - x - 2 = 0$ 在 $[1, 2]$ 内的根，做 3 次二分，写出每次区间与近似根、误差上界。（3 分）
(2) 取 $g(x) = (x + 2)/(x + 1)$ 迭代求 $x^2 = 2$ 的正根，验证在 $[1, 2]$ 上全局收敛，求收敛阶#linebreak() 取 $x_0 = 1.5$ 计算 $x_1, x_2$。（3 分）
(3) 对 $f(x) = x^2 - 3$ 用牛顿法，取 $x_0 = 2$，计算 $x_1, x_2$，写出二阶收敛的渐近常数。（2 分）

#qhead(9, 8)[插值与误差]
(1) 已知 $f(0)=0, f(1)=2, f(2)=6$，作差商表并求 $N_2(x)$ 与 $f(1.5)$ 的近似值。（4 分）
(2) 设 $f(x) = ln(1+x)$，节点 $0, 1/2, 1$。写出二次插值余项，并估计 $x = 3/4$ 处的误差上界。（2 分）
(3) 对 $f(x) = ln(1+x)$ 在 $[0, 1]$ 上取节点 $0, 1/2, 1$ 作分段线性插值，用 $max |f''| = 1$ 估计最大误差上界。（2 分）

#qhead(10, 8)[数值积分]
(1) 验证两点 Gauss 公式 $integral_(-1)^1 f(x) dif x approx f(-1/sqrt(3)) + f(1/sqrt(3))$ 的代数精度。（2 分）
(2) 对 $f(x) = x^3$ 在 $[0, 2]$ 上，计算 $T_1, T_2, T_4$、$S_1, S_2$，验证 Simpson 公式对三次多项式精确。（5 分）
(3) 说明 Newton–Cotes 公式系数出现负数的后果（与稳定性关系）。（1 分）

#qhead(11, 8)[凸性与典型优化问题]
(1) 判断 $f_1(x, y) = x^2 - x y + 2 y^2$ 与 $f_2(x, y) = x y$ 在 $RR^2$ 上是否凸，说明理由。（2 分）
(2) 将 $min_(x in RR^n) ||x||_1 + ||x||_infinity$ s.t. $A x = b$ 转化为线性规划。（3 分）
(3) 写出 $min_x lambda_max(A_0 + sum_(i=1)^n x_i A_i)$ 的半定规划形式，并说明等价性依据。（3 分）

#qhead(12, 8)[对偶、KKT 与梯度下降]
(1) 求 $min_(x in RR^n) ||A x - b||_1$ 的拉格朗日对偶问题。（3 分）
(2) 用 KKT 条件求 $min_x 1/2||x - y||_2^2$ s.t. $bold(1)^T x = b$（$x in RR^n$）的最优解。（3 分）
(3) 设 $f(x) = 1/2 x^T Q x$，$Q = op("diag")(1, 9)$，步长 $alpha = 1/L$（$L = 9$）。求误差收缩因子，并估计 $f(x_k) - f^* <= 10^(-3)(f(x_0) - f^*)$ 所需迭代次数。（2 分）

= 模拟考卷 A 详解

#answer[#strong[第 1 题（8 分）]]
(1) $||x||_1 = 0+3+4 = 7$#linebreak() $||x||_2 = sqrt(0+9+16) = 5$#linebreak() $||x||_infinity = 4$。
#linebreak()
(2) 对角矩阵的算子范数等于对角元绝对值的最大值：$||A||_2 = 4$#linebreak() $||A||_F = sqrt(9+16) = 5$#linebreak() $A^(-1) = op("diag")(1/3, 1/4)$，$||A^(-1)||_2 = 1/3$，$kappa_2 = 4/(1/3) = 4/3$。
#linebreak()
(3) $A^T A x = A^T b$#linebreak() $A^T r = 0$（即 $r perp op("range")(A)$）。
#linebreak()
(4) $0 < omega < 2$#linebreak() $0 < omega < 2$ 时 SOR 收敛。

#answer[#strong[第 2 题（8 分）]]
(1) 列和均为 $3$，行和均为 $3$，故 $||A||_1 = ||A||_infinity = 3$。
$A^T A = A^2 = mat(5, -4; -4, 5)$，特征值 $1, 9$（对应特征向量 $(1,1)^T, (1,-1)^T$），故 $||A||_2 = sqrt(9) = 3$。
$||A||_F = sqrt(4 + 1 + 1 + 4) = sqrt(10)$。
$kappa_2(A) = sigma_max/sigma_min = 3/1 = 3$（$A$ 对称正定，奇异值为特征值 $3, 1$）。
#linebreak()
(2) 由 $b$ 扰动界，$(||delta x||_2)/(||x||_2) <= kappa_2(A) (||delta b||_2)/(||b||_2) <= 3 times 10^(-3)$。
#linebreak()
(3) 由算子范数相容性，$1 = ||I|| = ||A A^(-1)|| <= ||A|| ||A^(-1)||$，故 $||A^(-1)|| >= 1/(||A||)$。

#answer[#strong[第 3 题（10 分）]]
(1) 第 1 行 $u_(1 j) = a_(1 j) = (2, 1, 1)$#linebreak() 第 1 列 $l_(2 1) = 4/2 = 2$，$l_(3 1) = 2/2 = 1$。
#linebreak()
$u_(2 2) = 3 - 2(1) = 1$，$u_(2 3) = 3 - 2(1) = 1$#linebreak() $l_(3 2) = (3 - 1(1))/1 = 2$。
#linebreak()
$u_(3 3) = 5 - 1(1) - 2(1) = 2$。故
$ L = mat(1,0,0; 2,1,0; 1,2,1), quad U = mat(2,1,1; 0,1,1; 0,0,2). $
(2) $L y = b$：$y_1 = 1$#linebreak() $2 y_1 + y_2 = 2 => y_2 = 0$#linebreak() $y_1 + 2 y_2 + y_3 = 3 => y_3 = 2$。
$U x = y$：$2 x_3 = 2 => x_3 = 1$#linebreak() $x_2 + x_3 = 0 => x_2 = -1$#linebreak() $2 x_1 + x_2 + x_3 = 1 => 2 x_1 = 1 => x_1 = 1/2$。
故 $x = (1/2, -1, 1)^T$。验算 $A x = (1 - 1 + 1, 2 - 3 + 3, 1 - 3 + 5)^T = (1, 2, 3)^T = b$。
#linebreak()
(3) $B$ 对称#linebreak() 顺序主子式 $Delta_1 = 4 > 0$，$Delta_2 = 20 - 4 = 16 > 0$，$det B = 4(30 - 16) - 2(12 - 16) + 4(8 - 20) = 56 + 8 - 48 = 16 > 0$，故 SPD。
Cholesky：$g_11 = 2$，$g_21 = 1$，$g_31 = 2$#linebreak() $g_22 = sqrt(5 - 1) = 2$#linebreak() $g_32 = (4 - 2*1)/2 = 1$#linebreak() $g_33 = sqrt(6 - 4 - 1) = 1$。
$ G = mat(2,0,0; 1,2,0; 2,1,1), quad G G^T = B. $

#answer[#strong[第 4 题（8 分）]]
(1) $D = 4 I$，$L + U = mat(0,-1,0; -1,0,-1; 0,-1,0)$，
$ B_J = 1/4 mat(0,1,0; 1,0,1; 0,1,0), quad ||B_J||_infinity = max(1/4, 1/2, 1/4) = 1/2 < 1, $ 故 Jacobi 收敛。
#linebreak()
(2) 解 $(D+L) B_(G S) = -U$。$D+L = mat(4,0,0; -1,4,0; 0,-1,4)$，$-U = mat(0,1,0; 0,0,1; 0,0,0)$。逐列前代：
$ B_(G S) = mat(0, 1/4, 0; 0, 1/16, 1/4; 0, 1/64, 1/16). $
$A$ 实对称正定（顺序主子式 $4 > 0, 15 > 0, det = 4(15)-4=56>0$），且 $omega = 1 in (0, 2)$，故 GS 收敛。
#linebreak()
(3) $A$ 实对称正定且 $0 < omega < 2$：$omega = 1.5$ 时 SOR 收敛。$omega = 2.5$ 不满足必要条件 $0 < omega < 2$，SOR 发散（不可能收敛）。

#answer[#strong[第 5 题（8 分）]]
(1) $r_0 = b = (1,2)^T = p_0$。$r_0^T r_0 = 5$，$A p_0 = (6, 7)^T$，$p_0^T A p_0 = 1*6 + 2*7 = 20$，
$ alpha_0 = 5/20 = 1/4, quad x_1 = (1/4, 1/2)^T. $
$ r_1 = r_0 - alpha_0 A p_0 = (1,2)^T - 1/4(6,7)^T = (-1/2, 1/4)^T. $
$r_1^T r_1 = 1/4 + 1/16 = 5/16$，$beta_0 = (5/16)/5 = 1/16$，
$ p_1 = r_1 + beta_0 p_0 = (-1/2, 1/4)^T + 1/16(1,2)^T = (-7/16, 3/8)^T. $
#linebreak()
(2) $A p_1 = (4(-7/16) + 3/8, -7/16 + 3(3/8))^T = (-11/8, 11/16)^T$。
$p_1^T A p_1 = (-7/16)(-11/8) + (3/8)(11/16) = 77/128 + 33/128 = 110/128 = 55/64$。
$alpha_1 = (r_1^T r_1)/(p_1^T A p_1) = (5/16)/(55/64) = 4/11$。
$ x_2 = x_1 + alpha_1 p_1 = (1/4, 1/2) + 4/11(-7/16, 3/8) = (1/11, 7/11)^T. $
$ r_2 = r_1 - alpha_1 A p_1 = (-1/2, 1/4) - 4/11(-11/8, 11/16) = (-1/2 + 1/2, 1/4 - 1/4) = 0. $
$A x_2 = 1/11(4*1+7, 1+21) = 1/11(11,22) = (1,2)^T = b$。
#linebreak()
(3) CG 每步产生新的非零 A-共轭方向，它们线性无关，至多 $n$ 个#linebreak() 产生 $n$ 个时构成 $RR^n$ 的 A-共轭基，共轭方向法保证 $x_n = x^*$。

#answer[#strong[第 6 题（10 分）]]
(1) $A = mat(1,1; 1,2; 1,3)$，$b = (2,3,5)^T$。
$ A^T A = mat(3, 6; 6, 14), quad A^T b = (2+3+5, 2+6+15)^T = (10, 23)^T. $
解 $mat(3,6; 6,14) vec(a,c) = vec(10,23)$：$det = 42 - 36 = 6$，
$ a = (14*10 - 6*23)/6 = (140 - 138)/6 = 1/3, quad c = (-6*10 + 3*23)/6 = (-60 + 69)/6 = 3/2. $
拟合直线 $y = 1/3 + 3/2 t$。
$A x = (1/3+3/2, 1/3+3, 1/3+9/2)^T = (11/6, 10/3, 29/6)^T$，$r = b - A x = (2 - 11/6, 3 - 10/3, 5 - 29/6)^T = (1/6, -1/3, 1/6)^T$。
$r^T r = 1/36 + 1/9 + 1/36 = 6/36 = 1/6$。$A^T r = (1/6 - 1/3 + 1/6, 1/6 - 2/3 + 1/2)^T = (0,0)^T$。
#linebreak()
(2) 第一列 $a = (1,2,2)^T$，$||a|| = 3$，取 $alpha = -3$，$v = a + 3 e_1 = (4,2,2)^T$，$H_1 = I - 2 v v^T/(v^T v) = mat(-1/3, -2/3, -2/3; -2/3, 2/3, -1/3; -2/3, -1/3, 2/3)$，$H_1 a = (-3,0,0)^T$。
计算第二列 $c_2 = (2,1,-2)^T$：$v^T c_2 = 8 + 2 - 4 = 6$，$H_1 c_2 = c_2 - 2 v (6/24) = c_2 - 1/2 v = (0,0,-3)^T$。
故 $H_1 C = mat(-3,0; 0,0; 0,-3)$。对尾部 $(0,-3)^T$ 再取 $H_2' = mat(0,1;1,0)$（交换后两行），$H_2 = mat(1,0,0;0,0,1;0,1,0)$，则
$ H_2 H_1 C = mat(-3,0; 0,-3; 0,0) = mat(R; 0), quad R = mat(-3,0; 0,-3). $
$ Q = H_1 H_2 = mat(-1/3, -2/3, -2/3; -2/3, -1/3, 2/3; -2/3, 2/3, -1/3)$。验证 $Q^T Q = I$，$Q R = C$（$Q$ 各列乘 $-3$ 得 $C$ 的列：$C$ 第 1 列 $= -3 q_1$，第 2 列 $= -3 q_2$）。

#answer[#strong[第 7 题（8 分）]]
(1) $A^T A = mat(36,0; 0,64)$，特征值 $64, 36$，奇异值 $sigma_1 = 8, sigma_2 = 6$（降序）。
$sigma_1 = 8$：$v_1 = (0,1)^T$，$u_1 = A v_1/8 = (0,0,1)^T$#linebreak() 
$sigma_2 = 6$：$v_2 = (1,0)^T$，$u_2 = A v_2/6 = (1,0,0)^T$。
紧致 SVD：$A = U_r Sigma_r V_r^T$，其中 $U_r = mat(0,1; 0,0; 1,0)$，$Sigma_r = op("diag")(8,6)$，$V_r = mat(0,1; 1,0)$（按 $sigma_1, sigma_2$ 排列）。
#linebreak()
(2) $A^(dagger) = V_r Sigma_r^(-1) U_r^T$，其中 $V_r = [v_1, v_2] = mat(0,1; 1,0)$，$U_r = [u_1,u_2] = mat(0,1; 0,0; 1,0)$，$Sigma_r^(-1) = op("diag")(1/8, 1/6)$。
$ A^(dagger) = mat(0,1; 1,0) mat(1/8, 0; 0, 1/6) mat(0,0,1; 1,0,0) = mat(1/6, 0, 0; 0, 0, 1/8). $
$ x_min = A^(dagger) b = (1/6*1, 1/8*3)^T = (1/6, 3/8)^T. $
#linebreak()
(3) $A x_min = (6*(1/6), 0, 8*(3/8))^T = (1, 0, 3)^T$，$r = (0, 2, 0)^T$。
$op("range")(A) = op("span"){(1,0,0)^T, (0,0,1)^T}$，$r$ 与两者点积均为 0，故 $r perp op("range")(A)$。

#answer[#strong[第 8 题（8 分）]]
(1) $f(2) = 8 - 4 - 5 = -1 < 0$，$f(3) = 27 - 6 - 5 = 16 > 0$。
第 1 次中点 $2.5$：$f(2.5) = 15.625 - 5 - 5 = 5.625 > 0$，区间 $[2, 2.5]$#linebreak() 
第 2 次中点 $2.25$：$f(2.25) = 11.390625 - 4.5 - 5 = 1.890625 > 0$，区间 $[2, 2.25]$#linebreak() 
第 3 次中点 $2.125$：$f(2.125) = 9.595703 - 4.25 - 5 = 0.345703 > 0$，区间 $[2, 2.125]$。
取中点 $x_3 = 2.0625$，误差上界 $(2.125 - 2)/2 = 1/16 = 0.0625$。
#linebreak()
(2) $g(x) = (x^2+4)/5$。$x in [1,2]$ 时 $g(x) in [1, 8/5] subset [1,2]$#linebreak() $g'(x) = 2x/5$，在 $[1,2]$ 上 $|g'| <= 4/5 < 1$，故全局收敛。根 $x^* = 1$（另一根 4 在区间外）#linebreak() $g'(1) = 2/5 != 0$，故为 1 阶收敛，常数 $2/5$。
$x_1 = (1.5^2 + 4)/5 = (2.25+4)/5 = 1.25$#linebreak() $x_2 = (1.5625+4)/5 = 1.1125$。
#linebreak()
(3) $x_(k+1) = x_k - (x_k^2 - 2)/(2 x_k) = 1/2(x_k + 2/x_k)$。
$x_1 = 1/2(2 + 1) = 3/2$#linebreak() $x_2 = 1/2(3/2 + 4/3) = 1/2(17/6) = 17/12$。
局部二阶收敛，常数 $|f''(sqrt(2))|/(2|f'(sqrt(2))|) = 2/(2*(2 sqrt(2))) = 1/(2 sqrt(2)) = sqrt(2)/4$。

#answer[#strong[第 9 题（8 分）]]
(1) 差商：$f[0,1] = 1$，$f[1,2] = 3$，$f[0,1,2] = (3-1)/(2-0) = 1$。
$ N_2(x) = 1 + 1*(x - 0) + 1*(x - 0)(x - 1) = x^2 + 1. $
$N_2(1.5) = 3.25$（若 $f(x) = x^2+1$，这是精确值）。
#linebreak()
(2) $R_2(x) = (f'''(xi))/(3!) x(x-1)(x-2)$，$xi in (0, 2)$，$x in (0, 2)$。
#linebreak()
(3) $f''(x) = 2/(1+x)^3$，$max_(0 <= x <= 2) |f''| = 2$#linebreak() 节点等距 $h = 1$，故
$ max |f - I_h| <= (M_2 h^2)/8 = (2*1^2)/8 = 1/4. $
（更精确地分两段，每段长 1，故 $h=1$。）

#answer[#strong[第 10 题（8 分）]]
(1) 公式关于 $[-1,1]$ 对称，系数和 $1/3+4/3+1/3 = 2$（对 $f=1$ 精确）#linebreak() $f=x$ 两边 0#linebreak() $f=x^2$ 左边 $2/3$，右边 $(1/3)(1+0+1) = 2/3$#linebreak() $f=x^3$ 两边 0（精确）#linebreak() $f=x^4$ 左边 $2/5$，右边 $(1/3)(1+0+1) = 2/3 != 2/5$。故代数精度为 3#linebreak() 这是 Simpson 公式（$n=2$）。
#linebreak()
(2) 精确值 $integral_0^1 x^2 dif x = 1/3$。
$T_1 = (1)/(2)[0 + 1] = 1/2$。
$T_2 = (1/2)/(2)[0 + 2(1/4) + 1] = 1/4 * 3/2 = 3/8$。
$T_4 = 1/2 T_2 + (h)/(2) sum_("中点") f$，旧 $h = 1/2$，中点为 $1/4, 3/4$，函数值 $1/16, 9/16$：
$ T_4 = 3/16 + 1/4(10/16) = 3/16 + 5/32 = 11/32. $
$S_1 = (4 T_2 - T_1)/3 = (4*3/8 - 1/2)/3 = (3/2 - 1/2)/3 = 1/3$。
$S_2 = (4 T_4 - T_2)/3 = (4*11/32 - 3/8)/3 = (11/8 - 3/8)/3 = 1/3$。
故 $S_2 = 1/3$（正等于精确值）。
#linebreak()
(3) 高阶 NC 系数出现负数，导致不稳定：函数值的小扰动会被放大（$|sum A_i delta_i|$ 不受 $b-a$ 控制）#linebreak() 且高阶等距插值有 Runge 现象，收敛性无保证。故 $n>=8$ 不用于实际计算。

#answer[#strong[第 11 题（8 分）]]
(1) (a) $nabla^2 f_1 = op("diag")(2, 12 y^2) >= 0$ 对任意 $(x,y)$，故 $f_1$ 凸（实际上 $y^4$ 严格凸，$x^2+y^4$ 严格凸）。
(b) $nabla^2 f_2 = mat(0,1;1,0)$，特征值 $1, -1$，不定，故 $f_2$ 不凸（沿 $y=x$ 为 $x^2$ 凸，但沿 $y=-x$ 为 $-x^2$ 凹）。
#linebreak()
(2) 引入 $u in RR^m$ 满足 $u_i >= |(A x - b)_i|$，$t >= 0$ 满足 $-t <= x_i <= t$（即 $||x||_infinity <= t$）：
$ min_(x,u,t) bold(1)^T u + t quad "s.t." quad -u <= A x - b <= u, quad -t bold(1) <= x <= t bold(1), quad u >= 0, quad t >= 0. $
目标与约束均线性，是 LP#linebreak() $x$ 自由（也可拆 $x = x^+ - x^-$）。
#linebreak()
(3) 令 $X = x x^T$，$tilde(X) = mat(X, x; x^T, 1)$，$tilde(A)_i = mat(A_i, b_i; b_i^T, c_i)$（$i=0,1$）。松弛 $tilde(X) >= 0$（等价于 $X >= x x^T$）并保留 $tilde(X)_(n+1,n+1) = 1$：
$ min chevron.l tilde(A)_0, tilde(X) chevron.r quad "s.t." quad chevron.l tilde(A)_1, tilde(X) chevron.r <= 0, quad tilde(X) >= 0, quad tilde(X)_(n+1,n+1) = 1. $
原问题中 $tilde(X)$ 秩为 1#linebreak() 去掉秩 1 约束 / 换成半正定约束即 SDP 松弛，最优值是原问题下界。

#answer[#strong[第 12 题（8 分）]]
(1) $L(x, lambda) = x^T A x + 2 b^T x + lambda(x^T x - 1) = x^T(A + lambda I) x + 2 b^T x - lambda$，$lambda >= 0$。
因 $A > 0, lambda >= 0$，$A + lambda I > 0$#linebreak() 令 $nabla_x L = 2(A + lambda I) x + 2 b = 0$，得 $x(lambda) = -(A + lambda I)^(-1) b$。
代入得
$ g(lambda) = -b^T(A + lambda I)^(-1) b - lambda. $
故对偶问题
$ max_(lambda >= 0) [-b^T(A + lambda I)^(-1) b - lambda]. $
（原问题凸，$x=0$ 严格可行，Slater 条件成立，强对偶。）
#linebreak()
(2) $L(x, nu) = 1/2||x - y||_2^2 + nu^T(A x - b)$。
KKT：$x - y + A^T nu = 0$，$A x = b$。
由第一式 $x = y - A^T nu$，代入第二式 $A y - A A^T nu = b$，因 $A$ 满行秩，$A A^T$ 可逆，$nu = (A A^T)^(-1)(A y - b)$，故
$ x^* = y - A^T(A A^T)^(-1)(A y - b). $
KKT 是凸问题（约束仿射，Slater 成立）的充要条件，且该式为 $y$ 到仿射集 ${x|A x=b}$ 的正交投影。
#linebreak()
(3) $Q = op("diag")(2, 8)$，$m = 2$，$L = 8$，$kappa = L/m = 4$，固定步长 $alpha = 1/L = 1/8$：
$ q = 1 - m alpha = 1 - 2/8 = 3/4. $
$Delta_k <= (3/4)^k Delta_0$，要求 $(3/4)^k <= 10^(-6)$：
$ k >= (ln 10^(-6))/(ln(3/4)) = (6 ln 10)/(ln(4/3)) approx 13.8155/0.28768 approx 48.0, $ 故约 49 次。

= 模拟考卷 B 详解

#answer[#strong[第 1 题（8 分）]]
(1) $||x||_1 = 2+1+2 = 5$#linebreak() $||x||_2 = sqrt(4+1+4) = 3$#linebreak() $||x||_infinity = 2$。
#linebreak()
(2) 对角矩阵：$||A||_1 = ||A||_infinity = ||A||_2 = 5$#linebreak() $||A||_F = sqrt(4+25) = sqrt(29)$。
#linebreak()
(3) $r perp op("range")(A)$（即 $A^T r = 0$）#linebreak() 解集 $x_0 + ker A$（$x_0$ 为任一最小二乘解）。
#linebreak()
(4) Gauss–Seidel#linebreak() 收敛。

#answer[#strong[第 2 题（8 分）]]
(1) 列和 $4, 4$，行和 $4, 4$，$||A||_1 = ||A||_infinity = 4$。$A$ 特征值 $4, 2$（特征向量 $(1,1)^T,(1,-1)^T$），对称正定，故 $||A||_2 = 4$#linebreak() $||A||_F = sqrt(9+1+1+9) = sqrt(20) = 2 sqrt(5)$#linebreak() $kappa_2 = 4/2 = 2$。
#linebreak()
(2) $(||delta x||_2)/(||x + delta x||_2) <= kappa_2(A) (||delta A||_2)/(||A||_2) <= 2 times 10^(-4)$。
#linebreak()
(3) 恒等式 $A^(-1) - B^(-1) = A^(-1)(B - A) B^(-1)$#linebreak() 取范数并用相容性：
$ ||A^(-1) - B^(-1)|| <= ||A^(-1)|| ||B - A|| ||B^(-1)|| = ||A^(-1)|| ||B^(-1)|| ||A - B||. $

#answer[#strong[第 3 题（10 分）]]
(1) $u_1j = (1,2,1)$#linebreak() $l_21 = 2, l_31 = 1$#linebreak() $u_22 = 5 - 4 = 1$，$u_23 = 3 - 2 = 1$#linebreak() $l_32 = (3 - 1*2)/1 = 1$#linebreak() $u_33 = 4 - 1*1 - 1*1 = 2$。
$ L = mat(1,0,0; 2,1,0; 1,1,1), quad U = mat(1,2,1; 0,1,1; 0,0,2). $
(2) $L y = (1,2,3)^T$：$y_1=1$，$2+y_2=2 => y_2=0$，$1+0+y_3=3 => y_3=2$。
$U x = y$：$2x_3=2 => x_3=1$，$x_2+1=0 => x_2=-1$，$x_1+2(-1)+1=1 => x_1=2$。
$x = (2,-1,1)^T$，$A x = (2-2+1, 4-5+3, 2-3+4)^T = (1,2,3)^T$。
#linebreak()
(3) $B$ 对称，$Delta_1 = 9 > 0$，$Delta_2 = 45 - 9 = 36 > 0$，$det B = 9(10-1) - 3(6-3) + 3(3-15) = 81 - 9 - 36 = 36 > 0$，故 SPD。
$g_11 = 3$，$g_21 = 1$，$g_31 = 1$#linebreak() $g_22 = sqrt(5-1) = 2$#linebreak() $g_32 = (1 - 1*1)/2 = 0$#linebreak() $g_33 = sqrt(2 - 1 - 0) = 1$。
$ G = mat(3,0,0; 1,2,0; 1,0,1). $

#answer[#strong[第 4 题（8 分）]]
(1) $B_J = mat(0,1/3; 1/2,0)$，特征方程 $lambda^2 = 1/6$，$rho(B_J) = 1/sqrt(6) approx 0.408 < 1$，Jacobi 收敛。
$B_(G S) = -(D+L)^(-1) U$：$D+L = mat(3,0; -1,2)$，$(D+L)^(-1) = mat(1/3,0; 1/6,1/2)$，$U = mat(0,-1; 0,0)$，
$ B_(G S) = mat(0, 1/3; 0, 1/6), quad rho(B_(G S)) = 1/6 < 1, $ GS 收敛。
#linebreak()
(2) $A$ 对称，$Delta_1 = 3 > 0$，$det A = 6 - 1 = 5 > 0$，故 SPD。
$omega = 1.8 in (0, 2)$：SOR 收敛。
$omega = 2.2 > 2$：不满足 SOR 收敛的必要条件 $0 < omega < 2$，故 SOR 不收敛。

#answer[#strong[第 5 题（8 分）]]
(1) $r_0 = p_0 = (2,0)^T$#linebreak() $A p_0 = (4,2)^T$#linebreak() $r_0^T r_0 = 4$，$p_0^T A p_0 = 8$，$alpha_0 = 1/2$#linebreak() 
$x_1 = (1,0)^T$#linebreak() $r_1 = (2,0)^T - 1/2(4,2)^T = (0,-1)^T$#linebreak() $r_1^T r_1 = 1$，$beta_0 = 1/4$#linebreak() 
$p_1 = (0,-1)^T + 1/4(2,0)^T = (1/2, -1)^T$。
#linebreak()
(2) $A p_1 = (2*1/2 - 1, 1/2 - 2)^T = (0, -3/2)^T$#linebreak() $p_1^T A p_1 = (1/2)(0) + (-1)(-3/2) = 3/2$#linebreak() 
$alpha_1 = 1/(3/2) = 2/3$#linebreak() $x_2 = (1,0)^T + 2/3(1/2,-1)^T = (4/3, -2/3)^T$#linebreak() 
$r_2 = r_1 - alpha_1 A p_1 = (0,-1)^T - 2/3(0,-3/2)^T = (0,0)^T$。
$A x_2 = (8/3 - 2/3, 4/3 - 4/3)^T = (2,0)^T = b$，故 $x_2$ 为精确解。
#linebreak()
(3) 至多 $l$ 步。构造 $q(lambda) = product_(i=1)^l (1 - lambda/lambda_i)$（$lambda_i$ 为互异特征值），$q(0)=1$ 且 $q(A)=0$#linebreak() CG 的多项式最优性给 $||x_l - x^*||_A <= ||q(A)(x_0-x^*)||_A = 0$。

#answer[#strong[第 6 题（10 分）]]
(1) $A = mat(1,1; 1,2; 1,3)$，$b = (1,2,4)^T$。$A^T A = mat(3,6; 6,14)$，$A^T b = (7, 17)^T$。
$det = 6$：$a = (14*7 - 6*17)/6 = (98 - 102)/6 = -2/3$#linebreak() $c = (-6*7 + 3*17)/6 = (-42 + 51)/6 = 3/2$。
$A x = (-2/3+3/2, -2/3+3, -2/3+9/2)^T = (5/6, 7/3, 23/6)^T$#linebreak() $r = b - A x = (1/6, -1/3, 1/6)^T$#linebreak() 
$r^T r = 1/6$#linebreak() $A^T r = (1/6-1/3+1/6, 1/6-2/3+1/2)^T = (0,0)^T$。
#linebreak()
(2) 第一列 $a = (1,2,2)^T$，同 A 卷第 6(2) 得 $H_1 C = mat(-3,0; 0,0; 0,-3)$，再取 $H_2 = mat(1,0,0; 0,0,1; 0,1,0)$，
$ R = H_2 H_1 C = mat(-3,0; 0,-3; 0,0), quad Q = H_1 H_2 = mat(-1/3,-2/3,-2/3; -2/3,-1/3,2/3; -2/3,2/3,-1/3). $
$Q^T Q = I_3$，$Q R = C$（逐列验证：$C$ 两列分别是 $-3 q_1, -3 q_2$）。

#answer[#strong[第 7 题（8 分）]]
(1) $A^T A = mat(16,0; 0,9)$，奇异值 $sigma_1 = 4, sigma_2 = 3$。
$sigma_1=4$：$v_1=(1,0)^T$，$u_1 = A v_1/4 = (0,0,1)^T$#linebreak() 
$sigma_2=3$：$v_2=(0,1)^T$，$u_2 = A v_2/3 = (1,0,0)^T$。
紧致 SVD：$A = mat(0,1; 0,0; 1,0) mat(4,0; 0,3) mat(1,0; 0,1)$。
#linebreak()
(2) $A^(dagger) = V_r Sigma_r^(-1) U_r^T$：$V_r = I_2$，$U_r = [u_1,u_2] = mat(0,1; 0,0; 1,0)$，
$ A^(dagger) = mat(1/4,0; 0,1/3) mat(0,0,1; 1,0,0) = mat(0,0,1/4; 1/3,0,0). $
$ x_min = A^(dagger) b = (1/4*3, 1/3*1)^T = (3/4, 1/3)^T. $
#linebreak()
(3) $A x_min = (0*3/4 + 3*1/3, 0, 4*3/4)^T = (1,0,3)^T$，$r = b - A x_min = (0,2,0)^T$。
$op("range")(A) = op("span"){(0,0,1)^T, (1,0,0)^T}$，$r$ 与两者正交。

#answer[#strong[第 8 题（8 分）]]
(1) $f(1) = 1-1-2 = -2 < 0$，$f(2) = 8-2-2 = 4 > 0$。
第 1 次中点 $1.5$：$f(1.5) = 3.375 - 1.5 - 2 = -0.125 < 0$，区间 $[1.5, 2]$#linebreak() 
第 2 次中点 $1.75$：$f(1.75) = 5.359375 - 3.75 = 1.609375 > 0$，区间 $[1.5, 1.75]$#linebreak() 
第 3 次中点 $1.625$：$f(1.625) = 4.291016 - 3.625 = 0.666016 > 0$，区间 $[1.5, 1.625]$。
近似根取中点 $1.5625$，误差上界 $(1.625-1.5)/2 = 1/16 = 0.0625$。
#linebreak()
(2) $g(x) = (x+2)/(x+1)$。$x in [1,2]$ 时 $g'(x) = -1/(x+1)^2$，$|g'(x)| <= 1/4 < 1$，且 $g([1,2]) = [4/3, 3/2] subset [1,2]$，故全局收敛到 $x^* = sqrt(2)$（另一根 $1 - sqrt(2) < 0$）。
$g'(sqrt(2)) = -1/(sqrt(2)+1)^2 != 0$，故为 1 阶收敛，常数 $1/(sqrt(2)+1)^2 = (sqrt(2)-1)^2 = 3 - 2 sqrt(2)$。
$x_1 = (1.5+2)/(1.5+1) = 3.5/2.5 = 1.4$#linebreak() $x_2 = (1.4+2)/(1.4+1) = 3.4/2.4 = 17/12 approx 1.4167$。
#linebreak()
(3) $x_(k+1) = 1/2(x_k + 3/x_k)$#linebreak() $x_1 = 1/2(2 + 3/2) = 7/4$#linebreak() $x_2 = 1/2(7/4 + 12/7) = 1/2(49/28 + 48/28) = 97/56$。
常数 $|f''(sqrt(3))|/(2|f'(sqrt(3))|) = 2/(2*2 sqrt(3)) = 1/(2 sqrt(3)) = sqrt(3)/6$。

#answer[#strong[第 9 题（8 分）]]
(1) 差商：$f[0,1]=2$，$f[1,2]=4$，$f[0,1,2]=(4-2)/2=1$。
$ N_2(x) = 0 + 2x + 1*x(x-1) = x^2 + x, quad N_2(1.5) = 2.25 + 1.5 = 3.75. $
#linebreak()
(2) $R_2(x) = (f'''(xi))/(3!) (x - 0)(x - 1/2)(x - 1)$，$xi in (0, 1)$，$f'''(x) = 2/(1+x)^3$，$max_(0 <= x <= 1) |f'''| = 2$。
在 $x = 3/4$：$|x(x-1/2)(x-1)| = (3/4)(1/4)(1/4) = 3/64$，故
$ |R_2(3/4)| <= (2)/(6) * (3)/(64) = (1)/(64). $
#linebreak()
(3) $h = 1/2$，$M_2 = max_(0 <= x <= 1) |f''| = 1$，
$ max |f - I_h| <= (M_2 h^2)/8 = (1*(1/2)^2)/8 = (1)/(32). $

#answer[#strong[第 10 题（8 分）]]
(1) 对称区间，节点 $plus.minus 1/sqrt(3)$。
$f=1$：左边 2，右边 $1+1=2$#linebreak() 
$f=x$：都为 0#linebreak() 
$f=x^2$：左边 $2/3$，右边 $2*(1/3) = 2/3$#linebreak() 
$f=x^3$：都为 0#linebreak() 
$f=x^4$：左边 $2/5$，右边 $2*(1/9) = 2/9 != 2/5$。
故代数精度为 3。
#linebreak()
(2) $integral_0^2 x^3 dif x = 4$。
$T_1 = (2/2)[f(0)+f(2)] = 8$#linebreak() 
$T_2 = (1/2)[0 + 2 f(1) + f(2)] = 1/2[2 + 8] = 5$#linebreak() 
$T_4 = 1/2 T_2 + (h)/(2) sum_("中点") f$，旧 $h=1$，中点 $1/2, 3/2$，值 $1/8, 27/8$，和 $= 28/8 = 7/2$：
$T_4 = 5/2 + 1/2 * 7/2 = 5/2 + 7/4 = 17/4 = 4.25$。
单区间 Simpson：$S_1 = (2/6)[f(0) + 4 f(1) + f(2)] = 1/3[0 + 4 + 8] = 4$。
$S_2 = (4 T_4 - T_2)/3 = (17 - 5)/3 = 4$。两者均等于精确值 4，验证 Simpson 对三次多项式精确。
#linebreak()
(3) 系数出现负数时，公式不稳定：设 $f_i$ 有误差 $delta_i$，则误差放大为 $|sum A_i delta_i| <= (sum |A_i|) max |delta_i|$，当 $sum |A_i| > b-a$ 时不受输入误差控制#linebreak() 甚至可能 $sum |A_i|$ 随 $n$ 指数增长。

#answer[#strong[第 11 题（8 分）]]
(1) $f_1$：$nabla^2 f_1 = mat(2, -1; -1, 4)$，顺序主子式 $2 > 0$，$det = 8 - 1 = 7 > 0$，正定，故 $f_1$ 严格凸。
$f_2$：$nabla^2 f_2 = mat(0,1;1,0)$ 特征值 $1, -1$，不定，不凸。
#linebreak()
(2) 引入 $u in RR^n$ 满足 $u_i >= |x_i|$（$-u <= x <= u$，$u >= 0$），$t >= 0$ 满足 $x_i <= t$ 且 $-x_i <= t$（即 $-t bold(1) <= x <= t bold(1)$）：
$ min_(x,u,t) bold(1)^T u + t quad "s.t." quad A x = b, quad -u <= x <= u, quad -t bold(1) <= x <= t bold(1), quad u >= 0, quad t >= 0. $
注意 $x$ 自由#linebreak() 目标与约束均线性，是 LP。
#linebreak()
(3) $lambda_max(A(x)) <= t <==> t I - (A_0 + sum_i x_i A_i) >= 0$，故等价 SDP：
$ min_(x, t) t quad "s.t." quad t I - sum_(i=1)^n x_i A_i >= A_0. $
对偶形式为 $max chevron.l A_0, Y chevron.r$ s.t. $chevron.l A_i, Y chevron.r = 0$，$chevron.l I, Y chevron.r = 1$，$Y >= 0$。

#answer[#strong[第 12 题（8 分）]]
(1) 引入 $z = b - A x$，原问题等价于 $min ||z||_1$ s.t. $A x + z = b$。乘子 $lambda in RR^m$：
$ L(x, z, lambda) = ||z||_1 + lambda^T(b - A x - z). $
对 $x$：$inf_x -(A^T lambda)^T x = 0$ 若 $A^T lambda = 0$，否则 $-infinity$#linebreak() 
对 $z$：$inf_z (||z||_1 - lambda^T z) = 0$ 若 $||lambda||_infinity <= 1$，否则 $-infinity$。
故对偶 $ max_lambda b^T lambda quad "s.t." quad A^T lambda = 0, quad ||lambda||_infinity <= 1. $
#linebreak()
(2) 约束 $bold(1)^T x = b$。$L(x, nu) = 1/2||x - y||_2^2 + nu(bold(1)^T x - b)$。
KKT：$x - y + nu bold(1) = 0$，$bold(1)^T x = b$。
故 $x = y - nu bold(1)$#linebreak() 代入 $bold(1)^T y - nu n = b$，得 $nu = (bold(1)^T y - b)/n$，
$ x^* = y - ((bold(1)^T y - b))/(n) bold(1). $
（这是 $y$ 在超平面 ${x | bold(1)^T x = b}$ 上的正交投影#linebreak() 约束为仿射等式，Slater 成立，KKT 充要。）
#linebreak()
(3) $Q = op("diag")(1, 9)$，$m = 1, L = 9, kappa = 9$，$alpha = 1/L = 1/9$：
$ q = 1 - m alpha = 1 - 1/9 = 8/9. $
要求 $(8/9)^k <= 10^(-3)$：
$ k >= (ln 10^(-3))/(ln(9/8)) = (3 ln 10)/(ln(9/8)) approx 6.9078/0.11778 approx 58.7, $ 故约 59 次。
