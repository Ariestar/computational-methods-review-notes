#import "template.typ": *

= 第八章 优化：凸性、典型问题、对偶与梯度下降 <beginH>
#import "review.typ": start, recap
#start("H", [拿到约束后，怎样证明候选点真的最优？], [定义域 → 凸性 → 等价建模 → 对偶或 KKT → 验证], [二次型、梯度、半正定], [Hessian、LP、对偶、KKT], [凸问题局部即全局], [有效约束与正乘子区别])

#exam("本章重点分级")[
  #table(
    columns: (1.7fr, 0.6fr, 2.3fr),
    align: (left, center, left),
    stroke: 0.4pt + rgb("#C9D3E0"),
    fill: (_, y) => if y == 0 { rgb("#E8EEF6") },
    table.header([知识点], [等级], [常见考法]),
    [优化问题形式、分类、全局 / 局部最优], [★★], [建模分类#linebreak() 局部 / 全局判断],
    [Q-收敛速度与收敛准则], [★★★], [判断线性 / 超线性 / 次线性 / 二次#linebreak() 复杂度],
    [凸集定义与证明], [★★★], [由定义证明集合凸#linebreak() 凸封闭运算],
    [凸组合、凸包、仿射包、锥], [★★★], [证明 conv S 是最小凸集#linebreak() 反例],
    [重要凸集：超平面、半空间、多面体、球、椭球、范数锥、PSD 锥], [★★★], [判定与构造#linebreak() LMI 解集],
    [保凸运算], [★★★], [仿射像 / 原像、透视、分式线性#linebreak() 双曲锥],
    [分离 / 支撑超平面定理], [★★], [叙述#linebreak() 几何意义#linebreak() 证明思路],
    [凸函数定义、判定、一阶 / 二阶条件], [★★★], [验证凸性#linebreak() 一阶下界#linebreak() Hessian 判定],
    [强凸、Jensen], [★★★], [强凸定义 1/2 等价性#linebreak() 唯一极小点#linebreak() Jensen],
    [凸优化标准形、最优性条件], [★★★], [局部 = 全局证明#linebreak() 无约束 / 等式 / 非负约束条件],
    [LP 与标准形转化], [★★★], [松弛变量、自由变量拆分、基追踪、Chebyshev 中心、分式线性],
    [QP / QCQP / SOCP / SDP 与松弛], [★★★], [模型转化#linebreak() SDP 松弛#linebreak() 最大割#linebreak() λmax],
    [Lagrange 对偶、弱对偶、Slater、强对偶], [★★★], [求对偶函数与对偶问题#linebreak() LP 对偶#linebreak() LASSO 对偶],
    [次梯度与 KKT 条件], [★★★], [KKT 四条件#linebreak() 证明#linebreak() 投影问题#linebreak() 充要条件],
    [梯度下降、Armijo 回溯], [★★★], [Armijo 验证#linebreak() 回退次数#linebreak() 步长下界],
    [L-光滑凸 / 强凸收敛], [★★★], [ $O(1/k)$#linebreak() $O(kappa log(1/epsilon))$#linebreak() 复杂度计算],
    [LASSO 光滑化], [★★], [Huber#linebreak() 光滑误差界#linebreak() Lipschitz 常数#linebreak() 强凸条件],
  )
]


== 优化问题、分类与收敛速度
#block(sticky: true, below: 4pt)[#text(fill: teal, weight: "bold")[先看]　先区分下确界与能取得的最小值，再谈迭代误差]

#defn("最优化问题的一般形式")[
  $ min_(x in RR^n) f(x), quad "s.t." quad x in X, quad X = {x in RR^n | c_i(x) <= 0 (i=1,dots,m), c_i(x) = 0 (i=m+1,dots,m+l)}. $
  $x$ 为决策变量，$f: RR^n -> RR$ 为目标函数，$X$ 为可行域（约束集合），$X$ 中的点为可行解。
  当 $X = RR^n$ 时为#strong[无约束优化]#linebreak() 否则为#strong[约束优化]。
  #linebreak()
  若求最大值，改写为 $min (-f)$。当最小值不存在时，改为求下确界 $inf_(x in X) f(x)$（$sup$ 同理）。
]

#example("下确界不一定能达到（复习 PDF 第 3 页）", question: [
  #strong[题目：] 求 $f(x) = x$ 在可行域 $X = (0, 1]$ 上的下确界和最优解。
])[
  #strong[解：] 对任意 $k >= 1$，$x_k = 1/k in X$ 且 $f(x_k) = 1/k -> 0$#linebreak() 又所有可行点满足 $f(x) > 0$。
  因此 $p^* = inf_(x in X) f(x) = 0$，但没有任何可行点 $x$ 使 $f(x) = 0$，故#key[下确界存在而最小值不取到、最优解不存在]。
  这说明“最优值” $p^*$ 一般应理解为下确界#linebreak() 写最优解前必须确认取到。
]

#defn("最优化问题的分类")[
  + #strong[线性规划 LP]：目标与约束均为线性
  + #strong[非线性规划 NLP]：目标或约束至少一个非线性
  + #strong[二次规划 QP]：目标为二次函数、约束为线性
  + #strong[非光滑优化 / 无导数优化]：目标含不可微项 / 无法直接求导
  + #strong[整数规划]：变量只能取整数
  + #strong[半定规划 SDP]：线性约束下极小化半正定矩阵上的线性函数（锥规划的推广）
  + #strong[稀疏优化 / 低秩优化]：最优解只有少量非零元素 / 最优解是低秩矩阵
  + 其他：几何优化、SOCP、鲁棒优化、全局优化、组合优化、随机优化、动态规划等。
]

#defn("全局最优、局部最优与严格局部最优")[
  设 $x in X$：
  + #strong[全局极小解]：$f(x) <= f(y)$ 对所有 $y in X$ 成立
  + #strong[局部极小解]：存在 $epsilon > 0$，使 $f(x) <= f(y)$ 对所有 $y in X inter N_epsilon(x)$ 成立
  + #strong[严格局部极小解]：对 $y in X inter N_epsilon(x), y != x$ 有 $f(x) < f(y)$#linebreak()
    局部极小但非严格局部极小称为非严格局部极小解。
  #linebreak()
  优化算法通常只能保证找到局部最优#linebreak() #hl[凸优化问题中局部最优 = 全局最优]，这是凸性最大的价值。
]

#defn("算法收敛性与 Q-收敛速度")[
  迭代算法从 $x_0$ 产生点列 ${x_k}$。若 $||x_k - x^*|| -> 0$ 且 $x^*$ 为（局部 / 全局）极小解，称算法依点列收敛#linebreak()
  若从任意 $x_0$ 都成立，称全局依点列收敛。也可定义依函数值收敛 ${f(x_k)} -> f(x^*)$ 或最优性条件违反度收敛。
  #linebreak()
  设 ${x_k} -> x^*$，误差 $e_k = x_k - x^*$（或 $||e_k||$）：
  + #strong[Q-线性收敛]：存在 $a in (0,1)$ 使对充分大的 $k$，
    $ (||e_(k+1)||)/(||e_k||) <= a $
  + #strong[Q-超线性收敛]：$lim_(k->infinity) (||e_(k+1)||)/(||e_k||) = 0$
  + #strong[Q-次线性收敛]：$lim_(k->infinity) (||e_(k+1)||)/(||e_k||) = 1$
  + #strong[Q-二次收敛]：存在 $a > 0$ 使
    $ (||e_(k+1)||)/(||e_k||^2) <= a. $
  #linebreak()
  例：$2^(-k)$ 是 Q-线性#linebreak() $2^(-2^k)$ 是 Q-二次（也是 Q-超线性）#linebreak() $1/k$ 是 Q-次线性。
  #linebreak()
  #strong[R-线性收敛]：若存在 Q-线性收敛于 0 的非负序列 $t_k$ 使 $||e_k|| <= t_k$ 对所有 $k$ 成立。类似定义 R-超线性、R-二次。
  当 $t_k$ 形式已知时也说收敛速度为 $O(t_k)$。
]

#note("收敛速度与算法复杂度")[
  若某算法满足 $f(x_k) - f(x^*) <= c/sqrt(k)$（$c > 0$），要达到 $f(x_k) - f(x^*) <= epsilon$ 需要
  $ c/sqrt(k) <= epsilon => k >= c^2/epsilon^2, $ 即迭代次数复杂度 $N(epsilon) = O(1/epsilon^2)$。
  类似地（记函数值间隙 $Delta_k = f(x_k) - f^*$）：
  + 若误差按 $(1 - mu)^k$（线性收敛，$0 < mu < 1$）衰减，则 $k >= (1/mu) ln(Delta_0/epsilon)$，即 $O((1/mu) log(1/epsilon))$
  + 若误差按 $1/k$，则 $k = O(1/epsilon)$
  + 若按 $1/k^2$，则 $k = O(1/sqrt(epsilon))$。
  考试给出 $f(x_k) - f^* <= c/k^p$ 时，令其 $<= epsilon$ 解出 $k$ 即可。
]

#defn("常用收敛准则与停机准则")[
  无约束问题常用收敛准则：
  $ (f(x_k) - f^*)/(max{|f^*|, 1}) <= epsilon_1, quad ||nabla f(x_k)|| <= epsilon_2. $
  约束问题还要检查约束违反度：
  $ c_i(x_k) <= epsilon_3 quad (i=1,dots,m), quad |c_i(x_k)| <= epsilon_4 quad (i=m+1,dots,m+l), $
  以及约束问题的最优性条件违反度（不能只看梯度）。
  #linebreak()
  实际常用停机准则（只反映“迭代点变化小”，不保证已到最优解）：
  $ (||x_(k+1) - x_k||)/(max{||x_k||, 1}) <= epsilon_5, quad (|f(x_(k+1)) - f(x_k)|)/(max{|f(x_k)|, 1}) <= epsilon_6. $
]

#method("判断收敛速度 / 复杂度题")[
  + 给点列表达式：计算 $(||x_(k+1) - x^*||)/(||x_k - x^*||)$ 的极限或上界#linebreak() 若 $-> 0$ 超线性，若 $-> 1$ 次线性，若 $<= a < 1$ 线性#linebreak()
    再算 $(||x_(k+1)-x^*||)/(||x_k-x^*||^2)$ 判断二次。
  + 给速率界 $f(x_k) - f^* <= C k^(-p)$：令 $C k^(-p) <= epsilon$，得 $k >= (C/epsilon)^(1/p)$，复杂度 $O(epsilon^(-1/p))$。
  + 给函数值间隙线性收缩 $Delta_k <= q^k Delta_0$（$Delta_k = f(x_k)-f^*$）：$k >= ln(Delta_0/epsilon)/(-ln q) approx O((1/(1-q)) log(1/epsilon))$（$q$ 接近 1 时）。
  + 注意 Q-收敛是对每一步比值#linebreak() R-收敛是被某个 Q-收敛序列控制（更弱，允许振荡）。
]

== 凸集与凸函数
#block(sticky: true, below: 4pt)[#text(fill: teal, weight: "bold")[先看]　先验定义域凸，再选弦、切平面或 Hessian 判据]

=== 范数回顾与凸集定义

#defn("向量范数与矩阵范数（优化视角）")[
  向量范数 $||dot||: RR^n -> RR_+$：正定性、齐次性 $||alpha v|| = |alpha| ||v||$、三角不等式 $||v+w|| <= ||v|| + ||w||$。
  $ell_p$ 范数（$p >= 1$）$||v||_p = (sum_i |v_i|^p)^(1/p)$，$||v||_infinity = max_j |v_j|$。
  Cauchy–Schwarz：$|a^T b| <= ||a||_2 ||b||_2$，等号当且仅当 $a, b$ 线性相关。
  #linebreak()
  矩阵范数：$||A||_F = sqrt(op("tr")(A^T A))$，核范数 $||A||_* = sum_i sigma_i$#linebreak() 算子范数
  $||A||_(m,n) = max_(||x||_n = 1) ||A x||_m$#linebreak() $||A||_1$ 列和最大、$||A||_infinity$ 行和最大、$||A||_2 = sqrt(lambda_max(A^T A))$。
  矩阵内积 $chevron.l A, B chevron.r = op("tr")(A B^T) = sum_(i,j) a_(i j) b_(i j)$。
]

#defn("仿射集与凸集")[
  + #strong[仿射集]：$x_1, x_2 in C => theta x_1 + (1-theta) x_2 in C$ 对所有 $theta in RR$。即过任意两点的整条直线都在 $C$ 内。
    线性方程组 $A x = b$ 的解集是仿射集#linebreak() 反之任何仿射集都可写为某线性方程组的解集。
  + #strong[凸集]：$x_1, x_2 in C => theta x_1 + (1-theta) x_2 in C$ 对所有 $theta in [0, 1]$。即连接任意两点的线段都在 $C$ 内。
    仿射集都是凸集。
]

#thm("凸集的基本运算")[
  + 若 $S$ 是凸集，则数乘 $k S = {k s: s in S}$ 是凸集
  + 若 $S, T$ 是凸集，则和集 $S + T = {s + t: s in S, t in T}$ 是凸集
  + 若 $S, T$ 是凸集，则交 $S inter T$ 是凸集#linebreak() #hl[任意多个凸集的交都是凸集]。
]
#proofidea("交集保凸")[
  设 $x, y in inter_i S_i$，$theta in [0,1]$。对每个 $i$，$x, y in S_i$ 且 $S_i$ 凸，故 $theta x + (1-theta)y in S_i$#linebreak() 对所有 $i$ 成立，故属于交集。
]

#defn("凸组合、凸包、仿射包、锥组合与凸锥")[
  + #strong[凸组合]：$x = sum_(i=1)^k theta_i x_i$，$theta_i >= 0$，$sum_i theta_i = 1$。
  + #strong[凸包]：$S$ 的所有有限凸组合构成的集合，记 $op("conv") S$。
    性质：$op("conv") S$ 是凸集，是包含 $S$ 的最小凸集，也是包含 $S$ 的一切凸集的交集#linebreak() $S$ 是凸集 $<=> op("conv") S = S$。
  + #strong[仿射组合 / 仿射包]：$sum theta_i x_i$，$sum theta_i = 1$，$theta_i in RR$（允许负系数）#linebreak() $op("affine") S$ 是包含 $S$ 的最小仿射集。
  + #strong[锥组合]：$x = sum_(i=1)^k theta_i x_i$，$theta_i >= 0$（不要求和为 1）#linebreak() 若集合对任意点的锥组合封闭，称为#strong[凸锥]。
]

#example("凸包与最小凸集（作业 9.1）", question: [
  #strong[题目：] 设 $S subset.eq RR^n$。证明：(1) $conv S subset.eq S$ 当且仅当 $S$ 凸。(2) $conv S$ 是包含 $S$ 的最小凸集。(3) $conv S$ 是包含 $S$ 的一切凸集的交集。
])[
  #strong[解：] #proofidea("证明要点")[
    (1) 若 $op("conv") S subset.eq S$，对 $x, y in S$，$theta x + (1-theta)y in op("conv") S subset.eq S$，故 $S$ 凸#linebreak() 反之若 $S$ 凸，归纳可得任意有限凸组合仍在 $S$，故 $op("conv") S subset.eq S$。
    #linebreak()
    (2) 先证 $op("conv") S$ 对凸组合封闭（两个凸组合的凸组合仍是 $S$ 中元素的凸组合，系数非负且和为 1），故是凸集#linebreak() 任何包含 $S$ 的凸集 $C$ 必包含 $S$ 的一切有限凸组合，故 $op("conv") S subset.eq C$。
    #linebreak()
    (3) 令 $K = inter.big {C: S subset.eq C, C " 凸"}$。由 (2) $op("conv") S subset.eq C$ 对每个 $C$ 成立，故 $op("conv") S subset.eq K$#linebreak() 又 $op("conv") S$ 自身是包含 $S$ 的凸集，故 $K subset.eq op("conv") S$。
  ]
]

=== 重要的凸集与保凸运算

#table(
  columns: (1.2fr, 2.5fr),
  align: (left, left),
  stroke: 0.4pt + rgb("#C9D3E0"),
  fill: (_, y) => if y == 0 { rgb("#E8EEF6") },
  table.header([集合], [定义 / 说明]),
  [超平面], [${x | a^T x = b}$（$a != 0$）#linebreak() 既是仿射集也是凸集],
  [半空间], [${x | a^T x <= b}$（$a != 0$）#linebreak() 凸集，一般不是仿射集],
  [多面体], [${x | A x <= b, C x = d}$#linebreak() 有限个半空间与超平面的交，是凸集],
  [范数球], [$B(x_c, r) = {x | ||x - x_c|| <= r} = {x_c + r u | ||u|| <= 1}$#linebreak() 常用 2-范数球],
  [椭球], [${x | (x - x_c)^T P^(-1) (x - x_c) <= 1} = {x_c + A u | ||u||_2 <= 1}$，$P$ 对称正定，$A$ 可逆],
  [范数锥], [${(x, t) | ||x|| <= t}$#linebreak() $||dot||_2$ 时为二次锥（冰淇淋锥）],
  [对称 / 半正定 / 正定矩阵集合], [$S^n = {X in RR^(n times n) | X^T = X}$，$S_+^n = {X in S^n | X >= 0}$（半正定锥），$S_(++^n) = {X in S^n | X > 0}$],
)

#thm("保凸运算")[
  + #strong[仿射变换]：若 $f(x) = A x + b$，则凸集 $S$ 的像 $f(S)$ 是凸集，凸集 $C$ 的原像 $f^(-1)(C)$ 是凸集。
    （线性矩阵不等式解集 ${x | x_1 A_1 + dots + x_m A_m <= B}$ 是凸集，正由原像保凸得到。）
  + #strong[双曲锥] ${x | x^T P x <= (c^T x)^2, c^T x >= 0, P >= 0}$ 是凸集（可化为二阶锥 $||A x||_2 <= c^T x$，$A^T A = P$）。
  + #strong[透视变换] $P(x, t) = x/t$，$dom P = {(x, t) | t > 0}$：凸集的像和原像都是凸集。
  + #strong[分式线性变换] $f(x) = (A x + b)/(c^T x + d)$，$dom f = {x | c^T x + d > 0}$：凸集的像和原像都是凸集。
]

#thm("分离超平面定理与严格分离")[
  + #strong[分离超平面定理]：若 $C, D$ 是不相交的凸集，则存在非零向量 $a$ 和常数 $b$，使
    $ a^T x <= b quad (forall x in C), quad a^T y >= b quad (forall y in D), $
    即超平面 ${z | a^T z = b}$ 分离 $C$ 与 $D$。
  + #strong[严格分离定理]：若 $C, D$ 不相交、$C$ 闭、$D$ 紧，则存在 $a != 0, b$ 使 $a^T x < b < a^T y$ 对所有 $x in C, y in D$ 成立。
  + #strong[支撑超平面定理]：若 $C$ 是凸集，则 $C$ 的任意边界点 $x_0$ 处存在支撑超平面 ${x | a^T x = a^T x_0}$（$a != 0$），使 $a^T x <= a^T x_0$ 对所有 $x in C$ 成立。
]
#proofidea("分离超平面证明（最近点情形）")[
  假设存在 $c in C, d in D$ 使 $||c - d||_2 = op("dist")(C, D) > 0$。取 $a = d - c$，$b = (||d||^2 - ||c||^2)/2$，
  即超平面过中点 $(c+d)/2$ 且法向 $a$。对 $u in D$，若 $(d-c)^T(u - (c+d)/2) < 0$，即 $(d-c)^T(u-d) < 0$，
  考虑 $z(t) = d + t(u-d) in D$（凸性），$d/(d t) ||z(t) - c||^2 |_(t=0) = 2(d-c)^T(u-d) < 0$，故充分小 $t > 0$ 时 $||z(t) - c|| < ||d - c||$，与最近性矛盾。
  故 $a^T u >= b$ 对所有 $u in D$#linebreak() 对 $C$ 同理 $a^T x <= b$。
]

#note("分离定理的意义")[
  两个凸集可以用一个超平面（线性分类器）分开#linebreak() 若其中一个是非凸集，一般做不到。
  这也是 SVM、感知机等线性分类方法的几何基础#linebreak() 支撑超平面定理是凸优化最优性条件（KKT / 一阶条件）的几何来源。
]

=== 凸函数定义、判定与性质

#defn("梯度、Hessian、广义实值函数、上方图")[
  可微函数 $f: RR^n -> RR$ 的梯度 $nabla f(x) = ((partial f)/(partial x_1), dots, (partial f)/(partial x_n))^T$，
  满足 $f(x + p) = f(x) + nabla f(x)^T p + o(||p||)$。
  Hessian $nabla^2 f(x) = [ (partial^2 f)/(partial x_i partial x_j) ]_(i,j=1)^n$#linebreak() 二阶连续可微时对称。
  #linebreak()
  广义实值函数 $f: RR^n -> overline(RR) = RR union {plus.minus infinity}$#linebreak() 适当函数：存在 $x$ 使 $f(x) < +infinity$，且处处 $f(x) > -infinity$。
  $alpha$-下水平集 $C_alpha = {x | f(x) <= alpha}$#linebreak() 上方图 $op("epi") f = {(x, t) in RR^(n+1) | f(x) <= t}$。
]

#defn("凸函数、严格凸、凹函数")[
  设 $f$ 为适当函数，$dom f$ 为凸集。若对所有 $x, y in dom f$、$theta in [0, 1]$，
  $ f(theta x + (1-theta)y) <= theta f(x) + (1-theta) f(y), $
  则称 $f$ 为#strong[凸函数]#linebreak() 若 $x != y$、$0 < theta < 1$ 时严格不等号成立，称为#strong[严格凸函数]#linebreak() 若 $-f$ 凸，则 $f$ 为凹函数。
  #linebreak()
  常见例子：
  + 一元：仿射 $a x + b$（既凸又凹）#linebreak() 指数 $e^(a x)$ 凸#linebreak() 幂 $x^alpha$ 在 $RR_(++)$ 上 $alpha >= 1$ 或 $alpha <= 0$ 凸，$0 <= alpha <= 1$ 凹#linebreak()
    $|x|^p$（$p >= 1$）凸#linebreak() $x log x$ 凸#linebreak() $log x$ 凹。
  + 多元：仿射函数、所有范数都是凸函数#linebreak() $f(x) = ||x||_p$（$p >= 1$）#linebreak()
    矩阵函数 $f(X) = op("tr")(A^T X) + b$ 仿射，谱范数 $||X||_2 = sigma_max(X)$ 凸。
]

#defn("强凸函数")[
  定义 1：存在常数 $m > 0$ 使 $g(x) = f(x) - m/2 ||x||_2^2$ 为凸函数，则称 $f$ 为 #strong[$m$-强凸函数]。
  #linebreak()
  定义 2：存在 $m > 0$ 使对所有 $x, y in dom f$、$theta in (0, 1)$，
  $ f(theta x + (1-theta)y) <= theta f(x) + (1-theta) f(y) - m/2 theta(1-theta) ||x - y||_2^2. $
  #linebreak()
  二者对 2-范数等价（证明：展开 $g$ 的凸性并用恒等式 $theta||x||^2 + (1-theta)||y||^2 - ||theta x + (1-theta)y||^2 = theta(1-theta)||x-y||^2$）。
  强凸函数若存在最小值，则最小值点#hl[唯一]#linebreak() 强凸常数 $m$ 越大，函数越“尖”，收敛越快。
  #linebreak()
  若把 2-范数换成一般范数，两定义不一定等价（作业 9.3 反例：$f(x) = 1/2||x||_1^2$ 在 $RR^2$ 中满足定义 1（$m=1$，$g = 0$）但不满足定义 2：
  取 $x = (1,0)^T, y = (0,1)^T, theta = 1/2$，得 $1/2 <= 1/2 - m/2$，要求 $m <= 0$ 矛盾）。若为内积诱导范数则仍等价。
]

#thm("凸函数的判定（四种等价 / 充分判据）")[
  设 $f$ 为适当函数。
  + #strong[定义]：$f(theta x + (1-theta)y) <= theta f(x) + (1-theta) f(y)$
  + #strong[上方图]：$f$ 是凸函数当且仅当 $op("epi") f$ 是凸集
  + #strong[限制在直线上]：$f$ 是凸函数当且仅当对每个 $x in dom f$、$v in RR^n$，一元函数 $g(t) = f(x + t v)$ 是凸函数
  + #strong[一阶条件]（$f$ 可微）：$f$ 凸当且仅当
    $ f(y) >= f(x) + nabla f(x)^T(y - x) quad (forall x, y in dom f) $
    等价地，梯度单调：$(nabla f(x) - nabla f(y))^T(x - y) >= 0$
  + #strong[二阶条件]（$f$ 二阶连续可微）：$f$ 凸当且仅当 $nabla^2 f(x) >= 0$ 对所有 $x in dom f$#linebreak()
    若 $nabla^2 f(x) > 0$ 对所有 $x$，则严格凸（反之不成立）。
  + #strong[强凸]（$m > 0$）：$f(y) >= f(x) + nabla f(x)^T(y - x) + m/2 ||y - x||_2^2$#linebreak() 二阶条件 $nabla^2 f(x) >= m I$。
]
#proofidea("一阶条件证明")[
  必要性：$f$ 凸，$0 < t <= 1$，$f(x + t(y-x)) <= (1-t)f(x) + t f(y)$，移项除以 $t$ 得
  $(f(x + t(y-x)) - f(x))/t <= f(y) - f(x)$#linebreak() 令 $t -> 0+$，左边 $-> nabla f(x)^T(y-x)$。
  #linebreak()
  充分性：设一阶不等式成立。对 $z = theta x + (1-theta)y$，分别对 $(z, x)$ 与 $(z, y)$ 用一阶条件：
  $f(x) >= f(z) + nabla f(z)^T(x - z)$，$f(y) >= f(z) + nabla f(z)^T(y - z)$#linebreak() 分别乘 $theta, 1-theta$ 相加，一次项抵消（因为 $theta(x-z) + (1-theta)(y-z) = 0$），得 $theta f(x) + (1-theta)f(y) >= f(z)$。
  #linebreak()
  梯度单调性：把一阶条件对 $(x,y)$ 与 $(y,x)$ 写两式相加即得。
  #linebreak()
  二阶条件充分性：对 $f(y)$ 在 $x$ 处作二阶 Taylor 展开，余项含 $nabla^2 f(x + t(y-x)) >= 0$，得 $f(y) >= f(x) + nabla f(x)^T(y-x)$，由一阶条件充分性得凸。
]

#warn("下水平集凸不是凸函数的充分条件")[
  凸函数的所有下水平集都是凸集，但反过来不成立。反例：$g(x) = x^3$ 在 $RR$ 上严格递增，下水平集
  $C_alpha = {x | x^3 <= alpha} = (-infinity, root(3, alpha)]$ 对任意 $alpha$ 都是凸集，但 $g$ 不凸：
  取 $x = -2, y = 0$，中点 $-1$，$g(-1) = -1 > -4 = (g(-2)+g(0))/2$。判断凸性要用定义、一阶或二阶条件，不能用下水平集。
]

#example("凸性判定典型例子", question: [
  #strong[题目：] 用二阶条件或直线限制判断下列函数的凸凹性。给出对称矩阵 $P$ 使二次函数 $1/2 x^T P x+q^T x+r$ 凸、严格凸的充要条件。再考察 $||A x-b||_2^2$、$x^2/y$（$y>0$）、$ln(sum_i e^(x_i))$，以及各分量 $x_i>0$ 时的几何平均 $(product_i x_i)^(1/n)$ 和 $(sum_i x_i^p)^(1/p)$（$0<p<1$）。最后判断正定矩阵上的 $-ln det X$。
])[
  #strong[解：]
  + #strong[二次函数] $f(x) = 1/2 x^T P x + q^T x + r$（$P$ 对称）：$nabla f = P x + q$，$nabla^2 f = P$#linebreak() $f$ 凸 $<=> P >= 0$#linebreak() 严格凸 $<=> P > 0$。
  + #strong[最小二乘] $f(x) = ||A x - b||_2^2$：$nabla f = 2 A^T(A x - b)$，$nabla^2 f = 2 A^T A >= 0$，对任意 $A$ 凸。
  + #strong[$x^2 / y$（$y > 0$）]：$f_x = 2x/y$，$f_(x x) = 2/y$，$f_(x y) = -2x/y^2$，$f_(y y) = 2x^2/y^3$，故
    $ nabla^2 f(x, y) = 2/y^3 mat(y^2, -x y; -x y, x^2) = 2/y^3 vec(y, -x) vec(y, -x)^T >= 0, $
    在 $y > 0$ 上是凸函数。
  + #strong[log-sum-exp] $f(x) = log sum_(k=1)^n e^(x_k)$：令 $z_k = e^(x_k)$，$s = sum z_k$，
    $(partial f)/(partial x_i) = z_i/s$，$(nabla^2 f)_(i j) = (delta_(i j) z_i)/s - (z_i z_j)/s^2$。对任意 $v$：
    $ v^T nabla^2 f v = (1/s^2)[(sum z_k)(sum z_k v_k^2) - (sum z_k v_k)^2] >= 0 $（Cauchy–Schwarz），故凸。
  + #strong[几何平均] $f(x) = (product_(k=1)^n x_k)^(1/n)$ 在 $RR_(++)^n$ 上是#strong[凹]函数（作业 9.2：二阶条件 $nabla^2 f <= 0$，由 Cauchy–Schwarz 配方）。
  + #strong[$p$-范数型] $f(x) = (sum_i x_i^p)^(1/p)$，$p in (0, 1)$，在 $RR_(++)^n$ 上是凹函数（作业 9.2，$nabla^2 f <= 0$）。
  + #strong[$-log det X$] 在实对称正定矩阵集合上凸：限制在直线 $X + t V$ 上，$g(t) = -log det X - sum_i log(1 + t lambda_i)$，$lambda_i$ 为 $X^(-1/2) V X^(-1/2)$ 特征值，$-log(1 + t lambda_i)$ 凸，故 $g$ 凸。
]

#thm("Jensen 不等式")[
  设 $f$ 凸，$theta_i >= 0$，$sum_i theta_i = 1$，则
  $ f(sum_i theta_i x_i) <= sum_i theta_i f(x_i). $
  概率形式：对随机变量 $z$，$f(E z) <= E f(z)$。
  （两点分布 $P(z=x) = theta, P(z=y) = 1-theta$ 即基础 Jensen。）
]

#note("优化建模中的目标函数设计（02 讲义）")[
  + 方程组 $b_i = phi_i(x)$ 不可解时：最小二乘 $min sum (b_i - phi_i(x))^2$#linebreak() 最小绝对偏差 $min sum |b_i - phi_i(x)|$#linebreak() 最小最大偏差 $min max_i |b_i - phi_i(x)|$。
  + 正则化：$min sum (b_i - phi_i(x))^2 + mu ||x||_2^2$（岭回归 / 抑制病态）#linebreak() 稀疏用 $||x||_0$（难解），松弛为 $||x||_1$（LASSO）#linebreak()
    图像中在变换域稀疏：$||W(x)||_0$ 或 $||W(x)||_1$（全变差、小波）。
  + 松弛：用容易处理的项替代难处理的项#linebreak() 如 $||x||_0 -> ||x||_1$，秩 $op("rank")(X) -> ||X||_*$（核范数）#linebreak()
    约束松弛 $X_R supset X$，如 $x in {0,1} -> x in [0,1]$，$||x||_2 = 1 -> X = x x^T, op("tr")(X) = 1, X >= 0$。
  + 等价转换：引入辅助变量 $y = A x + b$，拆目标 $f(x) = h(x) + r(x)$ 为 $h(x) + r(y)$ s.t. $x = y$#linebreak()
    不等式约束加松弛变量 $c(x) <= 0 -> c(x) + y = 0, y >= 0$#linebreak() 用上方图把 $min f(x)$ 写成 $min t$ s.t. $f(x) <= t$。
]

#example("低秩矩阵补全与核范数（复习 PDF 第 8 页）", question: [
  #strong[题目：] 已知部分位置 $(i,j) in Omega$ 的评分 $M_(i j)$，用低秩矩阵补全其余位置#linebreak() 并求矩阵 $X = mat(4, 2; 2, t)$ 的最小秩及对应的 $t$。
])[
  #strong[解：] 低秩补全模型：记补全矩阵为 $X$，希望尽量低秩：
  $ min_X op("rank")(X) quad "s.t." quad X_(i j) = M_(i j) quad ((i,j) in Omega). $
  秩是离散函数、非凸难解#linebreak() 用#strong[核范数] $||X||_* = sum_i sigma_i(X)$（奇异值之和）松弛，得到凸模型
  $ min_X ||X||_* quad "s.t." quad X_(i j) = M_(i j) quad ((i,j) in Omega). $
  #linebreak()
  例：$X = mat(4, 2; 2, t)$。$X$ 非零，秩至少为 1#linebreak() 令 $det X = 4t - 4 = 0$ 得 $t = 1$，此时第二行是第一行的一半，$op("rank")(X) = 1$，故最小秩为 1。
]

#note("机器学习中的损失函数与正则化（复习 PDF 第 9 页）")[
  给定 $N$ 个样本 $(a_i, b_i)$（$a_i$ 输入、$b_i$ 标签），参数 $x$ 的预测为 $f(a_i, x)$，常见训练模型
  $ min_(x in W) 1/N sum_(i=1)^N ell(f(a_i, x), b_i) + mu phi(x), quad mu >= 0, $
  第一项是数据损失，$phi$ 是正则项，$W$ 是参数允许集合。

  + 线性回归：$f(a_i, x) = a_i^T x$，平方损失 $ell = (a_i^T x - b_i)^2/2$。
  + 逻辑回归：标签 $b_i in {-1, 1}$，损失 $ell = log(1 + e^(-b_i a_i^T x))$（对数损失 / logistic loss）#linebreak() 它是凸函数（log-sum-exp 形式）。
  + 正则化：$phi(x) = ||x||_1$ 鼓励稀疏（LASSO / 稀疏特征选择）#linebreak() $phi(x) = ||x||_2^2$ 对较大系数惩罚更重（岭回归 / 抑制病态）。
]

== 凸优化与典型问题（LP / QP / QCQP / SOCP / SDP）
#block(sticky: true, below: 4pt)[#text(fill: teal, weight: "bold")[先看]　绝对值拆双边界，范数上界看锥，最大特征值上界看半定约束]

#defn("凸优化问题的标准形式")[
  $ min_x f_0(x) quad "s.t." quad f_i(x) <= 0 (i=1,dots,m), quad A x = b, $
  其中 $f_0, f_1, dots, f_m$ 都是凸函数，等式约束为线性 $A x = b$。
  等价写法：$min f_0(x)$ s.t. $f_i(x) <= 0$，$h_i(x) = 0$（$h_i$ 仿射）。
  #linebreak()
  重要性质：凸问题的可行集是凸集#linebreak() 凸问题的#hl[任意局部极小解都是全局最优解]。
]

#thm("局部最优 = 全局最优（凸问题）")[
  设 $x$ 是凸问题的局部极小解，$y$ 是任一可行点且 $f_0(y) < f_0(x)$。取
  $ z = theta y + (1-theta) x$，$theta = R/(2||y - x||_2)$（$R$ 为局部邻域半径，若 $||y-x|| > R$）。
  则 $z$ 可行（可行域凸），$||z - x|| = R/2 < R$，由凸性 $f_0(z) <= theta f_0(y) + (1-theta) f_0(x) < f_0(x)$，与 $x$ 局部极小矛盾。
  故不存在可行 $y$ 使 $f_0(y) < f_0(x)$，即 $x$ 全局最优。
]

#thm("可微凸优化的最优性条件")[
  $x in X$ 是凸优化问题 $min_(x in X) f_0(x)$ 的最优解，当且仅当 $x$ 可行且
  $ nabla f_0(x)^T(y - x) >= 0 quad (forall y in X). $
]
#proofidea("最优性条件证明", core: true)[
  必要性：对可行 $y$，令 $x_t = x + t(y-x) in X$（$0 < t <= 1$）。最优性给 $f_0(x_t) >= f_0(x)$，除以 $t$ 令 $t -> 0+$ 得 $nabla f_0(x)^T(y-x) >= 0$。
  #linebreak()
  充分性：若一阶条件成立，由 $f_0$ 凸的一阶条件（$x$ 为基点），对任意可行 $y$：
  $ f_0(y) >= f_0(x) + nabla f_0(x)^T(y-x) >= f_0(x), $ 故 $x$ 全局最优。
]

#note("严格凸保证唯一，边界最优梯度可非零（复习 PDF 第 34–35 页）")[
  + #strong[唯一性]：若凸问题的目标 $f_0$ #hl[严格凸]，则最优解至多一个。若 $x != y$ 都最优，$z = (x+y)/2$ 可行且
    $f_0(z) < (f_0(x)+f_0(y))/2 = p^*$，与 $p^*$ 为最小值矛盾。
  + #strong[边界最优]：最优性条件是 “$nabla f_0(x^*)^T(y - x^*) >= 0$ 对所有可行 $y$”，并不要求梯度为零。
    例：$min_(0 <= x <= 1) (x-3)^2$。$x^* = 1$，$f'(1) = -4 < 0$#linebreak() 对任意 $y in [0,1]$，$f'(1)(y-1) = -4(y-1) >= 0$，满足条件，最小值为 $f(1) = 4$。
    一维边界最优时，导数可以指向可行域内部（这里为负）。
]

#table(
  columns: (1.4fr, 2.4fr),
  align: (left, left),
  stroke: 0.4pt + rgb("#C9D3E0"),
  fill: (_, y) => if y == 0 { rgb("#E8EEF6") },
  table.header([问题类型], [最优性条件]),
  [无约束 $min f_0(x)$], [$x in dom f_0$，$nabla f_0(x) = 0$],
  [等式约束 $min f_0(x)$ s.t. $A x = b$], [$A x = b$，且存在 $nu$ 使 $nabla f_0(x) + A^T nu = 0$],
  [非负约束 $min f_0(x)$ s.t. $x >= 0$], [$x >= 0$，且 $(nabla f_0(x))_i = 0$（$x_i > 0$）或 $(nabla f_0(x))_i >= 0$（$x_i = 0$）],
)

#proofidea("非负约束情形证明")[
  必要性：若 $x_i = 0$，沿 $e_i$ 正向 $x + t e_i$ 仍可行（$t > 0$ 小），$nabla f_0(x)_i = lim_(t->0+) (f_0(x + t e_i) - f_0(x))/t >= 0$#linebreak()
  若 $x_i > 0$，则 $x +- t e_i$ 都可行（$t$ 小），得 $nabla f_0(x)_i >= 0$ 且 $<= 0$，故 $= 0$。
  #linebreak()
  充分性：对任意可行 $y >= 0$，
  $f_0(y) >= f_0(x) + nabla f_0(x)^T(y-x) = f_0(x) + sum_(i: x_i > 0) 0*(y_i - x_i) + sum_(i: x_i = 0) nabla f_0(x)_i y_i >= f_0(x)$。
]

#note("先化简约束，再判断凸优化标准形")[
  判断一个问题是否符合凸优化标准形时，先看能否等价化简：
  （1）分母恒正的不等式可直接去分母，如 $x_1/(1+x_2^2) <= 0 <=> x_1 <= 0$（$1+x_2^2 > 0$）#linebreak()
  （2）实数的平方为零等价于其本身为零，$(x_1+x_2)^2 = 0 <=> x_1+x_2 = 0$，后者才是仿射等式#linebreak()
  （3）化简后的等价问题若目标凸、不等式约束凸、等式约束仿射，就是凸优化问题（如 $min x_1^2+x_2^2$ s.t. $x_1 <= 0, x_1+x_2=0$ 的唯一最优解 $(0,0)$）。
]

=== 线性规划（LP）

#defn("线性规划的一般形式、标准形、不等式形式")[
  一般形式：
  $ min_(x in RR^n) c^T x quad "s.t." quad A x = b, quad G x <= e. $
  标准形：
  $ min_(x in RR^n) c^T x quad "s.t." quad A x = b, quad x >= 0. $
  不等式形式（对偶中常用）：
  $ max_(y in RR^m) b^T y quad "s.t." quad A^T y <= c. $
]

#algo("一般形式 → 标准形")[
  + #strong[不等式约束]：引入松弛变量 $s >= 0$，$G x <= e <==> G x + s = e$，$s >= 0$。
  + #strong[自由变量]：令 $x = x^+ - x^-$，$x^+ >= 0, x^- >= 0$（$x_i^+ = max{x_i, 0}$，$x_i^- = max{-x_i, 0}$）。
  + 令 $z = (s^T, (x^+)^T, (x^-)^T)^T >= 0$，标准形为
    $ min_(z >= 0) (0, c^T, -c^T) z quad "s.t." quad mat(0, A, -A; I, G, -G) z = vec(b, e). $
  + 等价性：原可行解 $x$ ⇒ 取 $s = e - G x >= 0$，拆分 $x$#linebreak() 反过来由 $z$ 取 $x = x^+ - x^-$，得 $A x = b$、$G x = e - s <= e$，目标值相同。
  #linebreak()
  注意：松弛变量只要求 $s >= 0$#linebreak() 若原变量本身有非负约束则无需拆分。
]

#example("常见 LP 建模（作业 10.3 / 10.4）", question: [
  #strong[题目：] 给定 $A in RR^(m times n)$、$b in RR^m$，记第 $i$ 行为 $a_i^T$。作业 10.3：将以下四个问题分别转为线性规划。
  #linebreak() (a) $min ||A x-b||_1$，约束 $||x||_infinity<=1$。 (b) $min ||x||_1$，约束 $||A x-b||_infinity<=1$。
  #linebreak() (c) $min (||A x-b||_1+||x||_infinity)$。 (d) $min sum_(i=1)^m max{0,a_i^T x+b_i}$。
  #linebreak() 作业 10.4：给定 $c in RR^n$，分别在 (a) $0<=x<=1$，(b) $-1<=x<=1$，(c) $-1<=bold(1)^T x<=1$，(d) $bold(1)^T x=1,x>=0$ 下求 $min c^T x$，说明何时无下界。
])[
  #strong[解：] #strong[10.3] 令 $bold(1)$ 表示相应维度的全一向量。每个绝对值用一对线性不等式控制，目标函数使辅助变量取到最小可行值。
  #linebreak() (a) $min bold(1)^T u$，约束 $-u<=A x-b<=u$，$-bold(1)<=x<=bold(1)$。
  #linebreak() (b) $min bold(1)^T u$，约束 $-u<=x<=u$，$-bold(1)<=A x-b<=bold(1)$。
  #linebreak() (c) $min (bold(1)^T u+t)$，约束 $-u<=A x-b<=u$，$-t bold(1)<=x<=t bold(1)$。
  #linebreak() (d) $min bold(1)^T u$，约束 $u>=0$，$u>=A x+b$。固定 $x$ 后最小的 $u_i$ 正是第 $i$ 个正部。
  + #strong[简单 LP 求解]（作业 10.4）：
    (a) $min c^T x$ s.t. $0 <= x <= 1$：各分量独立，$c_i > 0$ 取 $x_i = 0$，$c_i < 0$ 取 $x_i = 1$，$c_i = 0$ 任取，$f^* = sum min{0, c_i}$。
    (b) $-1 <= x <= 1$：$c_i > 0$ 取 $-1$，$c_i < 0$ 取 $1$，$f^* = -||c||_1$。
    (c) $-1 <= bold(1)^T x <= 1$：若 $c = alpha bold(1)$，则 $f^* = -|alpha|$，可取 $x=-sgn(alpha)e_1$#linebreak() 若 $c$ 不与 $bold(1)$ 平行，取 $d = -c + (bold(1)^T c)/n bold(1)$（$bold(1)^T d = 0$，$c^T d = -||c||^2 + (bold(1)^T c)^2/n < 0$），沿 $x = t d$ 目标 $-> -infinity$，无下界。
    (d) $bold(1)^T x = 1, x >= 0$：$c^T x >= c_min bold(1)^T x = c_min$，取 $x = e_j$（$j in argmin c_i$）达到，$f^* = min_i c_i$。
]

#note("建模对照：绝对值、内切球与分式目标")[
  + #strong[基追踪] $min ||x||_1$ s.t. $A x = b$：引入 $z_i >= |x_i|$（即 $-z_i <= x_i <= z_i$），
    $min sum z_i$ s.t. $A x = b, -z <= x <= z$。或 $x = x^+ - x^-$，$|x_i| = x_i^+ + x_i^-$：
    $min sum (x_i^+ + x_i^-)$ s.t. $A x^+ - A x^- = b, x^+, x^- >= 0$。均为 LP。
  + #strong[$ell_1$ 数据拟合] $min ||A x - b||_1$：引入 $u_i >= |(A x - b)_i|$，$min sum u_i$ s.t. $-u <= A x - b <= u, u >= 0$。
  + #strong[$ell_infinity$ 数据拟合] $min ||A x - b||_infinity$：引入变量 $t >= 0$，$min t$ s.t. $-t bold(1) <= A x - b <= t bold(1)$。
  + #strong[多面体的 Chebyshev 中心]：$P = {x | a_i^T x <= b_i, i=1,dots,m}$，最大内接球 $B(x_c, r)$ 满足 $a_i^T x_c + r ||a_i||_2 <= b_i$，故
    $ max_(x_c, r) r $ s.t. $r>=0, a_i^T x_c + r||a_i||_2 <= b_i$（LP）。
    （推导：$a_i^T(x_c + u) <= b_i$ 对所有 $||u||_2 <= r$ 成立 $<=> a_i^T x_c + r||a_i||_2 <= b_i$。）
  + #strong[分式线性规划] $min (c^T x + d)/(e^T x + f)$ s.t. $G x <= h, A x = b, e^T x + f > 0$。
    Charnes–Cooper 变换：令 $z = 1/(e^T x + f) > 0$，$y = z x$，化为 LP
    $ min c^T y + d z $ s.t. $G y <= h z, A y = b z, e^T y + f z = 1, z >= 0$。
    若原问题可行，两问题下确界相同#linebreak() 若 LP 有 $z > 0$ 的最优解，则 $x = y/z$ 恢复原最优解#linebreak() 边界 $z=0$ 的处理用可行点凸组合取极限。
]

=== 二次规划（QP）、QCQP、广义不等式与二次锥规划（SOCP）

#defn("二次规划 QP 与 QCQP")[
  二次规划（QP）：
  $ min_x 1/2 x^T P x + q^T x + r quad "s.t." quad G x <= h, quad A x = b, quad P >= 0. $
  目标为凸二次函数（$P >= 0$），可行域为多面体。最小二乘 $min ||A x - b||_2^2$ 是 QP 特例（解 $x = A^(dagger) b$）。
  随机线性规划 / 均值–方差组合：$min bar(c)^T x + gamma x^T Sigma x$ s.t. $G x <= h, A x = b$（$gamma > 0$ 风险参数）。
  #linebreak()
  带二次约束的二次规划（QCQP）：
  $ min 1/2 x^T P_0 x + q_0^T x + r_0 quad "s.t." quad 1/2 x^T P_i x + q_i^T x + r_i <= 0 (i=1,dots,m), quad A x = b, quad P_i >= 0. $
  若 $P_1, dots, P_m > 0$，可行域是 $m$ 个椭球与一个仿射集的交#linebreak() 目标与约束均凸时为凸 QCQP。
]

#example("投资组合问题（复习 PDF 第 2 页）", question: [
  #strong[题目：] 两种资产预期收益率 $4%, 8%$，资金全部投入、不允许卖空#linebreak() 两项收益不相关，方差分别为 $0.01, 0.04$。
  怎样分配资金，能使预期收益率至少为 $6%$，同时使收益的方差最小？
])[
  #strong[解：] 设投资比例为 $x_1, x_2$。取方差的一半为目标：
  $ min_(x_1, x_2) 1/2 (0.01 x_1^2 + 0.04 x_2^2) quad "s.t." quad 0.04 x_1 + 0.08 x_2 >= 0.06, quad x_1 + x_2 = 1, quad x_1, x_2 >= 0. $
  令 $t = x_2$，则 $x_1 = 1 - t$，收益约束给 $0.04(1-t) + 0.08 t >= 0.06 => t >= 0.5$，且 $t <= 1$。目标
  $ f(t) = 1/2 [0.01(1-t)^2 + 0.04 t^2] = 0.005(1-t)^2 + 0.02 t^2, quad 0.5 <= t <= 1. $
  求导 $f'(t) = 0.05 t - 0.01 > 0$ 在 $[0.5, 1]$ 上成立，故 $f$ 递增，最小值在 $t = 0.5$。
  最优配置 $x_1 = x_2 = 1/2$（各投一半），预期收益率 $6%$，方差 $0.0125$（目标值 $0.00625$）。
]

#defn("广义不等式约束与锥形式")[
  一般凸问题的广义不等式形式：
  $ min f_0(x) quad "s.t." quad f_i(x) <= 0 "（关于锥 " K_i "）" (i=1,dots,m), quad A x = b, $
  其中 $f_i: RR^n -> RR^(k_i)$ 关于适当锥 $K_i$ 为 $K_i$-凸（即 $f_i(theta x + (1-theta)y) <= theta f_i(x) + (1-theta) f_i(y)$ 在 $K_i$ 的序意义下成立）。
  锥形式问题（目标、约束仿射）：
  $ min c^T x quad "s.t." quad F x + g <= 0 "（关于锥 " K "）", quad A x = b. $
  当 $K = RR_+^m$ 时退化为 LP#linebreak() 取非多面体锥（如二次锥、半正定锥）得到 SOCP、SDP。
]

#defn("二次锥、旋转二次锥与 SOCP")[
  #strong[二次锥（二阶锥 SOC）]：
  $ cal(Q) = {x = (x_1, bar(x)) in RR^(n+1) | ||bar(x)||_2 <= x_1}. $
  #strong[旋转二次锥]：
  $ cal(Q)_r = {(x_1, x_2, bar(x)) in RR^(n+2) | ||bar(x)||_2^2 <= x_1 x_2, x_1, x_2 >= 0}, $
  等价于 $|| (x_1 - x_2, 2 bar(x)) ||_2 <= x_1 + x_2$。
  #linebreak()
  #strong[二次锥规划 SOCP]：
  $ min f^T x quad "s.t." quad ||A_i x + b_i||_2 <= c_i^T x + d_i (i=1,dots,m), quad F x = g. $
  每个约束等价于 $(c_i^T x + d_i, A_i x + b_i) in cal(Q)_(n_i+1)$。
  $n_i = 0$ 时退化为 LP#linebreak() $c_i = 0$ 时退化为 QCQP#linebreak() $c_i^T x + d_i$ 若可能为负，约束无解（因左端 $>= 0$）。
]

#note("QP / QCQP 化为 SOCP（06 讲义第 26–27 页）")[
  + 凸 QP $min q(x) = x^T Q x + a^T x + beta$（$Q = Q^T > 0$）s.t. $A x = b, x >= 0$：
    配方 $q(x) = ||bar(u)||_2^2 + beta - 1/4 a^T Q^(-1) a$，其中 $bar(u) = Q^(1/2) x + 1/2 Q^(-1/2) a$。
    等价 SOCP：$min u_0$ s.t. $bar(u) = Q^(1/2) x + 1/2 Q^(-1/2) a$，$A x = b$，$x >= 0$，$(u_0, bar(u)) in cal(Q)$（即 $||bar(u)||_2 <= u_0$）。
  + 二次约束 $q(x) = x^T B^T B x + a^T x + beta <= 0$：
    等价于 $(u_0, bar(u)) in cal(Q)$，其中 $bar(u) = (B x, (a^T x + beta + 1)/2)$，$u_0 = (1 - a^T x - beta)/2$。
    验证：$||bar(u)||^2 = ||B x||^2 + (a^T x + beta + 1)^2/4 <= (1 - a^T x - beta)^2/4$ 整理即原二次约束。
  + #strong[最小化块范数和] $min sum_i ||A_i x + b_i||_2$：引入 $v_(i 0)$，min $sum v_(i 0)$ s.t. $(v_(i 0), A_i x + b_i) in cal(Q)$。
  + #strong[最小化最大块范数] $min max_i ||A_i x + b_i||_2$：min $t$ s.t. $||A_i x + b_i||_2 <= t$（每个是 SOC 约束）。
  + #strong[最大 $k$ 个块范数之和] $min sum_(j=1)^k a_([j])(x)$（$a_i(x) = ||A_i x + b_i||_2$ 降序）：等价于
    $ min k t + sum_(i=1)^m u_i$ s.t. $v_i = A_i x + b_i$，$||v_i||_2 <= u_i + t$，$u_i >= 0$。
    （证明：固定 $x$，取 $t = a_([k])(x)$、$u_i = max{a_i(x) - t, 0}$ 达到下界#linebreak() 任意可行解给 $sum_([j] <= k) a_([j]) <= k t + sum u_i$。）
  + #strong[最小化 $k$ 个最大函数值之和] $min sum_(j=1)^k theta_([j])(x)$（分量降序）：等价于
    $ min sum_(i=1)^m u_i + k t$ s.t. $u_i + t >= theta_i(x)$，$u_i >= 0$，$x in Q$。
    证明：固定 $x$，最优 $u_i = max{0, theta_i(x) - t}$#linebreak() 对任意 $t$，目标 $>= sum_([j] <= k) theta_([j])$，取 $t = theta_([k])(x)$ 取等（作业 10.7）。
  + #strong[旋转二次锥的应用]：
    极小化仿射函数的倒数和 $min sum 1/(a_i^T x + beta_i)$（$a_i^T x + beta_i > 0$）等价于 min $sum u_i$ s.t. $1 <= u_i v_i, v_i = a_i^T x + beta_i, u_i >= 0$（旋转 SOC：$(u_i, v_i, 1) in cal(Q)_r$）。
    极大化几何平均 $(product_(i=1)^n (a_i^T x + b_i))^(1/n) >= t$ 通过 $n = 4$ 时两次旋转 SOC 表示（见讲义）。
    对数 Chebyshev 逼近 $min max_i |ln(a_i^T x) - ln b_i|$ 等价于 SOCP：$min t$ s.t. $1 <= (a_i^T x/b_i) t$，$a_i^T x/b_i <= t$，$t >= 0$（因为 $|ln u| <= ln t <=> 1/t <= u <= t$）。
]

=== 半定规划（SDP）与松弛

#defn("半定规划 SDP 的两种形式")[
  一般形式：
  $ min_x c^T x quad "s.t." quad x_1 A_1 + x_2 A_2 + dots + x_n A_n + B <= 0, quad G x = h, $
  其中 $A_i, B in S^m$（$S^m$ 为 $m$ 阶实对称矩阵），$G in RR^(p times n)$。
  #linebreak()
  标准形式（变量为半正定矩阵 $X$）：
  $ min_X chevron.l C, X chevron.r quad "s.t." quad chevron.l A_i, X chevron.r = b_i (i=1,dots,m), quad X >= 0, $
  其中 $chevron.l A, B chevron.r = op("tr")(A^T B) = op("tr")(A B)$（对称时）。
  对偶形式（常见写法）：
  $ max_y -b^T y quad "s.t." quad y_1 A_1 + dots + y_m A_m <= C quad ("即" sum y_i A_i <= C). $
  #linebreak()
  LP 与 SDP：LP $min c^T x$ s.t. $A x <= b$ 是 SDP 取对角矩阵的特例（$op("diag")(A x - b) <= 0$）。
  SOCP 与 SDP：SOC 约束 $||A_i x + b_i||_2 <= c_i^T x + d_i$ 等价于分块矩阵
  $ mat((c_i^T x + d_i) I, A_i x + b_i; (A_i x + b_i)^T, c_i^T x + d_i) >= 0 $（Schur 补），故 $"SOCP" subset "SDP"$。
  层级：$"LP" subset "QP / QCQP" subset "SOCP" subset "SDP"$。
]

#thm("SDP 松弛：QCQP 的 Shor 松弛（06 讲义第 40–42 页）")[
  考虑一般 QCQP：
  $ min_(x in RR^n) x^T A_0 x + 2 b_0^T x + c_0 quad "s.t." quad x^T A_i x + 2 b_i^T x + c_i <= 0 quad (i=1,dots,m), $
  其中 $A_i in S^n$（可以不定，问题一般非凸）。
  #linebreak()
  利用恒等式 $x^T A x = op("tr")(A x x^T) = chevron.l A, x x^T chevron.r$，令 $X = x x^T$，加入齐次坐标
  $ tilde(A)_i = mat(A_i, b_i; b_i^T, c_i), quad tilde(X) = mat(X, x; x^T, 1), $
  则 $x^T A_i x + 2 b_i^T x + c_i = chevron.l tilde(A)_i, tilde(X) chevron.r$，$tilde(X) = vec(x, 1) vec(x, 1)^T >= 0$。
  #linebreak()
  唯一非凸约束是 $tilde(X) = vec(x, 1) vec(x, 1)^T$（秩 1）。松弛为 $tilde(X) >= 0$（等价于 $X >= x x^T$，由 Schur 补 $mat(X, x; x^T, 1) >= 0 <=> X - x x^T >= 0$），
  并保留 $tilde(X)_(n+1,n+1) = 1$，得 SDP 松弛：
  $ min chevron.l tilde(A)_0, tilde(X) chevron.r quad "s.t." quad chevron.l tilde(A)_i, tilde(X) chevron.r <= 0 (i=1,dots,m), quad tilde(X) >= 0, quad tilde(X)_(n+1,n+1) = 1. $
  松弛问题的可行域更大（包含所有原可行点的秩 1 矩阵），最优值是原问题的下界。
]

#example("最大割的 SDP 松弛（06 讲义第 43–44 页）", question: [
  #strong[题目：] 设无向图 $G=(V,E)$，$V={1,dots,n}$，边权 $w_(i j)=w_(j i)>=0$，非边权为零。求使 $S$ 与其补集之间边权和最大的 $S subset.eq V$：先用正负一变量写出二次模型，再引入矩阵变量给出半定规划松弛。
])[
  #strong[解：] 令 $x_j = 1$（$j in S$），$x_j = -1$（$j in S^c$），则
  $ max 1/2 sum_(i < j) (1 - x_i x_j) w_(i j) quad "s.t." quad x_j in {-1, 1}. $
  #linebreak()
  定义 $W = (w_(i j))$，$C = -1/4(op("Diag")(W bold(1)) - W)$（图 Laplacian 的 $-1/4$ 倍），等价于 $min x^T C x$ s.t. $x_i^2 = 1$。
  令 $X = x x^T$，约束 $x_i^2 = 1$ 变为 $X_(i i) = 1$，目标 $op("tr")(C X) = chevron.l C, X chevron.r$，等价地
  $ min chevron.l C, X chevron.r quad "s.t." quad X_(i i) = 1, quad X = x x^T. $
  松弛秩约束为 $X >= 0$：
  $ min chevron.l C, X chevron.r quad "s.t." quad X_(i i) = 1, quad X >= 0. $
  注意 $X = x x^T$ 与 $X >= 0, op("rank")(X) = 1$ 等价#linebreak() 松弛后去掉秩约束。最大割是 NP-hard，SDP 松弛给出可计算的上界（近似算法基础）。
]

#example("特征值优化与范数极小化（06 讲义第 45–47 页）", question: [
  #strong[题目：] 设 $A(x)=A_0+sum_i x_i A_i$。当 $A_i$ 为同阶实对称矩阵时，将极小化最大特征值写成 SDP 并给出对偶，再写出极小化前 $k$ 大特征值之和的 SDP（$1<=k<=n$，$n$ 为矩阵阶数）。若 $A_i in RR^(m times n)$，怎样将极小化谱范数写成 SDP？
])[
  #strong[解：]
  + #strong[极小化最大特征值] $min_x lambda_max(A_0 + sum_i x_i A_i)$：
    因 $lambda_max(A) <= t <==> A <= t I$，等价于 SDP
    $ min_(x, t) t quad "s.t." quad t I - sum_i x_i A_i >= A_0. $
    对偶：$max chevron.l A_0, Y chevron.r$ s.t. $chevron.l A_i, Y chevron.r = 0$，$chevron.l I, Y chevron.r = 1$，$Y >= 0$。
  + #strong[极小化谱范数] $min_x ||A(x)||_2$，$A(x) = A_0 + sum_i x_i A_i$：
    等价于 SDP $min_(x, t) t$ s.t. $mat(t I, A(x); A(x)^T, t I) >= 0$。
    因为 $||A||_2 <= t <==> A^T A <= t^2 I, t >= 0 <==> mat(t I, A; A^T, t I) >= 0$（Schur 补）。
  + #strong[前 $k$ 大特征值之和] $min_z sum_(i=1)^k lambda_([i])(A_0 + sum_j z_j A_j)$：
    由第 32 页结论等价于 $min_(z, u, t) k t + sum_(i=1)^n u_i$ s.t. $u_i + t >= lambda_i(A(z))$，$u_i >= 0$#linebreak()
    再设 $u_i = lambda_i(X)$ 写成 SDP：
    $ min_(z, X, t) k t + op("tr")(X) quad "s.t." quad t I + X >= A_0 + sum_j z_j A_j, quad X >= 0. $
]

== 最优性理论、对偶与 KKT
#block(sticky: true, below: 4pt)[#text(fill: teal, weight: "bold")[先看]　凸问题的 KKT 解足以保证全局最优，必要性另查约束资格]

=== 无约束最优性条件

#defn("方向导数与下降方向")[
  对 $x, d in RR^n$，方向导数 $D_d f(x) = lim_(t -> 0+) (f(x + t d) - f(x))/t$。
  若 $f$ 在 $x$ 可微，$f(x + t d) = f(x) + t nabla f(x)^T d + o(t)$，故 $D_d f(x) = nabla f(x)^T d$。
  若 $nabla f(x)^T d < 0$，称 $d$ 为 $f$ 在 $x$ 处的#strong[下降方向]（沿 $d$ 走小步可降低 $f$）。
]

#thm("无约束一阶与二阶最优性条件")[
  设 $f$ 在 $RR^n$ 上可微。
  + #strong[一阶必要条件]：若 $x^*$ 是局部极小点，则 $nabla f(x^*) = 0$。
  + #strong[二阶必要条件]：若 $f$ 二阶连续可微且 $x^*$ 局部极小，则 $nabla f(x^*) = 0$ 且 $nabla^2 f(x^*) >= 0$。
  + #strong[二阶充分条件]：若 $nabla f(x^*) = 0$ 且 $nabla^2 f(x^*) > 0$，则 $x^*$ 是严格局部极小点。
  + #strong[鞍点]：若 $nabla f(x^*) = 0$ 且 $nabla^2 f(x^*)$ 既有正特征值又有负特征值，则 $x^*$ 不是局部极小点（是鞍点）。
  #linebreak()
  注意：这些条件判断的是局部最优#linebreak() 要得全局最优，需凸性（可微凸函数的驻点即全局极小点）。
]
#proofidea("一阶必要条件证明")[
  任取方向 $v$，$f(x^* + t v) = f(x^*) + t v^T nabla f(x^*) + o(t)$。由 $x^*$ 最优，
  $v^T nabla f(x^*) = lim_(t->0+) (f(x^* + t v) - f(x^*))/t >= 0$，同时取 $-v$ 得 $<= 0$，故 $v^T nabla f(x^*) = 0$ 对所有 $v$，即 $nabla f(x^*) = 0$。
]
#proofidea("二阶条件证明")[
  必要条件：若 $nabla^2 f(x^*)$ 有负特征值 $lambda_- < 0$，沿对应特征向量 $d$ 展开
  $(f(x^* + d) - f(x^*))/(||d||^2) = 1/2 lambda_- + o(1)$，$||d||$ 充分小时 $< 0$，矛盾。
  #linebreak()
  充分条件：若 $nabla^2 f(x^*) > 0$，则 $(f(x^*+d)-f(x^*))/(||d||^2) = 1/2 (d^T nabla^2 f(x^*) d)/(||d||^2) + o(1) >= 1/2 lambda_min + o(1) > 0$（$||d||$ 小），故 $x^*$ 严格局部极小。
]

#note("凸情形：驻点 = 全局极小点")[
  设 $f$ 可微且凸，$nabla f(x^*) = 0$。由一阶下界，对任意 $y$：
  $ f(y) >= f(x^*) + nabla f(x^*)^T(y - x^*) = f(x^*). $
  故 $x^*$ 是全局极小点。线性最小二乘 $f(x) = 1/2||A x - b||^2$ 的驻点满足正规方程，因此其任意驻点都是全局最小二乘解。
]

#example("相位恢复的非凸性与二阶条件（07 讲义第 11 页）", question: [
  #strong[题目：] 给定测量向量 $a_i in RR^n$ 和幅值 $b_i approx |a_i^T x_"true"|$。对实数相位恢复目标 $f(x)=sum_(i=1)^m ((a_i^T x)^2-b_i^2)^2$，求梯度和 Hessian。若某个 $b_i a_i!=0$，判断原点是否为驻点、局部极小点，并说明函数是否凸。
])[
  #strong[解：] 令 $u_i = a_i^T x$，可算
  $ nabla f(x) = 4 sum_i (u_i^2 - b_i^2) u_i a_i, quad nabla^2 f(x) = 4 sum_i (3u_i^2 - b_i^2) a_i a_i^T. $
  $x = 0$ 是驻点（$u_i = 0$）#linebreak() 若某个 $b_i a_i != 0$，则 $nabla^2 f(0) = -4 sum_i b_i^2 a_i a_i^T$ 有负特征值，故 $x = 0$ 不是局部极小（二阶必要条件排除）。这展示“驻点不等于极小点”。 该点存在负曲率，故目标非凸。
]

=== 拉格朗日对偶

#defn("约束优化问题与拉格朗日函数")[
  一般约束问题：
  $ min_(x in D) f(x) quad "s.t." quad c_i(x) <= 0 (i in I, |I| = m), quad c_i(x) = 0 (i in E, |E| = p), $
  可行域 $X = {x in D | c_i(x) <= 0 (i in I), c_i(x) = 0 (i in E)}$，最优值 $p^*$。
  #linebreak()
  拉格朗日函数 $L: D times RR_+^m times RR^p -> RR$：
  $ L(x, lambda, nu) = f(x) + sum_(i in I) lambda_i c_i(x) + sum_(i in E) nu_i c_i(x), quad lambda >= 0. $
  $lambda_i$ 为不等式约束乘子（要求非负），$nu_i$ 为等式约束乘子（自由）。
  #linebreak()
  对偶函数 $g(lambda, nu) = inf_(x in D) L(x, lambda, nu)$#linebreak() 对偶问题
  $ sup_(lambda >= 0, nu) g(lambda, nu), quad d^* = "对偶最优值". $
]

#thm("弱对偶与对偶函数凹性")[
  + #strong[弱对偶]：若 $lambda >= 0$，则 $g(lambda, nu) <= p^*$。因此每个对偶可行解给出原问题最优值的一个下界#linebreak() 对偶间隙 $p^* - d^* >= 0$。
  + #strong[对偶函数是凹函数]：固定 $x$ 时 $L(x, (lambda, nu))$ 关于 $(lambda, nu)$ 仿射#linebreak() 逐点下确界（仿射函数的 inf）是凹函数，故 $g$ 凹，$dom g$ 凸#linebreak()
    对偶问题是凸优化问题（即使原问题非凸）。
  + #strong[对偶可行域]：$dom g = {(lambda, nu) | lambda >= 0, g(lambda, nu) > -infinity}$。
]
#proofidea("弱对偶证明", core: true)[
  设 $tilde(x) in X$ 是任一原可行点。由于 $lambda >= 0$，$c_i(tilde(x)) <= 0$，$c_i(tilde(x)) = 0$（等式），
  $ L(tilde(x), lambda, nu) = f(tilde(x)) + sum lambda_i c_i(tilde(x)) + sum nu_i c_i(tilde(x)) <= f(tilde(x)). $
  于是 $g(lambda, nu) = inf_x L <= L(tilde(x), lambda, nu) <= f(tilde(x))$#linebreak() 对 $tilde(x) in X$ 取下确界得 $g <= p^*$。
]

#example("标准形线性规划的对偶推导（07 讲义第 18–22 页）", question: [
  #strong[题目：] 给定 $A in RR^(m times n), b in RR^m,c in RR^n$，对标准形线性规划 $min c^T x$，约束 $A x=b,x>=0$，写出拉格朗日函数，推导对偶并说明等式乘子换号后的形式。
])[
  #strong[解：] 引入 $lambda >= 0$（非负约束）与 $nu$（等式约束）：
  $ L(x, lambda, nu) = c^T x + nu^T(A x - b) - lambda^T x = -b^T nu + (c + A^T nu - lambda)^T x. $
  关于 $x$ 线性，$g(lambda, nu) = cases(-b^T nu & A^T nu - lambda + c = 0, -infinity & "否则")$。
  对偶问题 $max_(lambda >= 0, nu) -b^T nu$ s.t. $A^T nu - lambda + c = 0$，消去 $lambda = A^T nu + c >= 0$：
  $ max_nu -b^T nu quad "s.t." quad A^T nu + c >= 0 quad ("等价" max_y b^T y "s.t." A^T y <= c, y = -nu). $
  #linebreak()
  弱对偶直接验证：对任意原可行 $x$ 与对偶可行 $nu$（$A^T nu + c >= 0$），
  $ 0 <= x^T(A^T nu + c) = (A x)^T nu + c^T x = b^T nu + c^T x => c^T x >= -b^T nu. $
]

#thm("线性规划的强对偶与双重对偶")[
  + #strong[强对偶]：若线性规划原问题或对偶问题有有限最优值，则两者都取得最优解且 $p^* = d^*$。
    常用充分条件：原问题与对偶问题都可行（任一原始可行 $x_0$ 与对偶可行 $y_0$ 给 $b^T y_0 <= d^* <= p^* <= c^T x_0$）。
  + #strong[状态表]：一方有限最优 ⇒ 另一方也有限且相等#linebreak() 一方无界 ⇒ 另一方不可行#linebreak() 双方都不可行也可能（原 $min_(x>=0) -x_2$ s.t. $x_1 = -1$ 与对偶 $max -y$ s.t. $y <= 0, 0 <= -1$ 都不可行）。
  + #strong[双重对偶]：对偶问题 $max_y b^T y$ s.t. $A^T y <= c$ 再取对偶回到原问题 $min c^T x$ s.t. $A x = b, x >= 0$。
]

#thm("Slater 条件与一般凸问题的强对偶")[
  考虑标准凸问题 $min f(x)$ s.t. $c_i(x) <= 0$（$i=1,dots,m$），$A x = b$。若存在 $bar(x) in op("int") D$ 使
  $ A bar(x) = b, quad c_i(bar(x)) < 0 ("对非仿射凸 " c_i), quad c_i(bar(x)) <= 0 ("对仿射 " c_i), $
  则称 Slater 条件成立。在 Slater 条件下 $d^* = p^*$#linebreak() 若 $p^*$ 有限，对偶最优值可达。
  #linebreak()
  线性规划约束全为仿射且 $D = RR^n$，任一可行点都满足（弱化的 Slater 条件）#linebreak() 对不等式形式 LP $min c^T x$ s.t. $A x <= b$，若有严格可行点 $A tilde(x) < b$ 则强对偶，否则至少一方可行时最优值在扩展实数意义下相等。
]

#example("ℓ1 正则化（LASSO）的对偶（07 讲义第 28–29 页）", question: [
  #strong[题目：] 设 $A in RR^(m times n),b in RR^m,mu>=0$。对 $min_(x in RR^n) 1/2||A x-b||_2^2+mu ||x||_1$ 引入残差 $r=A x-b$，推导对偶函数、有效定义域和对偶问题，判断强对偶是否成立。
])[
  #strong[解：] 引入 $r = A x - b$（约束 $r - A x + b = 0$），乘子 $lambda in RR^m$：
  $ L(x, r, lambda) = b^T lambda + (1/2||r||^2 + lambda^T r) + (mu ||x||_1 - (A^T lambda)^T x). $
  对 $r$ 配方：$1/2||r||^2 + lambda^T r = 1/2||r + lambda||^2 - 1/2||lambda||^2$，$r$ 最小在 $r = -lambda$。
  令 $w = A^T lambda$，对 $x$ 项：
  $ inf_x (mu ||x||_1 - w^T x) = cases(0 & ||w||_infinity <= mu, -infinity & "否则") $
  （$||w||_infinity <= mu$ 时 $w^T x <= ||w||_infinity ||x||_1$#linebreak() 否则取 $x_i = t op("sgn")(w_i)$ 使 $-> -infinity$）。
  #linebreak()
  对偶函数 $g(lambda) = cases(b^T lambda - 1/2||lambda||^2 & ||A^T lambda||_infinity <= mu, -infinity & "否则")$#linebreak()
  对偶问题
  $ max_lambda b^T lambda - 1/2||lambda||_2^2 quad "s.t." quad ||A^T lambda||_infinity <= mu. $
  Slater 成立（目标凸、约束仿射，$(x, r) = (0, -b)$ 可行），强对偶 $p^* = d^*$。
]

#method("求对偶问题的标准步骤")[
  + #strong[写 $L$]：目标 + 不等式约束乘子 $lambda >= 0$ + 等式约束乘子 $nu$（自由）#linebreak() 自由变量的处理：若变量有非负约束，乘子 $lambda >= 0$ 并注意符号。
  + #strong[求 $g(lambda, nu) = inf_x L$]：对 $x$ 无约束下确界。若 $L$ 关于 $x$ 线性且系数非零，$inf = -infinity$#linebreak() 系数为零时 $g$ 等于剩余常数项。若关于 $x$ 二次正定，配方求最小点代入。
  + #strong[写对偶问题]：$max g$ s.t. $lambda >= 0$（以及使 $g > -infinity$ 的约束）。
  + #strong[检查]：$g(lambda, nu) <= p^*$ 对任意可行乘子成立#linebreak() 若原问题是 LP，对照标准对偶表（$min$ / $max$、约束方向、变量符号）。
  + #strong[常见对偶范数]：$||dot||_1$ 的对偶是 $||dot||_infinity$，$||dot||_infinity$ 的对偶是 $||dot||_1$，$||dot||_2$ 自对偶#linebreak() $inf_x (||x|| - y^T x) = 0$ 若 $||y||_* <= 1$，否则 $-infinity$。
]

#example("四个基本对偶问题（作业 11.1）", question: [
  #strong[题目：] 计算下列优化问题的对偶问题，变量均为 $x in RR^n$，前三问 $A in RR^(m times n), b in RR^m$。
  #linebreak() (a) $min ||x||_1$，约束 $A x=b$。 (b) $min ||A x-b||_1$。 (c) $min ||A x-b||_infinity$。
  #linebreak() (d) $min (x^T A x+2 b^T x)$，约束 $||x||_2^2<=1$，其中 $A$ 为 $n$ 阶实对称正定矩阵，$b in RR^n$。
])[
  #strong[解：] (a) $min ||x||_1$ s.t. $A x = b$。$L = ||x||_1 + lambda^T(b - A x)$，对偶
  $ max b^T lambda $ s.t. $||A^T lambda||_infinity <= 1$。
  #linebreak()
  (b) $min ||A x - b||_1$。引入 $z = b - A x$，$L = ||z||_1 + lambda^T(b - A x - z)$，对偶
  $ max b^T lambda $ s.t. $A^T lambda = 0$，$||lambda||_infinity <= 1$。
  #linebreak()
  (c) $min ||A x - b||_infinity$。同理 $L = ||z||_infinity + lambda^T(b - A x - z)$，对偶
  $ max b^T lambda $ s.t. $A^T lambda = 0$，$||lambda||_1 <= 1$。
  #linebreak()
  (d) $min x^T A x + 2 b^T x$ s.t. $||x||_2^2 <= 1$，$A > 0$。$L = x^T A x + 2 b^T x + lambda(x^T x - 1) = x^T(A + lambda I)x + 2 b^T x - lambda$，$lambda >= 0$。
  最小点 $x(lambda) = -(A + lambda I)^(-1) b$，$g(lambda) = -b^T(A + lambda I)^(-1) b - lambda$。对偶 $max_(lambda >= 0) [-b^T(A+lambda I)^(-1)b - lambda]$#linebreak() Slater 成立（$x=0$ 严格可行），强对偶。
]

=== 次梯度与 KKT 条件

#defn("次梯度与次微分")[
  设 $h$ 为凸函数，$x in dom h$。若向量 $s$ 满足
  $ h(y) >= h(x) + s^T(y - x) quad (forall y in dom h), $
  则称 $s$ 为 $h$ 在 $x$ 处的#strong[次梯度]，所有次梯度构成#strong[次微分] $partial h(x)$。
  #linebreak()
  例：$h(x) = |x|$，在 0 处 $|y| >= s y$ 对所有 $y$ 成立 $<=> -1 <= s <= 1$，故 $partial |x|(0) = [-1, 1]$#linebreak() $x != 0$ 时 $partial h(x) = {op("sgn")(x)}$。
  #linebreak()
  关键性质：$0 in partial h(x) <==> x$ 是 $h$ 的全局极小点（取 $s = 0$，定义不等式变成 $h(y) >= h(x)$）。
  若 $h$ 在 $x$ 邻域可微，则 $partial h(x) = {nabla h(x)}$（梯度是唯一次梯度）。
]

#thm("凸优化问题的 KKT 条件（一阶充要条件）")[
  考虑凸问题
  $ min_(x in D) f(x) quad "s.t." quad c_i(x) <= 0 (i=1,dots,m), quad A x = b, $
  其中 $f, c_i$ 凸（$dom c_i = RR^n$，$A in RR^(p times n)$），$D = dom f$，可行域 $X$。
  拉格朗日函数 $L(x, lambda, nu) = f(x) + sum_(i=1)^m lambda_i c_i(x) + nu^T(A x - b)$。
  #linebreak()
  若凸问题满足 Slater 条件，则 $x^*$ 与 $(lambda^*, nu^*)$ 分别是原问题与对偶问题最优解，当且仅当满足 KKT 条件：
  + #strong[驻点条件]：$0 in partial f(x^*) + sum_(i=1)^m lambda_i^* partial c_i(x^*) + A^T nu^*$（可微时 $nabla f(x^*) + sum lambda_i^* nabla c_i(x^*) + A^T nu^* = 0$）
  + #strong[原始可行]：$x^* in D$，$A x^* = b$，$c_i(x^*) <= 0$
  + #strong[对偶可行（乘子可行）]：$lambda_i^* >= 0$，$nu^* in RR^p$
  + #strong[互补松弛]：$lambda_i^* c_i(x^*) = 0$（$i = 1, dots, m$）。
  #linebreak()
  对凸问题：#hl[KKT 是最优的充要条件]#linebreak() 非凸问题中 KKT 只是必要条件。满足 Slater 时每个最优点都有相应乘子。
]
#proofidea("KKT 充分性证明", core: true)[
  设 $(x^*, lambda^*, nu^*)$ 满足 KKT。由驻点条件，$x^*$ 最小化凸函数 $L(dot, lambda^*, nu^*)$（因为 $0 in partial_x L$ 是凸函数全局极小条件），故
  $ g(lambda^*, nu^*) = inf_x L(x, lambda^*, nu^*) = L(x^*, lambda^*, nu^*). $
  由原始可行与互补松弛，$L(x^*, lambda^*, nu^*) = f(x^*) + sum lambda_i^* c_i(x^*) + (nu^*)^T(A x^* - b) = f(x^*)$。
  再由弱对偶，$f(x^*) >= p^* >= d^* >= g(lambda^*, nu^*) = f(x^*)$，所有不等式取等，故 $x^*$、$(lambda^*, nu^*)$ 最优且无对偶间隙。
]
#proofidea("KKT 必要性证明")[
  设 $x^*$ 原问题最优。Slater 条件保证强对偶，存在对偶最优 $(lambda^*, nu^*)$ 使 $g(lambda^*, nu^*) = p^*$。
  由弱对偶与定义：
  $ f(x^*) = g(lambda^*, nu^*) <= L(x^*, lambda^*, nu^*) <= f(x^*) + sum lambda_i^* c_i(x^*) <= f(x^*). $
  中间各项必须取等：$x^*$ 最小化 $L(dot, lambda^*, nu^*)$ 给驻点条件#linebreak() $sum lambda_i^* c_i(x^*) = 0$ 且每项 $lambda_i^* c_i(x^*) <= 0$，逐项为零给互补松弛。
]

#warn("有效约束的乘子可以为 0")[
  KKT 互补松弛 $lambda_i c_i(x^*) = 0$ 只说明“$lambda_i > 0 => c_i(x^*) = 0$”，反过来不成立。
  约束取等（有效）时乘子可以为零#linebreak() 例如 $min 1/2(x-1)^2$ s.t. $0 <= x <= 1$，无约束最优 $x^* = 1$ 正好落在边界上，
  $x^* = 1$ 处 $x-1 <= 0$ 取等，但对应乘子 $lambda_2 = 0$（两个乘子均为 0）。只有严格互补或满足一定条件时，有效约束才对应正乘子。
]

#example("投影到仿射空间（07 讲义第 38 页）", question: [
  #strong[题目：] 给定满行秩矩阵 $A in RR^(m times n)$、$b in RR^m$、$y in RR^n$，求 $y$ 在仿射空间 $A x=b$ 上的欧氏投影。以距离平方的一半为目标，列出 KKT 条件并求乘子及投影点。
])[
  #strong[解：] $L(x, nu) = 1/2||x - y||_2^2 + nu^T(A x - b)$，$nabla_x L = x - y + A^T nu = 0$。
  KKT：$x^* = y - A^T nu^*$，$A x^* = b$ ⇒ $A y - A A^T nu^* = b$ ⇒ $nu^* = (A A^T)^(-1)(A y - b)$，
  $ x^* = y - A^T(A A^T)^(-1)(A y - b). $
  这是 $y$ 到仿射集 ${x | A x = b}$ 的正交投影#linebreak() Slater 成立（约束仿射），KKT 充要。
]

#example("等式约束与非负约束凸问题的最优性（作业 10.5 / 10.6）", question: [
  #strong[题目：] 设 $f_0$ 是开凸集上的可微凸函数，$x^* in dom f_0$。证明：(1) 在 $A x=b$ 下，$x^*$ 最优当且仅当 $A x^*=b$ 且存在 $nu$ 使 $nabla f_0(x^*)+A^T nu=0$。(2) 在 $x>=0$ 下，$x^*$ 最优当且仅当 $x^*>=0$，梯度在零分量处非负，在正分量处为零。
])[
  #strong[解：]
  + 等式约束 $min f_0(x)$ s.t. $A x = b$：$x^*$ 最优 $<=>$ 存在 $nu$ 使 $A x^* = b$ 且 $nabla f_0(x^*) + A^T nu = 0$。
    必要性：对任意 $d in ker A$，当 $|t|$ 充分小时 $x^* + t d$ 可行，$t = 0$ 是极小点，故 $nabla f_0(x^*)^T d = 0$，即 $nabla f_0(x^*) in (ker A)^perp = op("range")(A^T)$，存在 $nu$ 使 $nabla f_0(x^*) = -A^T nu$。
    充分性：对任意可行 $y$，$f_0(y) >= f_0(x^*) + nabla f_0(x^*)^T(y - x^*) = f_0(x^*) - nu^T A(y - x^*) = f_0(x^*)$。
  + 非负约束 $min f_0(x)$ s.t. $x >= 0$：$x^*$ 最优 $<=>$ $x^* >= 0$ 且 $(nabla f_0(x^*))_i >= 0$（$x_i^* = 0$），$(nabla f_0(x^*))_i = 0$（$x_i^* > 0$）。
  必要性：零分量只能向正方向微移，故对应偏导非负。正分量可向两侧微移，故偏导为零。充分性：对每个可行 $y$ 均有 $nabla f_0(x^*)^T(y-x^*)>=0$，由凸函数切平面下界得证。
]

== 梯度下降算法、线搜索与 LASSO 光滑化
#block(sticky: true, below: 4pt)[#text(fill: teal, weight: "bold")[先看]　先确认下降方向，再用光滑上界或回溯选步长]

=== 线搜索与 Armijo 准则

#defn("线搜索与下降方向")[
  对无约束问题 $min f(x)$，给定当前点 $x_k$ 和方向 $d_k$，令
  $ phi_k(alpha) = f(x_k + alpha d_k). $
  #strong[精确线搜索]：$alpha_k = op("argmin")_(alpha > 0) phi_k(alpha)$，$x_(k+1) = x_k + alpha_k d_k$。
  一阶展开：$phi_k(alpha) = f(x_k) + alpha nabla f(x_k)^T d_k + o(alpha)$。若 $nabla f(x_k)^T d_k < 0$，则 $d_k$ 是下降方向，充分小的 $alpha > 0$ 使 $phi_k(alpha) < phi_k(0)$。
  #linebreak()
  只要求“函数值下降”并不够：可以构造 $x_k$ 每步函数值严格下降但点列收敛到非极小点，或步长过小导致收敛极慢。
  需要定量准则保证“充分下降”。
]

#defn("Armijo 准则与回溯法")[
  设 $d_k$ 是下降方向，$c_1 in (0, 1)$。若
  $ f(x_k + alpha d_k) <= f(x_k) + c_1 alpha nabla f(x_k)^T d_k, $
  则称步长 $alpha$ 满足 #strong[Armijo 准则]。等价地，实际下降量至少达到一阶预测下降量的 $c_1$ 倍：
  $ f(x_k) - f(x_k + alpha d_k) >= c_1 (-alpha nabla f(x_k)^T d_k) > 0. $
  #linebreak()
  #strong[回溯线搜索（Armijo backtracking）]：取 $c_1, gamma in (0, 1)$，初始试探步长 $hat(alpha) > 0$#linebreak()
  令 $alpha <- hat(alpha)$#linebreak() 当 $phi_k(alpha) > phi_k(0) + c_1 alpha nabla f(x_k)^T d_k$ 时，令 $alpha <- gamma alpha$#linebreak()
  接受第一个满足 Armijo 的 $alpha$ 作为 $alpha_k$，更新 $x_(k+1) = x_k + alpha_k d_k$。
]
#proofidea("回溯为什么有限次停止")[
  由可微性，$phi_k(alpha) = phi_k(0) + alpha nabla f(x_k)^T d_k + o(alpha)$。考察
  $ (phi_k(alpha) - phi_k(0) - c_1 alpha nabla f(x_k)^T d_k)/(alpha) -> (1 - c_1) nabla f(x_k)^T d_k < 0 quad (alpha -> 0+). $
  故对充分小的正 $alpha$，分子为负，即满足 Armijo。又 $hat(alpha) gamma^j -> 0$，有限次回退后必然接受。
  #linebreak()
  注意：Armijo 只限制步长不能#key[过大]（$alpha$ 太大导致下降不足会被拒绝），并不排除#key[过小]的步长#linebreak() 回溯法因为从固定 $hat(alpha)$ 开始、只在失败时缩小，保证接受步长不会无故太小。
]

#example("Armijo 准则验证（f(x) = x²）", question: [
  #strong[题目：] 设 $f(x)=x^2$，在 $x!=0$ 取方向 $d=-sgn(x)$。对 $0<c_1<1$，求满足 Armijo 条件的正步长范围。若 $c_1=1/2$、初始步长为 $3|x|$、回退因子为 $1/2$，求回退次数和接受步长。
])[
  #strong[解：] $f'(x) d = 2x(-op("sign")(x)) = -2|x|$。试探步长 $alpha > 0$：
  实际下降量 $f(x) - f(x + alpha d) = |x|^2 - (|x| - alpha)^2 = 2|x|alpha - alpha^2$#linebreak()
  一阶预测下降量 $-alpha f'(x) d = 2|x|alpha$。Armijo 条件：
  $ 2|x|alpha - alpha^2 >= c_1 (2|x|alpha) <==> 0 < alpha <= 2(1 - c_1)|x|. $
  取 $c_1 = 1/2$ 时要求 $alpha <= |x|$#linebreak() 若 $hat(alpha)$ 太大则回退（例如 $hat(alpha) = 3|x|$、$gamma = 1/2$ 时两次回退接受 $3/4|x|$）。
  同时也能看到：任何足够小的正步长都满足 Armijo。
]

=== $L$-光滑性与梯度下降收敛性

#defn("L-光滑函数")[
  给定 $L > 0$。若可微函数 $f: RR^n -> RR$ 的梯度满足
  $ ||nabla f(x) - nabla f(y)||_2 <= L ||x - y||_2 quad (forall x, y in RR^n), $
  则称 $f$ 为 #strong[$L$-光滑函数]（梯度 $L$-利普希茨连续）。
]

#thm("二次上界（descent lemma）")[
  若 $f$ 为 $L$-光滑，则对所有 $x, y$：
  $ f(y) <= f(x) + nabla f(x)^T(y - x) + L/2 ||y - x||_2^2. $
]
#proofidea("二次上界证明")[
  令 $h = y - x$，$psi(t) = f(x + t h)$，$t in [0, 1]$。由微积分基本定理 / 链式法则，
  $ f(y) - f(x) = integral_0^1 nabla f(x + t h)^T h dif t. $
  减去 $nabla f(x)^T h = integral_0^1 nabla f(x)^T h dif t$，取范数用 Cauchy–Schwarz 与 $L$-光滑：
  $ |f(y) - f(x) - nabla f(x)^T h| <= integral_0^1 ||nabla f(x + t h) - nabla f(x)||_2 ||h||_2 dif t <= integral_0^1 L t ||h||_2^2 dif t = L/2 ||h||_2^2. $
]

#thm("梯度下降的一步下降量")[
  对 $x_(k+1) = x_k - alpha_k nabla f(x_k)$，由二次上界取 $y = x - alpha nabla f(x)$：
  $ f(x - alpha nabla f(x)) <= f(x) - alpha (1 - (L alpha)/2) ||nabla f(x)||_2^2. $
  当 $0 < alpha < 2/L$ 且 $nabla f(x) != 0$ 时目标值严格下降#linebreak() 若 $0 < alpha <= 1/L$，则
  $ f(x - alpha nabla f(x)) <= f(x) - alpha/2 ||nabla f(x)||_2^2. $
]

#thm("回退步长下界与共同下降估计")[
  在二次上界中取 $x = x_k, y = x_k + alpha d_k$，得
  $ phi_k(alpha) <= phi_k(0) + alpha nabla f(x_k)^T d_k + (L alpha^2)/2 ||d_k||^2. $
  因此所有满足
  $ 0 < alpha <= bar(alpha)_k = (2(1 - c_1)(-nabla f(x_k)^T d_k))/(L ||d_k||^2) $
  的步长都通过 Armijo。回溯法首次接受时要么 $alpha_k = hat(alpha)$，要么上一次 $alpha_k/gamma$ 未通过，故 $alpha_k/gamma > bar(alpha)_k$，于是
  $ alpha_k >= min{hat(alpha), gamma bar(alpha)_k}. $
  对 $d_k = -nabla f(x_k)$，$bar(alpha)_k = 2(1 - c_1)/L$，于是取固定步长 $0 < alpha <= 1/L$ 或 Armijo 回退（$c_1 in (0,1)$）都有统一下界
  $ alpha_k >= alpha_min > 0 quad ("固定步长: " alpha_min = alpha, quad "回退: " alpha_min = min{hat(alpha), 2 gamma(1-c_1)/L}), $
  固定步长或回退参数 $c_1>=1/2$ 时每步满足下式。若 $c_1<1/2$，回退法把下式的 $1/2$ 改成 $c_1$
  $ f(x_(k+1)) <= f(x_k) - (alpha_k)/2 ||nabla f(x_k)||_2^2 <= f(x_k) - (alpha_min)/2 ||nabla f(x_k)||_2^2. $
]

#thm("非凸、凸、强凸情形的收敛结论")[
  设 $f: RR^n -> RR$ 为 $L$-光滑，梯度下降取固定步长 $0 < alpha <= 1/L$ 或 Armijo 回退（取 $c_1 = 1/2$#linebreak() 一般 $c_1 in (0,1)$ 时把下降量中的 $1/2$ 换成 $c_1$，收缩因子相应变为 $1 - 2 c_1 m alpha_min$）。
  #table(
    columns: (1.2fr, 2.0fr, 1.4fr),
    align: (left, left, left),
    stroke: 0.4pt + rgb("#C9D3E0"),
    fill: (_, y) => if y == 0 { rgb("#E8EEF6") },
    table.header([附加假设], [收敛结论], [ $epsilon$-精度复杂度]),
    [非凸，下有界], [$||nabla f(x_k)||_2 -> 0$#linebreak() $min_(0 <= j < k) ||nabla f(x_j)||_2^2 = O(1/k)$], [$O(1/epsilon)$（梯度平方）],
    [凸，极小点 $x^*$ 存在], [$f(x_k) - f^* <= (||x_0 - x^*||_2^2)/(2 k alpha_min) = O(1/k)$], [$O(L(||x_0 - x^*||^2)/epsilon)$],
    [$m$-强凸（$kappa = L/m$）], [$f(x_k) - f^* <= q^k Delta_0$，$q = 1 - m alpha_min$#linebreak() $||x_k - x^*||_2 <= sqrt(2 Delta_0/m) q^(k/2)$], [$O(kappa log(1/epsilon))$],
  )
  #linebreak()
  固定步长取 $1/L$ 时 $q = 1 - m/L = 1 - 1/kappa$#linebreak() 若 $m = L$（$f$ 为二次正定且条件数 1），一步达到最优。
]
#proofidea("凸情形 O(1/k) 证明")[
  凸性给 $f(x_k) - f^* <= nabla f(x_k)^T(x_k - x^*)$。展开距离平方：
  $ ||x_(k+1) - x^*||^2 = ||x_k - x^* - alpha_k nabla f(x_k)||^2 = ||x_k - x^*||^2 - 2 alpha_k nabla f(x_k)^T(x_k - x^*) + alpha_k^2 ||nabla f(x_k)||^2. $
  用共同下降估计 $f(x_(k+1)) <= f(x_k) - (alpha_k)/2 ||nabla f(x_k)||^2$ 与凸性，得
  $ f(x_(k+1)) - f^* <= f(x_k) - f^* - (alpha_k)/2 ||nabla f(x_k)||^2 <= (||x_k - x^*||^2 - ||x_(k+1) - x^*||^2)/(2 alpha_k). $
  由于 $alpha_k >= alpha_min$，对 $i = 0, dots, k-1$ 求和，左边 $>= k(f(x_k) - f^*)$（函数值单调不增），右边 $<= (||x_0 - x^*||^2)/(2 alpha_min)$，故 $f(x_k) - f^* <= (||x_0 - x^*||^2)/(2 k alpha_min)$。
]
#proofidea("强凸情形线性收敛证明")[
  若 $f$ 为 $m$-强凸，则由强凸一阶下界配方：
  $ f(y) >= f(x) + nabla f(x)^T(y - x) + m/2 ||y - x||^2 = f(x) - (||nabla f(x)||^2)/(2m) + m/2 ||y - x + (nabla f(x))/m||^2. $
  对 $y$ 取下确界得 $f(x) - f^* <= (||nabla f(x)||^2)/(2m)$（Polyak–Łojasiewicz 型不等式）。
  结合 $f(x_(k+1)) <= f(x_k) - (alpha_k)/2 ||nabla f(x_k)||^2$ 与 $||nabla f(x_k)||^2 >= 2m(f(x_k) - f^*)$：
  $ Delta_(k+1) <= Delta_k - m alpha_k Delta_k <= (1 - m alpha_min) Delta_k, $ 故 $Delta_k <= (1 - m alpha_min)^k Delta_0$。
]

#example("f(x, y) = x² + 10 y² 的固定步长（08 讲义第 23–24 页）", question: [
  #strong[题目：] 对 $f(x,y)=x^2+10y^2$ 用固定步长 $alpha$ 做梯度下降。求从任意初始点收敛到原点的步长范围。若 $(x_0,y_0)=(10,1)$、$alpha=0.085$，写出两个分量的递推式并说明轨迹为何交替跨过横轴。
])[
  #strong[解：] 梯度 $nabla f = (2x, 20y)^T$，$L = 20$（最大特征值 20），$m = 2$，$kappa = 10$。
  更新 $x_(k+1) = (1 - 2 alpha) x_k$，$y_(k+1) = (1 - 20 alpha) y_k$。
  要从任意初值收敛到 $(0, 0)$，需 $|1 - 2 alpha| < 1$ 且 $|1 - 20 alpha| < 1$，即 $0 < alpha < 0.1$。
  取 $alpha = 0.085$（满足 $0 < alpha < 2/L = 0.1$，但大于保守理论步长 $1/L = 0.05$），两个乘子分别为
  $1 - 2 alpha = 0.83$，$1 - 20 alpha = -0.70$。$x$ 每步乘以 $0.83$，$y$ 每步变号且绝对值乘以 $0.70$。
  从 $(10, 1)$ 出发，$x$ 单调缩小，$y$ 在正负之间交替缩小，均收敛到 $0$。
]

#note("为什么取负梯度方向")[
  考虑单位方向 $||d||_2 = 1$，一阶预测下降量为 $-t nabla f(x_k)^T d$。要最大化它等价于最小化 $nabla f(x_k)^T d$#linebreak()
  由 Cauchy–Schwarz，$nabla f(x_k)^T d >= -||nabla f(x_k)||_2$，等号在 $d = -(nabla f(x_k))/(||nabla f(x_k)||_2)$ 取到。
  把归一化因子并入步长，得 $x_(k+1) = x_k - alpha_k nabla f(x_k)$。
]

#note("LASSO 光滑化（08 讲义第 34–43 页）")[
  LASSO 目标 $f(x) = 1/2||A x - b||_2^2 + mu ||x||_1$，$||x||_1 = sum_i |x_i|$ 在 $x_i = 0$ 不可微。用 Huber 函数逼近绝对值：
  $ l_delta(t) = cases(t^2/(2 delta) & |t| <= delta, |t| - delta/2 & |t| > delta), quad L_delta(x) = sum_(i=1)^n l_delta(x_i), quad f_delta(x) = 1/2||A x - b||^2 + mu L_delta(x). $
  性质：
  + $l_delta in C^1$ 凸，$l_delta'(t) = cases(t/delta & |t| <= delta, op("sign")(t) & |t| > delta)$#linebreak() $|l_delta'(s) - l_delta'(t)| <= (|s - t|)/delta$
  + 一致误差界：$0 <= f(x) - f_delta(x) <= epsilon_delta = mu n delta / 2$#linebreak() 当 $delta -> 0$ 时 $f_delta -> f$
  + 梯度 $nabla f_delta(x) = A^T(A x - b) + mu nabla L_delta(x)$#linebreak() $L = ||A^T A||_2 + mu/delta$（梯度 $L$-光滑）
  + 若 $A$ 满列秩，则 $m = lambda_min(A^T A) > 0$，$f_delta$ 是 $m$-强凸的#linebreak() $A$ 不满列秩时 $f_delta$ 不是强凸（沿核方向 $f_delta(t d) = O(|t|)$）。
  #linebreak()
  求解：对 $f_delta$ 做梯度下降（固定步长 $<= 1/L$ 或 Armijo 回退）。这里 $delta$ 是 Huber 阈值，$Delta_k = f_delta(x_k) - f_delta^*$ 是函数值间隙
  $ Delta_k <= (||x_0 - x_delta^*||^2)/(2 k alpha_min) quad ("凸"), quad Delta_k <= (1 - m alpha_min)^k Delta_0 quad ("满列秩 / 强凸"). $
  由 $f_delta^* <= f^* <= f_delta^* + epsilon_delta$ 与 $f(x_k) <= f_delta(x_k) + epsilon_delta$ 得原目标误差：
  $ 0 <= f(x_k) - f^* <= Delta_k + epsilon_delta. $
  $delta$ 越小，光滑误差 $epsilon_delta$ 越小，但 Lipschitz 常数 $L$ 越大（固定步长 $1/L$ 越小），需要在精度与速度间权衡。
]

#extend("Wolfe 准则、Zoutendijk 与 BB 步长（08 讲义附录）")[
  + #strong[Wolfe 准则]：$0 < c_1 < c_2 < 1$，要求
    $ phi_k(alpha) <= phi_k(0) + c_1 alpha nabla f(x_k)^T d_k quad ("Armijo 充分下降"), $
    $ phi_k'(alpha) >= c_2 nabla f(x_k)^T d_k quad ("曲率条件"). $
    曲率条件防止步长过小#linebreak() Armijo 防止过大。
  + #strong[Zoutendijk 定理]：若 $f$ 下有界、连续可微、梯度 $L$-利普希茨，$d_k$ 为下降方向，$alpha_k$ 满足 Wolfe 准则，则
    $ sum_(k=0)^infinity cos^2 theta_k ||nabla f(x_k)||^2 < +infinity, quad cos theta_k = (-nabla f(x_k)^T d_k)/(||nabla f(x_k)|| ||d_k||). $
    若夹角满足 $theta_k < pi/2 - gamma$（$gamma > 0$ 与 $k$ 无关），则 $nabla f(x_k) -> 0$。收敛速度取决于方向 $d_k$ 的选取。
  + #strong[BB 步长（Barzilai–Borwein）]：记 $s = x_k - x_(k-1)$，$y = nabla f(x_k) - nabla f(x_(k-1))$，用最小二乘拟合 $s approx alpha y$ 或 $y approx alpha^(-1) s$：
    $ alpha_("BB1") = (s^T y)/(y^T y), quad alpha_("BB2") = (s^T s)/(s^T y). $
    对正定二次函数 $s^T y > 0$#linebreak() BB 步长常配合非单调线搜索，实际比固定步长快。
]

#method("梯度下降 / 线搜索计算题步骤")[
  + #strong[Armijo 验证]：算 $phi(0) = f(x_k)$、$nabla f(x_k)^T d_k$、$phi(alpha)$#linebreak() 比较 $phi(alpha) <= phi(0) + c_1 alpha nabla f^T d$#linebreak() 不满足则 $alpha <- gamma alpha$ 继续。
  + #strong[求 Lipschitz / 强凸常数]：二次函数 $f = 1/2 x^T Q x + q^T x + r$：$L = lambda_max(Q)$，$m = lambda_min(Q)$（若 $Q > 0$）#linebreak() 一般函数求 Hessian 最大 / 最小特征值上界。
  + #strong[收敛速度 / 复杂度]：凸 $f(x_k)-f^* <= (||x_0 - x^*||^2)/(2k alpha_min)$#linebreak() 强凸 $<= (1 - m alpha_min)^k Delta_0$#linebreak() 给定 $epsilon$ 解 $k$。
  + #strong[检查]：步长是否满足 $alpha <= 1/L$（固定）或回退后是否满足 Armijo#linebreak() 梯度范数是否下降#linebreak() 函数值单调不增（回溯法保证）。
]



#warn("第八章高频易错清单")[
  + 凸集定义中 $theta in [0,1]$（仿射集 $theta in RR$#linebreak() 锥组合不要求和为 1，只要求 $theta_i >= 0$）。
  + 证明“$S$ 是凸集”要任取 $x, y in S$ 与 $theta in [0,1]$#linebreak() 只举一个例子不够#linebreak() 反例只需找一组违反的点。
  + 凸函数二阶条件 $nabla^2 f >= 0$ 是#key[对所有 $x in dom f$]，不是只在一点#linebreak() $nabla^2 f > 0$ 是严格凸的充分不必要条件（如 $x^4$ 在 0 处二阶导为 0 但严格凸）。
  + 凹函数是 $-f$ 凸，二阶条件 $nabla^2 f <= 0$#linebreak() 几何平均、$log x$、$p in (0,1)$ 的幂是凹不是凸。
  + 强凸定义 1 与定义 2 只对 2-范数（内积诱导范数）等价#linebreak() 一般范数不等价。
  + 凸问题最优性条件 $nabla f(x)^T(y-x) >= 0$ 中 $y$ 遍历整个可行域#linebreak() 无约束时才简化为 $nabla f = 0$#linebreak() 等式约束引入 $nu$ 使 $nabla f + A^T nu = 0$（符号别丢）。
  + LP 对偶的符号：原 $min c^T x$ s.t. $A x = b, x >= 0$，对偶 $max b^T y$ s.t. $A^T y <= c$（这是把 $-b^T nu$ 写成 $b^T y$，$y = -nu$）#linebreak() 若用 $nu$ 形式则是 $max -b^T nu$ s.t. $A^T nu + c >= 0$。两种写法都对，别混。
  + 弱对偶对#key[任何]约束问题都成立（$lambda >= 0$）#linebreak() 强对偶需要条件（LP 可行 / 凸问题 Slater）。Slater 要求非仿射凸不等式严格 $< 0$，仿射约束只需可行。
  + 非凸局部最优点在适当约束资格下满足 KKT，不能反过来用“满足 KKT ⇒ 全局最优”#linebreak() 凸问题满足 KKT 即充分，Slater 是保证必要性的一种条件。
  + KKT 的互补松弛是 $lambda_i c_i(x) = 0$（每个 $i$），且 $lambda_i >= 0, c_i(x) <= 0$#linebreak() 不是 $sum lambda_i c_i = 0$ 单独。
  + 对偶函数 $g$ 是凹函数（不是凸），对偶问题是凸优化#linebreak() $g = inf_x L$，不是 $min$（可能取不到）。
  + LP 标准形中自由变量拆成 $x = x^+ - x^-$ 会引入相关性（$x^+, x^-$ 不能同时非零，但 LP 允许），目标系数相反#linebreak() 松弛变量只对不等式约束 $G x <= e$ 加 $s = e - G x >= 0$。
  + SDP 松弛：QCQP 中 $X = x x^T$ 松弛为 $X >= 0$ 时还要 $tilde(X)_(n+1,n+1) = 1$（齐次坐标）#linebreak() SDP 松弛给出的是下界，不保证秩 1，因此不直接等于原问题最优值。
  + 梯度下降 $L$-光滑：步长 $alpha <= 1/L$ 保证下降#linebreak() $alpha = 1/L$ 是理论常用#linebreak() Armijo 回退只保证步长不太大，不保证不太小（需要初始步长 / 回退规则给下界）。
  + 强凸 + $L$-光滑：$m <= L$，$kappa = L/m$#linebreak() $m = L$ 时一步到最优#linebreak() 复杂度 $O(kappa log(1/epsilon))$，不要写成 $O(sqrt(kappa))$（后者是 CG 解线性方程组）。
  + LASSO 目标包含不可微的 $||x||_1$#linebreak() Huber 光滑化后 $l_delta$ 是 $C^1$ 凸但二阶导在 $|t|=delta$ 处跳变#linebreak() 光滑误差 $epsilon_delta = mu n delta / 2$，目标误差 $<= Delta_k + epsilon_delta$。
]

#recap("H", [优化], [优化 1–8 判定、9–14 建模、15–20 最优性，作业代表题 6、7],
  [先化简约束。无约束看驻点与曲率，凸约束用 KKT。只要证明最优时，原对偶等值也可直接结束],
  [写 $c_i<=0$，乘子非负。列驻点、原可行、对偶可行、互补松弛，再按活跃集分支],
  [代回原约束，不要只验变换后的模型。检查乘子符号和目标值，说明用了什么充分条件],
  [若另有更优点，连接两点。凸性使线段上靠近局部极小点的点也更优，产生矛盾],
  [$x^4$ 和 $-x^4$ 在原点的一、二阶导数相同，极值类型相反。半正定不足以判一般驻点],
  ([$min_(0<=x<=1) (x-3)^2/2$ 的解？], [该点梯度？], [上界乘子？], [下界乘子？], [把 3 改成 1，上界仍有效吗，乘子多少？]),
  [① 1　② $-2$　③ 2　④ 0　⑤ 仍有效，乘子为 0],
) <endH>
