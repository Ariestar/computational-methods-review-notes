#import "template.typ": *

= 第四章 梯度法与共轭梯度法 <beginD>
#import "review.typ": start, recap
#start("D", [为什么 CG 不直接沿残差走？], [正定二次型 → 线搜索 → 共轭方向 → 有限终止], [内积、正定性、求导], [两步 CG、精确步长], [共轭向量线性无关], [特征值聚集与步数])

#exam("本章重点分级")[
  #table(
    columns: (1.7fr, 0.6fr, 2.3fr),
    align: (left, center, left),
    stroke: 0.4pt + rgb("#C9D3E0"),
    fill: (_, y) => if y == 0 { rgb("#E8EEF6") },
    table.header([知识点], [等级], [常见考法]),
    [二次泛函、梯度与等价性], [★★★], [$nabla phi = A x - b$#linebreak() $A x^* = b <==> x^*$ 为极小点#linebreak() $A$-范数恒等式],
    [精确线搜索], [★★★], [$alpha_k = r_k^T p_k / (p_k^T A p_k)$ 推导与计算],
    [最速下降法与收敛界], [★★★], [递推格式#linebreak() 证明 $((kappa-1)/(kappa+1))^k$ 界#linebreak() 手算两步],
    [A-共轭与共轭方向法], [★★★], [线性无关证明#linebreak() $n$ 步精确终止证明#linebreak() 系数的确定],
    [CG 递推格式], [★★★], [手算 $alpha_k, x_(k+1), r_(k+1), beta_k, p_(k+1)$],
    [CG 正交–共轭结构定理], [★★★], [$r_(k+1) perp p_i$#linebreak() $r_i perp r_j$#linebreak() $p_i^T A p_j=0$ 的证明],
    [有限步终止与 Krylov 最优性], [★★★], [证明#linebreak() $|x_k-x^*|_A$ 在 $x_0 + cal(K)_k$ 上最小],
    [CG 收敛界与复杂度], [★★★], [$2((sqrt(kappa)-1)/(sqrt(kappa)+1))^k$#linebreak() $O(sqrt(kappa) log(1/epsilon))$],
  )
]


== 二次泛函与等价变分问题
#block(sticky: true, below: 4pt)[#text(fill: teal, weight: "bold")[先看]　对称正定时，方程的解正是二次能量的唯一极小点]

#defn("二次泛函与梯度")[
  设 $A in RR^(n times n)$ 对称正定，$b in RR^n$。定义
  $ phi(x) = 1/2 x^T A x - b^T x = 1/2 sum_(i,j) a_(i j) x_i x_j - sum_i b_i x_i. $
  则 $A x = b$ 的等价变分形式为
  $ x^* = op("argmin")_(x in RR^n) phi(x), quad nabla phi(x) = A x - b, quad nabla^2 phi(x) = A > 0. $
  由于 $phi$ 严格凸，极小点唯一，且 $x^* = A^(-1) b$。
]

#thm("三个基本恒等式（手写讲义 p56）")[
  + 梯度：$nabla phi(x) = A x - b$（$A$ 对称时）。验证第 $k$ 分量：
    $ (partial phi)/(partial x_k) = 1/2 (sum_j a_(k j) x_j + sum_i a_(i k) x_i) - b_k = sum_j a_(k j) x_j - b_k = (A x - b)_k. $
  + 展开：对任意 $x, y in RR^n$，$alpha in RR$，
    $ phi(x + alpha y) = phi(x) + alpha (A x - b)^T y + 1/2 alpha^2 y^T A y. $
  + 最优值恒等式：若 $A x^* = b$，则
    $ phi(x) - phi(x^*) = 1/2 (x - x^*)^T A (x - x^*) = 1/2 ||x - x^*||_A^2, $
    其中 $||v||_A = sqrt(v^T A v)$ 是 #strong[A-范数]（能量范数）。
  #linebreak()
  因此 #hl[极小化 $phi(x)$ 等价于极小化误差的 A-范数]，且 $A x^* = b <==> x^* = argmin phi$。
]

#note("A-范数为什么是范数")[
  因 $A$ 对称正定，$v^T A v >= 0$，$v^T A v = 0 <==> v = 0$#linebreak() $||alpha v||_A = |alpha| ||v||_A$#linebreak()
  三角不等式由 Cauchy–Schwarz（在 $A$-内积 $chevron.l u, v chevron.r_A = u^T A v$ 下）：
  $ (u^T A v)^2 <= (u^T A u)(v^T A v). $
  若 $A = L L^T$（Cholesky），则 $||v||_A = ||L^T v||_2$，所以 A-范数就是普通 2-范数在 $L^T$ 变换下的版本。
]

#defn("残差")[
  $ r_k = b - A x_k = -nabla phi(x_k). $
  于是 $A x_k - b = -r_k$，负梯度方向就是残差方向 $r_k$。
]

== 精确线搜索与最速下降法
#block(sticky: true, below: 4pt)[#text(fill: teal, weight: "bold")[先看]　沿负梯度把问题化为一元二次函数，再对步长求导]

#thm("沿给定方向的精确线搜索")[
  给定 $x$ 与非零方向 $p$，求 $alpha^* = op("argmin")_(alpha in RR) phi(x + alpha p)$。
  由展开式，$phi(x + alpha p)$ 是关于 $alpha$ 的二次函数，二次项系数 $1/2 p^T A p > 0$，故唯一极小点为
  $ alpha^* = (p^T (b - A x))/(p^T A p) = (p^T r)/(p^T A p). $
  此时新残差 $r_+ = b - A(x + alpha^* p)$ 满足
  $ p^T r_+ = p^T r - alpha^* p^T A p = 0, $
  即 #hl[新残差与搜索方向 $p$ 正交]，沿 $p$ 方向已“一阶最优”，再沿 $p$ 移动不会使 $phi$ 下降。
]

#algo("最速下降法（Steepest Descent）")[
  输入 $x_0$，$epsilon$#linebreak() 令 $r_0 = b - A x_0$。
  对 $k = 0, 1, 2, dots$：
  + 若 $||r_k||_2 <= epsilon$，停止。
  + 取搜索方向 $p_k = r_k$（负梯度方向）。
  + 精确线搜索：
    $ alpha_k = (r_k^T r_k)/(r_k^T A r_k). $
  + 更新：
    $ x_(k+1) = x_k + alpha_k r_k, quad r_(k+1) = r_k - alpha_k A r_k. $
  #linebreak()
  性质：$r_(k+1)^T r_k = 0$（相邻残差正交）#linebreak() $r_(k+1)^T r_k = r_k^T r_k - alpha_k r_k^T A r_k = 0$。
  相邻搜索方向正交导致“之”字形路径。
]

#note("最速下降法是最优步长，但整体不一定最优")[
  每一步沿当前负梯度方向已做到最好（精确线搜索），但下一步方向与上一步正交，可能把刚获得的进展部分抵消#linebreak()
  当 $A$ 的特征值相差大（$kappa$ 大）时，$phi$ 的等值面是狭长椭圆，最速下降法在长轴方向来回锯齿，收敛很慢。
]

#thm("最速下降法的收敛界")[
  设 $A$ 对称正定，特征值 $0 < m = lambda_min <= dots <= lambda_max = M$，$kappa = M/m$。则
  $ ||x_k - x^*||_A <= ((kappa - 1)/(kappa + 1))^k ||x_0 - x^*||_A. $
  当 $kappa >> 1$ 时，收缩因子 $((kappa-1)/(kappa+1)) approx 1 - 2/kappa$，达到相对误差 $epsilon$ 需
  $ k = O(kappa log(1/epsilon)) $ 步。
]
#proofidea("收敛界证明（多项式 / 谱方法）")[
  由精确线搜索，$x_(k+1) = x_k + alpha_k r_k$，且 $r_k = A(x^* - x_k)$，故
  $ x_(k+1) - x^* = x_k - x^* + alpha_k A(x^* - x_k) = (I - alpha_k A)(x_k - x^*). $
  重复应用得 $x_k - x^* = q_k(A)(x_0 - x^*)$，其中 $q_k$ 是次数 $<= k$、$q_k(0) = 1$ 的多项式（$q_k(t) = product_(i=0)^(k-1)(1 - alpha_i t)$）。
  #linebreak()
  对任意满足 $q(0) = 1$ 的 $k$ 次多项式，由 $A$ 的特征分解 $A = Q Lambda Q^T$：
  $ ||q(A) v||_A^2 = sum_i lambda_i q(lambda_i)^2 (tilde(v)_i)^2 <= (max_i |q(lambda_i)|)^2 ||v||_A^2. $
  精确线搜索的最优性给出 $||x_k - x^*||_A <= min_(q in Pi_k, q(0)=1) max_(lambda in [m,M]) |q(lambda)| ||x_0 - x^*||_A$。
  在区间 $[m, M]$ 上，$(kappa-1)/(kappa+1)$ 是次数 $k$、$q(0)=1$ 的多项式的最优一致界（Chebyshev 多项式在 $[m,M]$ 上的值），即
  $ min_(q in Pi_k, q(0)=1) max_(lambda in [m,M]) |q(lambda)| = ((kappa - 1)/(kappa + 1))^k. $
  课件用更直接的取 $alpha = 2/(m+M)$ 得到同阶界：$max_i |1 - alpha lambda_i| <= (M - m)/(M + m)$，累乘即得。
]

#example("条件数 100 的二维例子", question: [
  #strong[题目：] 对 $A=op("diag")(1,100)$、$b=(0,0)^T$，从 $x_0=(1,1/100)^T$ 出发，用精确线搜索的最速下降法解 $A x=b$。求迭代通项及误差缩小到初始值十分之一所需的最少步数。
])[
  #strong[解：] 令 $q=99/101$。初始残差为 $(-1,-1)^T$，步长为 $2/101$。两分量分别乘 $q$ 和 $-q$，故残差两分量的绝对值仍相同，每步步长不变。
  $ x_k=q^k (1,(-1)^k/100)^T. $
  精确解为零，误差范数比为 $q^k$。解 $q^k<=0.1$ 得 $k>=ln(0.1)/ln(q) approx 115.13$，最少 116 步。
]

#example("最速下降法手算一步", question: [
  #strong[题目：] 已知 $A=mat(4,1;1,3)$，$b=(1,2)^T$，$x_0=(0,0)^T$。用最速下降法解 $A x=b$，求精确线搜索步长 $alpha_0$、$x_1$ 和 $r_1$，验证相邻残差正交并求精确解。
])[
  #strong[解：] $r_0 = b = (1, 2)^T$，$r_0^T r_0 = 5$，$A r_0 = (6, 7)^T$，$r_0^T A r_0 = 1*6 + 2*7 = 20$，$alpha_0 = 5/20 = 1/4$。
  $x_1 = (1/4, 1/2)^T$，$r_1 = r_0 - alpha_0 A r_0 = (1, 2)^T - 1/4(6, 7)^T = (-1/2, 1/4)^T$。
  验算 $r_1^T r_0 = -1/2 + 1/2 = 0$。精确解 $x^* = A^(-1) b = 1/11 mat(3, -1; -1, 4)(1,2)^T = 1/11 (1, 7)^T$。
]

== A-共轭方向法
#block(sticky: true, below: 4pt)[#text(fill: teal, weight: "bold")[先看]　共轭方向使二次型的交叉项消失，后一步不破坏前一步的最优性]

#defn("A-共轭（A-正交）")[
  设 $A$ 对称正定。非零向量 $p_i, p_j$ 若满足
  $ p_i^T A p_j = 0, $
  则称它们关于 $A$ #strong[共轭]（$A$-共轭），或在 $A$-内积 $chevron.l u, v chevron.r_A = u^T A v$ 下正交。
  #linebreak()
  动机：假设已经沿 $p_0, dots, p_k$ 做过精确线搜索，故 $p_i^T nabla phi(x_(k+1)) = 0$（$i <= k$）。
  现在沿新方向 $p_(k+1)$ 走一步 $x_(k+2) = x_(k+1) + alpha_(k+1) p_(k+1)$，则对旧方向 $p_i$：
  $ p_i^T nabla phi(x_(k+2)) = p_i^T nabla phi(x_(k+1)) + alpha_(k+1) p_i^T A p_(k+1) = alpha_(k+1) p_i^T A p_(k+1). $
  要让旧方向上的最优性不被破坏，必须 $p_i^T A p_(k+1) = 0$（对所有旧方向）。这就是 A-共轭条件的来源。
]

#thm("A-共轭向量组线性无关")[
  设 $A > 0$，非零向量 $p_0, p_1, dots, p_m$ 两两 A-共轭，则它们线性无关。
]
#proofidea("线性无关", core: true)[
  若 $sum_(i=0)^m gamma_i p_i = 0$，两边左乘 $p_j^T A$：
  $ sum_i gamma_i p_j^T A p_i = gamma_j p_j^T A p_j = 0 $（其余项由共轭性为零）。
  由 $A > 0$ 且 $p_j != 0$ 得 $p_j^T A p_j > 0$，故 $gamma_j = 0$#linebreak() 对每个 $j$ 成立。
  特别地，$n$ 个非零两两 A-共轭方向构成 $RR^n$ 的一组基。
]

#thm("共轭方向法的有限步终止")[
  设 $A > 0$，$p_0, dots, p_(n-1)$ 是 $n$ 个非零两两 A-共轭方向。从任意 $x_0$ 出发，令
  $ x_(k+1) = x_k + alpha_k p_k, quad alpha_k = (p_k^T r_k)/(p_k^T A p_k), quad k = 0, 1, dots, n-1. $
  则经过至多 $n$ 步得到 $x_n = x^* = A^(-1) b$。
]
#proofidea("共轭方向法证明")[
  因为 $p_0, dots, p_(n-1)$ 构成基，存在唯一坐标 $c_i$ 使
  $ x^* - x_0 = sum_(i=0)^(n-1) c_i p_i. $
  左乘 $p_j^T A$ 得 $c_j = (p_j^T A(x^* - x_0))/(p_j^T A p_j) = (p_j^T r_0)/(p_j^T A p_j)$（用 $A(x^* - x_0) = b - A x_0 = r_0$）。
  #linebreak()
  另一方面，迭代给出 $x_k = x_0 + sum_(j=0)^(k-1) alpha_j p_j$，于是
  $ r_k = b - A x_k = r_0 - sum_(j=0)^(k-1) alpha_j A p_j. $
  左乘 $p_k^T$，由共轭性所有交叉项 $p_k^T A p_j = 0$（$j < k$），故 $p_k^T r_k = p_k^T r_0$。于是
  $ alpha_k = (p_k^T r_k)/(p_k^T A p_k) = (p_k^T r_0)/(p_k^T A p_k) = c_k. $
  即第 $k$ 步精确线搜索恰好确定 $x^* - x_0$ 在 $p_k$ 上的坐标。所有 $k$ 走完得 $x_n = x_0 + sum c_k p_k = x^*$。
]

#example("用一组 A-共轭方向解 2×2 方程", question: [
  #strong[题目：] 设 $A=op("diag")(2,1)$，$b=(2,1)^T$，从 $x_0=(0,0)^T$ 出发。验证 $p_0=(1,0)^T$ 与 $p_1=(0,1)^T$ 关于 $A$ 共轭，并沿这两个方向依次精确线搜索求解 $A x=b$。
])[
  #strong[解：] 取 A-共轭方向 $p_0 = (1, 0)^T$，$p_1 = (0, 1)^T$（$p_0^T A p_1 = 0$），$x_0 = (0, 0)^T$。
  #linebreak()
  $alpha_0 = (p_0^T r_0) / (p_0^T A p_0) = 2 / 2 = 1$，$x_1 = (1, 0)^T$，$r_1 = b - A x_1 = (0, 1)^T$。
  $alpha_1 = (p_1^T r_1) / (p_1^T A p_1) = 1/1 = 1$，$x_2 = (1, 1)^T$。
  #linebreak()
  相比之下，若取 $p_0 = (1, 1)^T$，$p_1 = (1, -2)^T$（$p_0^T A p_1 = 2*1*1 + 1*1*(-2) = 0$），同样两步到位#linebreak()
  这说明共轭方向不唯一，关键是构造方法。
]

== 共轭梯度法（CG）
#block(sticky: true, below: 4pt)[#text(fill: teal, weight: "bold")[先看]　步长用搜索方向算分母，更新方向用新旧残差平方比]

#algo("共轭梯度法（标准形式）")[
  给定 $x_0$，计算 $r_0 = b - A x_0$，令 $p_0 = r_0$。对 $k = 0, 1, 2, dots$：
  + 若 $r_k = 0$，停止。
  + 步长：
    $ alpha_k = (r_k^T r_k)/(p_k^T A p_k). $
  + 更新解与残差：
    $ x_(k+1) = x_k + alpha_k p_k, quad r_(k+1) = r_k - alpha_k A p_k. $
  + 若 $r_(k+1) = 0$，停止#linebreak() 否则
    $ beta_k = (r_(k+1)^T r_(k+1))/(r_k^T r_k), quad p_(k+1) = r_(k+1) + beta_k p_k. $
  #linebreak()
  说明：$alpha_k$ 的简化利用了 $p_k = r_k + beta_(k-1) p_(k-1)$ 与 $r_k^T p_(k-1) = 0$，得 $r_k^T p_k = r_k^T r_k$#linebreak()
  $beta_k$ 的简化利用了 $r_(k+1)^T r_k = 0$。一般形式为 $beta_k = -(r_(k+1)^T A p_k)/(p_k^T A p_k)$，两种写法在精确算术下等价。
]

#thm("CG 的正交–共轭结构定理（讲义定理 4.1）")[
  由上述递推产生的向量满足：
  + (i) $r_(k+1)^T p_i = 0$，$i = 0, dots, k$（新残差与所有旧搜索方向正交）
  + (ii) $r_i^T r_j = 0$，$i != j$（残差两两欧氏正交）
  + (iii) $p_i^T A p_j = 0$，$i != j$（搜索方向两两 A-共轭）。
]
#proofidea("归纳法证明结构定理")[
  #strong[基础步 $k = 0$]：$r_1^T p_0 = (r_0 - alpha_0 A p_0)^T p_0 = r_0^T p_0 - alpha_0 p_0^T A p_0 = 0$，且 $r_1^T r_0 = 0$#linebreak()
  $p_1^T A p_0 = r_1^T A p_0 + beta_0 p_0^T A p_0 = 0$（由 $beta_0$ 定义）。
  #linebreak()
  #strong[归纳步]：假设到 $k$ 成立。
  (i) 对 $i = k$，$r_(k+1)^T p_k = 0$ 由精确线搜索#linebreak() 对 $i < k$，
  $ r_(k+1)^T p_i = r_k^T p_i - alpha_k (A p_k)^T p_i = 0 $（第一项由归纳，第二项由 $p_k$ 与 $p_i$ A-共轭）。
  (ii) 由 $p_j = r_j + beta_(j-1)p_(j-1)$ 得 $r_j in op("span"){p_0, dots, p_j}$#linebreak() 而 $r_(k+1) perp op("span"){p_0, dots, p_k}$，故 $r_(k+1) perp r_j$（$j <= k$）。
  (iii) 对 $i = k$，$p_(k+1)^T A p_k = r_(k+1)^T A p_k + beta_k p_k^T A p_k = 0$（由 $beta_k$ 定义）。
  对 $i < k$，$p_(k+1)^T A p_i = r_(k+1)^T A p_i$（因为 $p_k^T A p_i = 0$）。由 $r_(i+1) = r_i - alpha_i A p_i$ 得
  $ A p_i = (r_i - r_(i+1))/(alpha_i) $，故
  $ r_(k+1)^T A p_i = (r_(k+1)^T r_i - r_(k+1)^T r_(i+1))/(alpha_i) = 0 $（由残差两两正交）。
  归纳完成。
]

#note("两种 βₖ 写法为什么等价")[
  由 $r_(k+1) = r_k - alpha_k A p_k$ 得 $A p_k = (r_k - r_(k+1))/(alpha_k)$，代入一般式：
  $ beta_k = -(r_(k+1)^T A p_k)/(p_k^T A p_k) = (r_(k+1)^T r_(k+1))/(alpha_k p_k^T A p_k). $
  而 $alpha_k = r_k^T r_k / (p_k^T A p_k)$，故 $alpha_k p_k^T A p_k = r_k^T r_k$，得 $beta_k = r_(k+1)^T r_(k+1) / (r_k^T r_k)$。
  考试若题目给的是一般 $beta_k$ 形式，结果相同#linebreak() 手算用简化式更快。
]

#example("CG 手算（复习课 p56）", question: [
  #strong[题目：] 设
  $ A = mat(3,1; 1,3), quad b = vec(2,0). $
  用共轭梯度法求解 $A x = b$，取 $x_0 = 0$，令 $r_0 = b - A x_0$，$p_0 = r_0$。
  (1) 第 1 步求步长 $alpha_0$，再求 $x_1, r_1, beta_0$ 和新方向 $p_1$#linebreak()
  (2) 第 2 步求步长 $alpha_1$，再求 $x_2, r_2$，并用 $r_2$ 检查是否已得到精确解。
])[
  #strong[解：] 第 0 步：$r_0 = p_0 = (2, 0)^T$，$p_0^T A p_0 = (2,0) mat(3,1;1,3) vec(2,0) = 12$，$r_0^T r_0 = 4$，
  $alpha_0 = 4/12 = 1/3$。$x_1 = (2/3, 0)^T$，$r_1 = r_0 - alpha_0 A p_0 = (2,0)^T - 1/3 (6, 2)^T = (0, -2/3)^T$。
  #linebreak()
  $beta_0 = (r_1^T r_1)/(r_0^T r_0) = (4/9)/4 = 1/9$，$p_1 = r_1 + beta_0 p_0 = (0,-2/3)^T + 1/9(2,0)^T = (2/9, -2/3)^T$。
  #linebreak()
  第 1 步：$A p_1 = (3*(2/9) + 1*(-2/3), 1*(2/9) + 3*(-2/3))^T = (0, -16/9)^T$。
  $p_1^T A p_1 = (2/9)(0) + (-2/3)(-16/9) = 32/27$#linebreak() $r_1^T r_1 = 4/9$#linebreak() $alpha_1 = (4/9)/(32/27) = 3/8$。
  $x_2 = x_1 + alpha_1 p_1 = (2/3, 0)^T + 3/8(2/9, -2/3)^T = (2/3 + 1/12, -1/4)^T = (3/4, -1/4)^T$。
  $r_2 = r_1 - alpha_1 A p_1 = (0, -2/3)^T - 3/8 (0, -16/9)^T = (0, -2/3 + 2/3)^T = 0$。两步得精确解，符合 $n = 2$ 有限步终止#linebreak() $A x_2 = (2, 0)^T$。
]

#example("CG 一步收敛的例子（复习课 p83）", question: [
  #strong[题目：] 设
  $ A = mat(4,1,0; 1,4,0; 0,0,3), quad b = vec(5,2,3), quad x_0 = vec(1,0,1). $
  (1) 计算初始残差 $r_0 = b - A x_0$，取 $p_0 = r_0$#linebreak()
  (2) 计算步长 $alpha_0$，再求 $x_1$ 和 $r_1$#linebreak()
  (3) 根据 $r_1$ 判断能否结束迭代，并计算 $A x_1$ 验算。
])[
  #strong[解：] $A x_0 = (4, 1, 3)^T$，$r_0 = b - A x_0 = (1, 1, 0)^T =: p_0$。
  $p_0^T A p_0 = (1,1,0) mat(4,1,0;1,4,0;0,0,3) vec(1,1,0) = (1,1,0)(5,5,0)^T = 10$，$r_0^T r_0 = 2$，
  $alpha_0 = 2/10 = 1/5$。
  $x_1 = (1,0,1)^T + 1/5(1,1,0)^T = (6/5, 1/5, 1)^T$，$r_1 = r_0 - alpha_0 A p_0 = (1,1,0)^T - 1/5(5,5,0)^T = 0$。
  一步收敛（$A r_0=5r_0$，初始残差本身就是特征向量）#linebreak() $A x_1 = (5, 2, 3)^T$ 验算成立。
]

== 有限步终止、Krylov 最优性与收敛界
#block(sticky: true, below: 4pt)[#text(fill: teal, weight: "bold")[先看]　精确算术下，不同特征值的个数给出 CG 步数上界]

#thm("精确算术下至多 n 步终止")[
  设 $A = A^T > 0$。CG 若尚未得到精确解，则每一步产生新的非零 A-共轭方向#linebreak() 因此至多 $n$ 步得到 $x^*$。
]
#proofidea("有限步终止证明")[
  由结构定理，已产生的非零方向两两 A-共轭，由线性无关性最多有 $n$ 个。
  只需证算法未收敛时新方向 $p_k != 0$：由 $p_k = r_k + beta_(k-1) p_(k-1)$ 及 $r_k perp p_(k-1)$ 得 $r_k^T p_k = r_k^T r_k > 0$（$r_k != 0$），故 $p_k != 0$。
  产生 $n$ 个方向后它们构成 A-共轭基，由共轭方向法定理 $x_n = x^*$。
  #linebreak()
  注：浮点运算中正交性与共轭性会逐渐丢失，实际 CG 按残差容限停止，不期待恰好第 $n$ 步终止#linebreak() 必要时用重正交化。
]

#thm("Krylov 子空间最优性")[
  定义 $k$ 阶 Krylov 子空间
  $ cal(K)_k(A, r_0) = op("span"){r_0, A r_0, dots, A^(k-1) r_0}. $
  在算法尚未终止时，
  $ op("span"){p_0, dots, p_(k-1)} = cal(K)_k(A, r_0), $
  并且
  $ x_k = op("argmin")_(x in x_0 + cal(K)_k(A, r_0)) phi(x) = op("argmin")_(x in x_0 + cal(K)_k(A, r_0)) ||x - x^*||_A. $
]
#proofidea("Krylov 最优性证明")[
  由 $p_0 = r_0$ 及 $r_(j+1) = r_j - alpha_j A p_j$，$p_(j+1) = r_(j+1) + beta_j p_j$ 可归纳得 $p_j in cal(K)_(j+1)(A, r_0)$，
  故左边包含于右边#linebreak() 左边 $k$ 个线性无关向量张成 $k$ 维空间，右边由 $k$ 个向量生成维数至多 $k$，故相等。
  #linebreak()
  由结构定理 $r_k perp op("span"){p_0, dots, p_(k-1)} = cal(K)_k(A, r_0)$。任取 $x = x_k + z$，$z in cal(K)_k$：
  $ phi(x_k + z) - phi(x_k) = z^T(A x_k - b) + 1/2 z^T A z = -r_k^T z + 1/2 z^T A z = 1/2 z^T A z. $
  由于 $A > 0$，当 $z != 0$ 时 $1/2 z^T A z > 0$，故 $x_k$ 是该仿射空间上唯一极小点。再利用 $phi(x) - phi(x^*) = 1/2 ||x - x^*||_A^2$。
  #linebreak()
  意义：#hl[最速下降法只在一条直线上最优#linebreak() CG 的第 $k$ 步已在一个 $k$ 维 Krylov 子空间上整体最优]。
]

#thm("多项式刻画与 Chebyshev 收敛界")[
  对任意 $x in x_0 + cal(K)_k(A, r_0)$，存在次数 $<= k-1$ 的多项式 $p$ 使 $x - x_0 = p(A) r_0$，进而
  $ x - x^* = (I - p(A) A)(x_0 - x^*). $
  令 $q(t) = 1 - t p(t)$（次数 $<= k$，$q(0) = 1$），则
  $ ||x_k - x^*||_A = min_(q in Pi_k, q(0)=1) ||q(A)(x_0 - x^*)||_A <= min_(q in Pi_k, q(0)=1) max_(lambda in sigma(A)) |q(lambda)| ||x_0 - x^*||_A. $
  取缩放的 Chebyshev 多项式 $q_k$，可得经典估计：设 $kappa = lambda_max / lambda_min$，
  $ ||x_k - x^*||_A <= 2 ((sqrt(kappa) - 1)/(sqrt(kappa) + 1))^k ||x_0 - x^*||_A. $
  达到相对 A-范数误差 $epsilon$ 所需迭代次数为
  $ k = O(sqrt(kappa) log(1/epsilon)). $
]
#proofidea("Chebyshev 界")[
  对 $lambda in [m, M]$，取
  $ q_k(lambda) = (T_k((M + m - 2 lambda)/(M - m)))/(T_k((M + m)/(M - m))), $
  其中 $T_k$ 是第一类 Chebyshev 多项式。$q_k(0) = 1$（因为 $(M+m)/(M-m)$ 使分子在 $lambda=0$ 时等于分母），
  且在 $[m, M]$ 上 $|T_k| <= 1$，分母 $T_k((M+m)/(M-m)) = 1/2 (eta^k + eta^(-k))$，$eta = (sqrt(kappa)+1)/(sqrt(kappa)-1)$。
  故 $max |q_k(lambda)| <= 2 eta^(-k) = 2 ((sqrt(kappa)-1)/(sqrt(kappa)+1))^k$。
]

#note("CG 为什么比最速下降快：特征值分布")[
  多项式刻画 (13) 式 $||x_k - x^*||_A <= min_q max_(lambda in sigma(A)) |q(lambda)| ||x_0 - x^*||_A$ 告诉我们：
  CG 的收敛速度取决于 $sigma(A)$ 上最佳多项式的表现。若 $A$ 只有 $l$ 个互不相同的特征值，取
  $q(lambda) = product_(i=1)^l (1 - lambda / lambda_i)$，次数 $l$、$q(0)=1$ 且 $q(A) = 0$，故 $x_l = x^*$（作业 4.2-8）。
  若特征值聚集在少数簇，CG 收敛很快#linebreak() 条件数界只利用 $[m, M]$ 的最坏情形，实际常更快。
]

#table(
  columns: (1.2fr, 1.7fr, 1.7fr),
  align: (left, center, center),
  stroke: 0.4pt + rgb("#C9D3E0"),
  fill: (_, y) => if y == 0 { rgb("#E8EEF6") },
  table.header([方法], [A-范数收敛因子], [迭代次数数量级]),
  [最速下降], [ $((kappa - 1)/(kappa + 1))^k$ ], [$O(kappa log(1/epsilon))$],
  [共轭梯度], [ $2((sqrt(kappa) - 1)/(sqrt(kappa) + 1))^k$ ], [$O(sqrt(kappa) log(1/epsilon))$],
)

#method("CG 手算题的标准流程")[
  + #strong[初始化]：$r_0 = b - A x_0$，$p_0 = r_0$（若 $x_0 = 0$ 则 $r_0 = p_0 = b$）。
  + #strong[每步五件套]：算 $A p_k$ → $p_k^T A p_k$ → $alpha_k = r_k^T r_k / (p_k^T A p_k)$ → $x_(k+1), r_(k+1)$ →
    若 $r_(k+1) != 0$，$beta_k = r_(k+1)^T r_(k+1)/(r_k^T r_k)$，$p_(k+1) = r_(k+1) + beta_k p_k$。
  + #strong[何时停]：$r_(k+1) = 0$（或题目指定步数）#linebreak() $n$ 步内必终止。
  + #strong[检查]：$r_(k+1) perp r_k$#linebreak() $p_(k+1)^T A p_k = 0$#linebreak() 最终 $A x = b$。
  + #strong[易混]：$alpha_k$ 分子是 $r_k^T r_k$（不是 $r_k^T p_k$，虽然简化式相等）#linebreak() $beta_k$ 分母是上一步的 $r_k^T r_k$。
]

#method("证明题：CG 相关")[
  + “$p_i$ 线性无关” → 左乘 $p_j^T A$，用正定性 $p_j^T A p_j > 0$。
  + “$n$ 步终止” → 共轭方向法证明 $alpha_k = c_k$#linebreak() 或 Krylov 空间维数至多 $n$。
  + “误差估计” → 多项式刻画 + Chebyshev#linebreak() 若要求 2-范数界，用
    $sqrt(lambda_min)||e||_2 <= ||e||_A <= sqrt(lambda_max)||e||_2$ 转换，得到 $||e_k||_2 <= 2 sqrt(kappa) ((sqrt(kappa)-1)/(sqrt(kappa)+1))^k ||e_0||_2$（作业 4.2-9）。
  + “$l$ 个不同特征值至多 $l$ 步” → 构造 $q(lambda) = product (1 - lambda/lambda_i)$，$q(A) = 0$。
]



#warn("本章高频易错清单")[
  + 前提是 $A$ 对称正定#linebreak() $A$ 不对称或不定时 $phi$ 不一定有极小值，CG 的共轭性 / 收敛性不成立。
  + $r_k = b - A x_k$，不是 $A x_k - b$#linebreak() 梯度 $nabla phi = A x_k - b = -r_k$。
  + $alpha_k$ 的分子是 $r_k^T r_k$（简化式），不是 $r_k^T A r_k$#linebreak() $r_k^T A r_k$ 在分母。
  + $p_k$ 的递推是 $p_(k+1) = r_(k+1) + beta_k p_k$（加号）#linebreak() $beta_k > 0$。
  + $r_(k+1) = 0$ 时必须先停止，不能再算 $beta_k$（分母 $r_k^T r_k != 0$，但 $beta_k = 0$ 会导致下一步 $p = 0$#linebreak() 按算法停止即可）。
  + 共轭是 $p_i^T A p_j = 0$，不是 $p_i^T p_j = 0$#linebreak() 残差之间才是普通正交 $r_i^T r_j = 0$。
  + 最速下降的相邻残差正交 $r_(k+1)^T r_k = 0$，但隔一步不一定正交#linebreak() CG 的残差两两正交。
  + 证明误差界时别把 $kappa$ 写成 $kappa^2$#linebreak() 最速下降 $O(kappa)$，CG $O(sqrt(kappa))$，正规方程则 $kappa(A^T A) = kappa(A)^2$，三者不要混。
]

#recap("D", [最速下降与 CG], [数值 p56、83，作业第 3、4 次],
  [对称正定才直接套标准 CG。只要求负梯度方向就令 $p=r$，要求共轭则保留历史方向],
  [先存 $w=A p$。算 $alpha=(r^T r)/(p^T w)$，更新 $x,r$。残差非零才算新旧残差平方比并更新方向],
  [检查 $r=b-A x$ 和 $r_(k+1)^T r_k=0$。CG 还要查 $p_(k+1)^T A p_k=0$],
  [假设非零共轭向量的线性组合为零，左乘 $p_j^T A$，交叉项消去，正定性迫使每个系数为零],
  [若 $A=op("diag")(1,-1)$ 且 $p=(1,1)^T$，则 $p^T A p=0$，非零方向也会使步长无定义],
  ([零初值时首方向？], [$A=2I$ 且 $b!=0$，首步长？], [此时更新后残差？], [精确算术下有三种不同特征值，至多几步？], [初始残差恰为特征向量，需几步？]),
  [① $b$　② $1/2$　③ 0，立即停　④ 3 步　⑤ 1 步，步长为对应特征值的倒数],
) <endD>
