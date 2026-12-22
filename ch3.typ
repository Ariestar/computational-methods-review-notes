#import "template.typ": *

= 第三章 线性方程组迭代法：Jacobi、Gauss–Seidel 与 SOR <beginC>
#import "review.typ": start, recap
#start("C", [怎么判断对任意初值都收敛？], [分裂矩阵 → 写新旧分量 → 谱半径 → 停机], [三角求解、特征值], [Jacobi、GS、SOR], [误差递推与 SOR 必要条件], [充分条件为何不能反用])

#exam("本章重点分级")[
  #table(
    columns: (1.6fr, 0.6fr, 2.4fr),
    align: (left, center, left),
    stroke: 0.4pt + rgb("#C9D3E0"),
    fill: (_, y) => if y == 0 { rgb("#E8EEF6") },
    table.header([知识点], [等级], [常见考法]),
    [迭代格式与矩阵形式], [★★★], [写 Jacobi / GS / SOR 迭代矩阵与分量格式],
    [收敛充要条件 $rho(B) < 1$], [★★★], [算特征值 / 谱半径判收敛#linebreak() 证明题],
    [充分条件 $||B|| < 1$ 与误差估计], [★★★], [用范数判收敛#linebreak() 估计迭代次数],
    [严格对角占优], [★★★], [判 Jacobi / GS 收敛#linebreak() 证明],
    [可约 / 不可约、对角占优], [★★], [概念辨析#linebreak() 不可约对角占优收敛],
    [SOR 收敛条件], [★★★], [ $0 < omega < 2$ 必要#linebreak() SPD + $0<omega<2$ 充分],
    [三种方法比较], [★★], [反例：Jacobi 与 GS 无必然强弱#linebreak() $rho=0$ 有限步终止],
  )
]


== 基本迭代格式
#block(sticky: true, below: 4pt)[#text(fill: teal, weight: "bold")[先看]　同一轮是否使用新分量，决定 Jacobi 与 GS 的区别]

#defn("迭代法与矩阵分裂")[
  把 $A$ 分裂为 $A = M - N$（要求 $M$ 容易求逆，如对角、下三角），则
  $ A x = b <==> M x = N x + b <==> x = M^(-1) N x + M^(-1) b. $
  记 $B = M^(-1) N$，$f = M^(-1) b$，构造迭代
  $ x_(k+1) = B x_k + f, quad k = 0, 1, 2, dots. $
  若 $A x = b$ 与 $x = B x + f$ 同解且迭代收敛，则极限 $x^*$ 必满足 $x^* = B x^* + f <==> A x^* = b$。
  #linebreak()
  设 $A = D + L + U$，其中 $D = op("diag")(a_(1 1), dots, a_(n n))$（设 $a_(i i) != 0$），
  $L$ 是 $A$ 的严格下三角部分（保留元素符号），$U$ 是严格上三角部分。
]

#defn("Jacobi 迭代")[
  取 $M = D$，$N = -(L + U)$，即只把对角部分移到左边：
  $ D x_(k+1) = -(L + U) x_k + b. $
  迭代矩阵与常数项：
  $ B_J = -D^(-1)(L + U), quad f_J = D^(-1) b. $
  分量形式（$i = 1, dots, n$）：
  $ x_i^((k+1)) = (b_i - sum_(j != i) a_(i j) x_j^((k)))/(a_(i i)) = (b_i - sum_(j < i) a_(i j) x_j^((k)) - sum_(j > i) a_(i j) x_j^((k)))/(a_(i i)). $
  Jacobi 每次更新第 $i$ 个分量时，所有其他分量都用#strong[旧值] $x^((k))$，因此适合并行#linebreak() 需要保存旧、新两组向量（$2n$ 个浮点数）。
]

#defn("Gauss–Seidel（GS）迭代")[
  取 $M = D + L$，$N = -U$，即从左到右依次更新，一旦算出新分量立即用于后面的分量：
  $ (D + L) x_(k+1) = -U x_k + b. $
  迭代矩阵与常数项：
  $ B_(G S) = -(D + L)^(-1) U, quad f_(G S) = (D + L)^(-1) b. $
  分量形式：
  $ x_i^((k+1)) = (b_i - sum_(j < i) a_(i j) x_j^((k+1)) - sum_(j > i) a_(i j) x_j^((k)))/(a_(i i)). $
  与 Jacobi 的区别：#hl[求和号中 $j < i$ 的项用新值 $x_j^((k+1))$]，$j > i$ 用旧值。只需保存一组向量（$n$ 个浮点数），原地更新。
]

#defn("SOR（逐次超松弛）迭代")[
  在 GS 的新值与旧值之间做加权平均（外推 / 松弛），引入松弛因子 $omega > 0$：
  $ x_i^((k+1)) = (1 - omega) x_i^((k)) + omega tilde(x)_i^((k+1)), $
  其中 $tilde(x)_i^((k+1))$ 是 GS 更新公式的右端。展开整理：
  $ x_i^((k+1)) = x_i^((k)) + (omega)/(a_(i i))(b_i - sum_(j < i) a_(i j) x_j^((k+1)) - sum_(j >= i) a_(i j) x_j^((k))). $
  矩阵形式：
  $ (D + omega L) x_(k+1) = [(1 - omega) D - omega U] x_k + omega b, $
  $ B_omega = (D + omega L)^(-1)[(1 - omega) D - omega U], quad f_omega = omega (D + omega L)^(-1) b. $
  $omega = 1$ 时退化为 GS#linebreak() $omega > 1$ 称超松弛（SOR），$0 < omega < 1$ 称低松弛。
]

#table(
  columns: (1fr, 1.6fr, 1.5fr, 1.5fr),
  align: (left, left, left, left),
  stroke: 0.4pt + rgb("#C9D3E0"),
  fill: (_, y) => if y == 0 { rgb("#E8EEF6") },
  table.header([方法], [矩阵形式], [$B$], [$f$]),
  [Jacobi], [$D x_(k+1) = -(L+U)x_k + b$], [$-D^(-1)(L+U)$], [$D^(-1)b$],
  [Gauss–Seidel], [$(D+L)x_(k+1) = -U x_k + b$], [$-(D+L)^(-1)U$], [$(D+L)^(-1)b$],
  [SOR], [$(D+omega L)x_(k+1) = [(1-omega)D - omega U]x_k + omega b$], [$(D+omega L)^(-1)[(1-omega)D - omega U]$], [$omega(D+omega L)^(-1)b$],
)

#warn("迭代矩阵符号约定")[
  有的课件把 $A = D - (L + U)$（其中 $L, U$ 是原矩阵下 / 上三角元素的相反数），此时 $B_J = D^(-1)(L+U)$#linebreak()
  本笔记统一采用 $A = D + L + U$（$L, U$ 保留原符号），于是 $B_J = -D^(-1)(L+U)$。
  #key[关键不是符号形式，而是写出的 $B$ 与 $f$ 必须与分量公式一致]：从分量式反推矩阵式可自查。
  #linebreak()
  例：$A = mat(4, 2; 2, 4)$，$D = 4I$，$L = mat(0,0;2,0)$，$U = mat(0,2;0,0)$，$B_J = -1/4 mat(0,2;2,0) = mat(0,-1/2;-1/2,0)$。
]

#example("写迭代矩阵与小例子（复习 PDF 第 48 页）", question: [
  #strong[题目：] 设 $A = mat(10, -2, -1; -2, 10, -1; -1, -2, 5)$，$b = vec(3, 15, 10)$。
  求 Jacobi 与 Gauss–Seidel 迭代矩阵，判断两种迭代是否收敛，并求方程组的解。
])[
  #strong[解：] $B_J = mat(0, 0.2, 0.1; 0.2, 0, 0.1; 0.2, 0.4, 0)$，
  每行绝对值和分别为 $0.3, 0.3, 0.6$，故 $||B_J||_infinity = 0.6 < 1$，Jacobi 收敛。
  #linebreak()
  $B_(G S) = -(D+L)^(-1) U$：
  $ D+L = mat(10, 0, 0; -2, 10, 0; -1, -2, 5)$，用前代解 $(D+L) B_(G S) = -U$，其中 $-U = mat(0,2,1;0,0,1;0,0,0)$，得
  $ B_(G S) = mat(0, 0.2, 0.1; 0, 0.04, 0.12; 0, 0.056, 0.068). $
  行绝对值和最大为 $0.3$（第一行）$< 1$，GS 也收敛。
  #linebreak()
  方程组解为 $x^* = (1, 2, 3)^T$（$A x^* = b$ 可直接验算）。
  #linebreak()
  #warn("复习 PDF 印刷小误差")[
    复习 PDF 第 48 页把 $B_(G S)$ 第 3 行第 2 列印成 $0.058$#linebreak() 按前代 $(D+L) y_j = (-U)_j$ 精确计算应为
    $(0.2 + 2 times 0.04)/5 = 0.28/5 = 0.056$。该差异不影响“行范数小于 1、迭代收敛”的结论。
  ]
]

== 收敛性理论
#block(sticky: true, below: 4pt)[#text(fill: teal, weight: "bold")[先看]　判任意初值收敛看谱半径，范数小于 1 只是捷径]

#thm("迭代序列收敛的充要条件")[
  对迭代 $x_(k+1) = B x_k + f$（$B in RR^(n times n)$），以下等价：
  + 对任意初值 $x_0 in RR^n$，迭代序列都收敛
  + $rho(B) < 1$（谱半径，$rho(B) = max_i |lambda_i(B)|$）
  + $lim_(k->infinity) B^k = 0$。
  若收敛，极限 $x^*$ 是方程 $x = B x + f$（也是 $A x = b$）的唯一解#linebreak() 误差满足
  $ e_k = x_k - x^* = B^k e_0, quad e_(k+1) = B e_k. $
]
#proofidea("充要条件", core: true)[
  若 $x_k -> x^*$，则 $x^* = B x^* + f$，误差 $e_(k+1) = B e_k$，故 $e_k = B^k e_0$。因此收敛 $<=> B^k e_0 -> 0$ 对所有 $e_0$ 成立 $<=> B^k -> 0$。
  #linebreak()
  “$B^k -> 0 <=> rho(B) < 1$”：若 $rho(B) < 1$，Jordan 标准形中每块 $lambda I + J$（$|lambda| < 1$）的 $k$ 次幂含多项式因子 $k^(m-1)|lambda|^k -> 0$#linebreak()
  若存在特征值 $|lambda| >= 1$ 及特征向量 $v$，取 $e_0 = v$ 则 $B^k v = lambda^k v$ 不趋于 0。
]

#thm("充分条件：‖B‖ < 1")[
  若 $B$ 的某种算子范数满足 $||B|| < 1$，则迭代对任意初值收敛，因为 $rho(B) <= ||B|| < 1$。此时误差有估计：
  $ ||x_(k+1) - x^*|| <= (||B||)/(1 - ||B||) ||x_(k+1) - x_k||, $
  $ ||x_(k+1) - x^*|| <= (||B||^(k+1))/(1 - ||B||) ||x_1 - x_0||. $
  若要求 $||x_k - x^*|| <= epsilon$，可用停机准则 $||x_k - x_(k-1)|| <= (1 - ||B||)/(||B||) epsilon$（或直接用小量）。
]
#proofidea("误差估计")[
  由 $e_(k+1) = B e_k = B(x_(k+1) - x_k + e_(k+1))$，取范数：
  $||e_(k+1)|| <= ||B|| ||x_(k+1) - x_k|| + ||B|| ||e_(k+1)||$，移项得第一式。
  第二式由 $x_(k+1) - x_k = B^k(x_1 - x_0)$ 得 $||x_(k+1) - x_k|| <= ||B||^k ||x_1 - x_0||$，代入第一式。
]

#note("收敛速度与迭代次数")[
  渐近收敛速度 $R(B) = -ln rho(B)$（越大越快）#linebreak() 平均每次迭代误差缩小约 $rho(B)$ 倍。
  要达到相对误差 $epsilon$，所需迭代次数约为
  $ k approx (ln(1/epsilon))/(-ln rho(B)) quad ("当 " rho(B) " 接近 1 时" approx (ln(1/epsilon))/(1 - rho(B))). $
  例如 $rho = 0.9$ 要 $10^(-6)$ 需约 $131$ 步#linebreak() $rho = 0.5$ 只需约 $20$ 步。
]

#defn("严格对角占优与对角占优（按行）")[
  若对所有 $i = 1, dots, n$ 有
  $ |a_(i i)| > sum_(j != i) |a_(i j)|, $
  称 $A$ #strong[按行严格对角占优]#linebreak() 若 $|a_(i i)| >= sum_(j != i) |a_(i j)|$ 且至少有一个严格不等号，称#strong[按行对角占优]（弱对角占优）。
  类似可定义按列对角占优。
]

#defn("可约与不可约矩阵")[
  若存在置换矩阵 $P$ 使
  $ P^T A P = mat(A_(1 1), A_(1 2); 0, A_(2 2)), $
  其中 $A_(1 1), A_(2 2)$ 为方阵，则称 $A$ #strong[可约]#linebreak() 否则称#strong[不可约]。
  等价定义：存在非空真子集 $S, T$（$S inter T = emptyset, S union T = {1,dots,n}$）使对所有 $i in S, j in T$ 有 $a_(i j) = 0$。
  #linebreak()
  若可约，$A x = b$ 经变量重排可拆成两个低维子问题依次求解。
]

#thm("对角占优与可约性的基本事实")[
  + 严格对角占优矩阵或不可约对角占优矩阵#hl[非奇异]。
  + 若 $A$ 严格对角占优，则 Jacobi 与 Gauss–Seidel 迭代#hl[对任意初值都收敛]。
  + 不可约弱对角占优也有同样结论（Jacobi 与 GS 收敛）。
]
#proofidea("严格对角占优 ⇒ Jacobi 收敛")[
  $||B_J||_infinity = max_i (1)/(|a_(i i)|) sum_(j != i) |a_(i j)| < 1$，故 $rho(B_J) <= ||B_J||_infinity < 1$。
]
#proofidea("严格对角占优 ⇒ GS 收敛")[
  设 $x$ 为 $B_(G S)$ 的特征向量，$B_(G S) x = lambda x$，即 $-(D+L)^(-1) U x = lambda x$，亦即
  $ U x = -lambda (D + L) x $，写成分量：
  $ -sum_(j > i) a_(i j) x_j = lambda (a_(i i) x_i + sum_(j < i) a_(i j) x_j). $
  取 $i$ 使 $|x_i| = max_j |x_j| =: M > 0$，两边取绝对值：
  $ |lambda| (|a_(i i)| - sum_(j < i) |a_(i j)|) M <= sum_(j > i) |a_(i j)| M. $
  于是
  $ |lambda| <= (sum_(j > i) |a_(i j)|)/(|a_(i i)| - sum_(j < i) |a_(i j)|). $
  由严格对角占优，分子 < 分母（因为 $sum_(j > i) |a_(i j)| < |a_(i i)| - sum_(j < i) |a_(i j)|$），故 $|lambda| < 1$。
  因此 $rho(B_(G S)) < 1$。
]

#thm("SOR 收敛的必要条件与充分条件")[
  + #strong[必要条件]：若 SOR 收敛（即 $rho(B_omega) < 1$），则必有 #hl[$0 < omega < 2$]。
  + #strong[充分条件]：若 $A$ 是实对称正定矩阵，且 $0 < omega < 2$，则 SOR 迭代对任意初值收敛。
  + #strong[推论]：若 $A$ 实对称正定，则 Gauss–Seidel（$omega = 1$）收敛。
  + #strong[补充充分条件（作业）]：若 $A$ 严格对角占优且 $0 < omega <= 1$，则 SOR 收敛。
]
#proofidea("必要条件 0 < ω < 2", core: true)[
  利用特征值的乘积等于行列式。$B_omega = (D + omega L)^(-1)[(1-omega)D - omega U]$#linebreak()
  $D + omega L$ 是下三角（对角 $a_(i i)$），$(1-omega)D - omega U$ 是上三角（对角 $(1-omega) a_(i i)$）。
  故
  $ det(B_omega) = (product_i (1-omega) a_(i i))/(product_i a_(i i)) = (1 - omega)^n. $
  若 $rho(B_omega) < 1$，则所有 $|lambda_i| < 1$，从而
  $ |det(B_omega)| = product_i |lambda_i| < 1 => |1 - omega|^n < 1 => |1 - omega| < 1 => 0 < omega < 2. $
]
#proofidea("SPD + 0 < ω < 2 推出 SOR 收敛")[
  设 $lambda$ 为 $B_omega$ 的任一特征值，$x != 0$ 为对应特征向量（可为复向量），记 $x^*$ 为共轭转置。由
  $ [(1-omega)D - omega U] x = lambda (D + omega L) x, $
  两边左乘 $x^*$，记 $d = x^* D x > 0$，$q = x^* L x = a + i b$，则 $x^* L^T x = q^*$，且由于 $A = D + L + L^T > 0$，
  $ x^* A x = d + q + q^* = d + 2a > 0. $
  特征方程取内积后为
  $ (1 - omega) d - omega q^* = lambda (d + omega q). $
  比较两边模的平方，计算差
  $ |d + omega q|^2 - |(1 - omega) d - omega q^*|^2 = omega (2 - omega) d (d + 2a) > 0 $
  （因为 $0 < omega < 2$，$d > 0$，$d + 2a = x^* A x > 0$）。因此
  $ |lambda|^2 |d + omega q|^2 = |(1 - omega) d - omega q^*|^2 < |d + omega q|^2. $
  又 $d + omega q != 0$（否则由特征方程推出 $(2-omega)d = 0$，与 $d>0, omega<2$ 矛盾），故 $|lambda| < 1$。
  因而 $rho(B_omega) < 1$。注意 #key[$A$ 对称正定且 $0<omega<2$ 缺一不可]。
]

#example("收敛性判别（复习课 p51）", question: [
  #strong[题目：] 设 $A = mat(4,2; 2,4)$，$b = (6,6)^T$。
  (1) 计算 Jacobi 和 Gauss–Seidel 迭代矩阵，分别计算谱半径，判断两种迭代是否对任意初值收敛#linebreak()
  (2) 将系数矩阵换成 $B = mat(1,2; 2,1)$，右端项仍为 $b$，重新计算两种迭代矩阵及谱半径，判断是否对任意初值收敛。
])[
  #strong[解：] $ D = mat(4,0;0,4)$，$L + U = mat(0,2;2,0)$，
  $ B_J = -1/4 mat(0,2;2,0) = mat(0, -1/2; -1/2, 0)$，特征值 $plus.minus 1/2$，$rho(B_J) = 1/2 < 1$，收敛。

  $ D + L = mat(4,0;2,4)$，$B_(G S) = -(D+L)^(-1) U$：
  $ (D+L)^(-1) = mat(1/4, 0; -1/8, 1/4)$，$U = mat(0,2;0,0)$，乘得 $B_(G S) = mat(0, -1/2; 0, 1/4)$。
  特征值 $0, 1/4$，$rho(B_(G S)) = 1/4 < 1$，收敛。两者都对任意初值收敛，且 GS 更快（$rho_(G S) = rho_J^2$）。
  #linebreak()
  (2) 系数矩阵换为 $B = mat(1, 2; 2, 1)$（$b$ 仍为 $(6, 6)^T$）：
  $ B_J = mat(0, -2; -2, 0)$，特征值 $plus.minus 2$，$rho = 2 > 1$，不收敛
  $ D + L = mat(1, 0; 2, 1)$，$(D+L)^(-1) = mat(1,0;-2,1)$，$U = mat(0,2;0,0)$，
  $ B_(G S) = mat(0, -2; 0, 4)$，特征值 $0, 4$，$rho = 4 > 1$，也不收敛。
  #linebreak()
  结论：非对角占优时不能想当然，必须算谱半径。
]

#example("Jacobi 与 GS 收敛性互不蕴含（作业 2.2-1）", question: [
  #strong[题目：] 给定 $A_1=mat(2,-1,1;1,1,1;1,1,-2)$ 和 $A_2=mat(1,2,-2;1,1,1;2,2,1)$。证明：对 $A_1$，Jacobi 迭代法不收敛而 Gauss–Seidel 迭代法收敛。对 $A_2$，Jacobi 迭代法收敛而 Gauss–Seidel 迭代法不收敛。
])[
  #strong[解：] 对 $A_1$：$B_J$ 的特征值为 $0, plus.minus (sqrt(5))/2 i$，模 $sqrt(5)/2 > 1$，Jacobi 不收敛#linebreak()
  而 $B_(G S)$ 的特征值为 $0, -1/2, -1/2$，$rho = 1/2 < 1$，GS 收敛。
  #linebreak()
  对 $A_2$：$B_J$ 的特征值全为 $0$（$rho = 0$），Jacobi 收敛#linebreak() 而 $B_(G S)$ 的特征值为 $0, 2, 2$，$rho = 2 > 1$，GS 发散。
  #linebreak()
  这说明：#key[Jacobi 与 Gauss–Seidel 的收敛性互不蕴含]，不能因为一个收敛就断言另一个收敛（即使两者都收敛，GS 也不一定更快）。
]

#example("ρ(B) = 0 时最多 n 步精确终止（作业 2.2-2）", question: [
  #strong[题目：] 设 $B in RR^(n times n)$ 满足 $rho(B)=0$。证明对任意 $g,x_0 in RR^n$，迭代 $x_(k+1)=B x_k+g$（$k=0,1,dots$）至多迭代 $n$ 次就能得到 $x=B x+g$ 的精确解。
])[
  #strong[解：] 若 $rho(B) = 0$，则 $B$ 的所有特征值为 0，Jordan 标准形中每块是对角为 0 的严格上三角块，块阶数 $<= n$，故 $B^n = 0$（幂零矩阵）。
  迭代展开：
  $ x_k = B^k x_0 + sum_(j=0)^(k-1) B^j g. $
  当 $k = n$ 时，$B^n = 0$，$x_n = sum_(j=0)^(n-1) B^j g$，且 $B x_n + g = sum_(j=1)^n B^j g + g = sum_(j=0)^(n-1) B^j g = x_n$（用 $B^n = 0$）。
  所以 $x_n$ 已是精确解，与 $x_0$ 无关，但随 $g$ 而定。这正是有限步终止的线性迭代例子。
]

#example("Gauss–Seidel 作为逐坐标极小化（作业 3.2-6）", question: [
  #strong[题目：] 设 $phi(x)=1/2 x^T A x-b^T x$，其中 $A$ 对称正定。令 $y_0=x_k$，依次对 $i=1,dots,n$ 取 $t_i=argmin_t phi(y_(i-1)+t e_i)$、$y_i=y_(i-1)+t_i e_i$，其中 $e_i$ 是第 $i$ 个标准基向量。最后令 $x_(k+1)=y_n$。证明该迭代就是求解 $A x=b$ 的 Gauss–Seidel 迭代。
])[
  #strong[解：] 求导 $d/(d t) phi(y_(i-1) + t e_i) = e_i^T(A y_(i-1) - b) + t a_(i i) = 0$，得
  $ t_i = (b_i - (A y_(i-1))_i)/(a_(i i)), quad (y_i)_i = (y_(i-1))_i + t_i = (b_i - sum_(j < i) a_(i j) (x_(k+1))_j - sum_(j > i) a_(i j) (x_k)_j)/(a_(i i)). $
  这正是 Gauss–Seidel 迭代。也就是说：#hl[GS 是按坐标顺序做精确线搜索的坐标下降法]#linebreak()
  Jacobi 则相当于用旧坐标值同时更新所有坐标（并行坐标下降）。
]

#method("迭代法计算题的标准步骤")[
  + #strong[拆矩阵]：写 $A = D + L + U$#linebreak() 对角线 $a_(i i) != 0$（若为 0 需先重排方程）。
  + #strong[写 $B, f$]：Jacobi $B_J = -D^(-1)(L+U)$（或 $I - D^(-1)A$，注意恒等变形）#linebreak()
    GS 解 $(D+L) B_(G S) = -U$（用前代算矩阵，不要先求逆）#linebreak()
    SOR 代入 $omega$。
  + #strong[算谱半径]：求特征值（$2 times 2$ 用迹、行列式#linebreak() $3 times 3$ 猜一个特征值 0 后化二次）#linebreak()
    或先用行 / 列范数估计（$||B||_infinity < 1$ 则收敛）。
  + #strong[下结论]：$rho < 1$ 对任意初值收敛#linebreak() 否则存在发散初值（$rho > 1$）#linebreak() $rho = 1$ 一般发散（需具体看 Jordan 块，通常不收敛）。
  + #strong[检查]：$B$ 的每行元素来自 $-a_(i j)/a_(i i)$，符号别错#linebreak() GS 的 $B_(G S)$ 行和不应与原矩阵直接对应。
]

#method("充分条件题：如何选判据")[
  + 题目给 $A$ 严格对角占优：直接说 Jacobi 与 GS 都收敛（用 $||B_J||_infinity<1$#linebreak() GS 用定理）。
  + 题目给 $A$ 对称正定：若问 SOR / GS，用定理 $0<omega<2$#linebreak() 若问 Jacobi，不一定（需要看 $2D - A$ 是否正定，即 $D > 0$ 且 $2D - A > 0$#linebreak() 常用充分条件：$A$ SPD 且 $2D - A$ SPD 时 Jacobi 收敛，但考试一般不考此细节）。
  + 题目给具体矩阵：算 $B$ 的谱半径最稳妥#linebreak() $2 times 2$ 直接特征方程 $lambda^2 - tr(B) lambda + det(B) = 0$。
  + 涉及 $omega$ 的题：先记得 #key[收敛必有 $0 < omega < 2$]#linebreak() 若 $A$ SPD 且 $0<omega<2$，直接收敛。
]



#warn("本章高频易错清单")[
  + 谱半径是特征值的最大#key[模]，不是最大特征值本身（复特征值取模，如 $plus.minus (sqrt(5))/2 i$ 的模是 $sqrt(5)/2$）。
  + $||B|| < 1$ 是充分条件不是必要条件：$rho(B) < 1$ 时可能某种范数 $||B|| >= 1$（如 $B$ 非对称）。
  + 写 $B_(G S)$ 时 $D+L$ 的下三角符号保留原矩阵符号#linebreak() $U$ 也是原矩阵严格上三角。
  + SOR 的 $f_omega$ 是 $omega(D+omega L)^(-1)b$，不要漏 $omega$#linebreak() $B_omega$ 中 $(1-omega)D - omega U$ 的符号别写成加。
  + $omega=1$ 是 GS#linebreak() $omega=0$ 不迭代#linebreak() $omega=2$ 边界不在收敛区间。
  + 判断“对任意初值收敛”必须 $rho(B)<1$#linebreak() 只验证 $||B||<1$ 只能推出收敛，不能推出 $rho>=1$ 时发散。
  + 严格对角占优看每行“对角元绝对值 > 其他行元素绝对值之和”#linebreak() $A_1, A_2$ 反例说明不能只看“看起来像对角占优”。
]

#recap("C", [平稳迭代], [数值 p51，作业代表题 2],
  [只问收敛先查严格对角占优。若要求参数范围或充分条件失效，回到 $rho(B)<1$],
  [按 $A=D+L+U$ 保留符号。Jacobi 全用旧值，GS 立即代入新值，SOR 对当前分量加权],
  [将精确解代入不动点式。SOR 取 $omega=1$ 应退化为 GS],
  [迭代式减去不动点式得 $e_k=B^k e_0$。任意初始误差都趋零等价于 $B^k$ 趋零，再判谱半径],
  [$B=mat(0,2;0,0)$ 行范数为 2，但 $B^2=0$，至多两步精确到达],
  ([$B=mat(0,2;0,0)$ 谱半径？], [$rho(B)=1$ 能保证任意初值趋于唯一解吗？], [GS 对称正定时收敛吗？], [SOR 必要区间？], [换成 $B=mat(0,2;1,0)$ 还收敛吗？]),
  [① 0　② 不能　③ 收敛　④ $0<omega<2$　⑤ 不保证，特征值为 $plus.minus sqrt(2)$],
) <endC>
