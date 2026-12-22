#import "template.typ": *

= 第五章 最小二乘、QR 分解、SVD 与 Moore–Penrose 伪逆 <beginE>
#import "review.typ": start, recap
#start("E", [先让残差最小，还是先让解最短？], [判秩 → 求拟合向量 → 描述解族 → 消去核方向], [正交投影、三角求解], [薄 QR、反射、紧致 SVD], [残差正交与最小范数唯一], [正规方程为何放大病态])

#exam("本章重点分级")[
  #table(
    columns: (1.8fr, 0.6fr, 2.2fr),
    align: (left, center, left),
    stroke: 0.4pt + rgb("#C9D3E0"),
    fill: (_, y) => if y == 0 { rgb("#E8EEF6") },
    table.header([知识点], [等级], [常见考法]),
    [最小二乘与正规方程], [★★★], [求 $A^T A, A^T b$#linebreak() 残差正交#linebreak() 解集结构],
    [满列秩唯一解], [★★★], [$x = (A^T A)^(-1) A^T b$#linebreak() $kappa(A^T A) = kappa(A)^2$],
    [Gram–Schmidt 薄 QR], [★★★], [手算 $q_i, R$#linebreak() $Q^T Q=I$，$Q R=A$],
    [Householder 变换], [★★★], [构造 $H$ 消列#linebreak() $H x = -||x|| e_1$#linebreak() 保长度#linebreak() QR],
    [Householder QR 解最小二乘], [★★★], [$Q^T b = (c_1, c_2)^T$#linebreak() 解 $R x = c_1$#linebreak() 最小残差 $||c_2||$],
    [秩亏与最小范数解], [★★★], [解集 $x_0 + ker A$#linebreak() 最小范数 $x_min perp ker A$#linebreak() 转置 QR],
    [列主元 QR / 完全正交分解], [★★], [秩的识别#linebreak() 一般秩最小范数解#linebreak() 第二次 QR],
    [SVD 与几何], [★★★], [求奇异值、左右奇异向量#linebreak() 紧致 SVD#linebreak() $||A||_2, ||A||_F, kappa$],
    [Moore–Penrose 伪逆], [★★★], [四个 Penrose 条件#linebreak() $A^(dagger) = V_r Sigma_r^(-1) U_r^T$#linebreak() $A^(dagger)b$#linebreak() 投影],
  )
]


== 最小二乘问题与正规方程
#block(sticky: true, below: 4pt)[#text(fill: teal, weight: "bold")[先看]　最优残差与每一列正交，残差本身不必为零]

#defn("线性最小二乘问题")[
  给定 $A in RR^(m times n)$（$m >= n$ 或 $m < n$ 均可）、$b in RR^m$，
  $ min_(x in RR^n) F(x), quad F(x) = 1/2||A x - b||_2^2 = 1/2 sum_(i=1)^m (a_i^T x - b_i)^2. $
  达到最小值的 $x$ 称为#strong[最小二乘解] $x_(L S)$#linebreak() $r(x) = b - A x$ 称为#strong[残差]。
  #linebreak()
  几何：$A x$ 只能落在列空间 $C = op("range")(A) subset RR^m$ 中#linebreak() 问题等价于在 $C$ 中找离 $b$ 最近的点 $hat(b) = P_C b$，再解 $A x = hat(b)$。
  “线性”指模型对参数 $x$ 线性（如 $y approx c_0 + c_1 t + c_2 t^2$ 对 $(c_0, c_1, c_2)$ 仍是线性最小二乘）。
]

#thm("展开与梯度、Hessian")[
  $ F(x) = 1/2 x^T A^T A x - x^T A^T b + 1/2 b^T b, quad nabla F(x) = A^T(A x - b) = -A^T r(x), quad nabla^2 F(x) = A^T A >= 0. $
  因此 $F$ 是凸二次函数，$A^T A$ 总是对称半正定#linebreak() $A^T A$ 正定当且仅当 $A$ 列满秩（$ker A = {0}$）。
]

#thm("正规方程与残差正交（讲义定理 1.4）")[
  对任意 $x in RR^n$，以下等价：
  + $x$ 是最小二乘解
  + $A^T(A x - b) = 0$，即 #hl[$A^T A x = A^T b$]（正规方程）
  + 残差 $r(x) = b - A x$ 与 $op("range")(A)$ 正交，即 $A^T r(x) = 0$（$r(x) perp a_j$ 对 $A$ 的每一列成立）。
]
#proofidea("等价性证明（关键恒等式）", core: true)[
  对任意增量 $z in RR^n$，直接展开平方：
  $ F(x + z) - F(x) = z^T A^T(A x - b) + 1/2 ||A z||_2^2. $
  若 $x$ 是极小点，对任意 $v$ 取 $z = t v$，则 $t v^T A^T(A x - b) + (t^2)/2 ||A v||^2 >= 0$ 对所有 $t in RR$ 成立#linebreak()
  若一次项系数非零，取 $t$ 充分小且与系数异号会使右边为负，矛盾。故 $v^T A^T(A x - b) = 0$ 对所有 $v$，即 $A^T(A x - b) = 0$。
  #linebreak()
  反之若 $A^T(A x - b) = 0$，则 $F(x + z) - F(x) = 1/2||A z||^2 >= 0$ 对所有 $z$，故 $x$ 是全局极小点。
  #linebreak()
  第三个条件：$A^T r = 0 <==> y^T A^T r = 0$ 对所有 $y$，即 $chevron.l A y, r chevron.r = 0$ 对所有 $y$，即 $r perp op("range")(A)$。
]

#warn("正规方程最容易错的几点")[
  + 正规方程要求的是 #key[$A^T r = 0$，不是 $r = 0$]。最小二乘解一般#strong[不满足] $A x = b$（除非 $b in op("range")(A)$）。
  + $A^T A$ 一定半正定，但 #key[$A^T A$ 可能奇异]（$A$ 不满列秩时）#linebreak() 只有确认 $A$ 列满秩才能写 $(A^T A)^(-1)$。
  + 正规方程 $A^T A x = A^T b$ #strong[一定相容]（因为 $A^T b in op("range")(A^T) = op("range")(A^T A)$），所以最小二乘解总存在。
  + 目标函数带不带 $1/2$ 不影响极小点，但求导与 Hessian 的系数不同#linebreak() 题目若定义 $F = ||A x - b||^2$，梯度是 $2 A^T(A x - b)$。
]

#thm("投影、拟合向量与存在性（讲义定理 1.7）")[
  对任意 $A in RR^(m times n)$、$b in RR^m$，最小二乘解总存在#linebreak() 所有最小二乘解的#hl[拟合向量与残差相同]：
  $ A x_(L S) = P_C b, quad r^* = b - P_C b = P_(C^perp) b, quad C = op("range")(A), $
  最小目标值为
  $ min_x F(x) = 1/2 ||r^*||_2^2 = 1/2 op("dist")(b, C)^2. $
  特别地，最小残差为 0 $<==>$ $b in op("range")(A)$ $<==>$ 原方程 $A x = b$ 相容#linebreak() 此时最小二乘解就是全部精确解。
]
#proofidea("投影证明")[
  把 $RR^m$ 正交分解为 $C xor C^perp$：$b = p + r^*$，$p = P_C b in C$，$r^* perp C$。存在 $x_0$ 使 $A x_0 = p$（$p in op("range")(A)$）。
  对任意 $x$，$b - A x = r^* + (p - A x)$，其中两项正交，由勾股定理
  $ ||b - A x||_2^2 = ||r^*||_2^2 + ||p - A x||_2^2 >= ||r^*||_2^2, $
  等号当且仅当 $A x = p$。因此 $x_0$ 是解，所有解的拟合向量都是 $p$，残差都是 $r^*$。
]

#thm("最小二乘解集的结构（讲义定理 1.9）")[
  设 $x_0$ 是任意一个最小二乘解，则全部最小二乘解为
  $ S = x_0 + ker A. $
  若 $op("rank")(A) = n$（列满秩），解唯一#linebreak() 若 $op("rank")(A) < n$，解有无穷多个，解集维数为 $n - op("rank")(A)$。
  #linebreak()
  注意：分类依据是#key[秩，不是矩阵形状]#linebreak() $m < n$ 时不可能列满秩，必有无穷多解，但 $m >= n$ 时若不满列秩也有无穷多解。
  另外，原方程 $A x = b$ 无解时，最小二乘问题仍可能有唯一解（如超定不相容但列满秩）或无穷多解（秩亏）。
]

== 满列秩情形：正规方程、Gram–Schmidt 与 Householder QR
#block(sticky: true, below: 4pt)[#text(fill: teal, weight: "bold")[先看]　薄 QR 把问题化为 $R x=Q^T b$，避免显式形成 $A^T A$]

#thm("满列秩唯一解与条件数平方")[
  设 $op("rank")(A) = n$（因此 $m >= n$），则 $A^T A$ 对称正定，唯一最小二乘解为
  $ x_(L S) = (A^T A)^(-1) A^T b, quad A x_(L S) = A(A^T A)^(-1) A^T b = P_C b. $
  对任意 $x$，$F(x) - F(x_(L S)) = 1/2 ||A(x - x_(L S))||_2^2$。
  #linebreak()
  条件数问题：记 $sigma_max, sigma_min > 0$ 为 $A$ 的最大、最小奇异值，则
  $ kappa_2(A^T A) = (sigma_max^2)/(sigma_min^2) = kappa_2(A)^2. $
  若 $kappa_2(A) = 10^6$，则 $kappa_2(A^T A) = 10^12$，正规方程会把病态平方，故数值上应直接对 $A$ 做 QR 分解，避免形成 $A^T A$。
]

#algo("经典 Gram–Schmidt 薄 QR（列满秩 m ≥ n）")[
  设 $A = [a_1, a_2, dots, a_n]$（$a_j in RR^m$ 为列）。
  + 对 $k = 1, dots, n$：
    $ q_k = (a_k - sum_(j=1)^(k-1) (a_k^T q_j) q_j)/(||a_k - sum_(j=1)^(k-1) (a_k^T q_j) q_j||_2). $
  + 令 $Q = [q_1, dots, q_n] in RR^(m times n)$，$R = Q^T A in RR^(n times n)$。则 $Q^T Q = I_n$（薄正交列），$R$ 上三角，且
    $ A = Q R, quad R_(i j) = q_i^T a_j quad (i <= j), quad R_(i j) = 0 quad (i > j). $
  #linebreak()
  解最小二乘：$R x = Q^T b$（回代），$min F = 1/2 ||b - Q Q^T b||_2^2$。
  #linebreak()
  数值备注：经典 GS 在浮点下正交性会丢失，实际用改进 Gram–Schmidt（MGS，逐列更新时立即减去当前投影）或 Householder QR#linebreak() 考试手算两者结果相同。
]
#proofidea("薄 QR 与最小二乘")[
  $A = Q R$，$Q^T Q = I_n$，$R$ 可逆上三角。对任意 $x$，
  $||A x - b||_2^2 = ||Q(R x - Q^T b) + (b - Q Q^T b)||_2^2 = ||R x - Q^T b||_2^2 + ||b - Q Q^T b||_2^2$
  （交叉项为 0，因为 $Q^T(b - Q Q^T b) = Q^T b - Q^T b = 0$）。第一项可令 $x = R^(-1) Q^T b$ 达到 0，故最小二乘解满足 $R x = Q^T b$。
]

#example("Gram–Schmidt QR（复习课 p61）", question: [
  #strong[题目：] 设
  $ A = mat(3,-1; 4,7; 0,12). $
  (1) 用 Gram–Schmidt 正交化求 $A$ 的薄 QR 分解 $A = Q R$，$Q$ 为 $3 times 2$，$R$ 为 $2 times 2$ 且对角元为正#linebreak()
  (2) 计算 $Q^T Q$ 和 $Q R$，验证分解。
])[
  #strong[解：] $a_1 = (3, 4, 0)^T$，$||a_1|| = 5$，$q_1 = (3/5, 4/5, 0)^T$。
  #linebreak()
  $a_2^T q_1 = (-1)(3/5) + 7(4/5) + 0 = (-3 + 28)/5 = 5$。
  $w = a_2 - 5 q_1 = (-1, 7, 12)^T - (3, 4, 0)^T = (-4, 3, 12)^T$，$||w|| = sqrt(16 + 9 + 144) = sqrt(169) = 13$。
  $q_2 = (-4/13, 3/13, 12/13)^T$。
  #linebreak()
  $Q = mat(3/5, -4/13; 4/5, 3/13; 0, 12/13)$，
  $R = Q^T A = mat(q_1^T a_1, q_1^T a_2; 0, q_2^T a_2) = mat(5, 5; 0, 13)$。
  验证 $Q^T Q = I_2$，$Q R = A$#linebreak() $R$ 对角元为正。
]

#defn("Householder 变换（反射矩阵）")[
  给定非零向量 $v in RR^d$，定义
  $ H = I_d - (2 v v^T)/(v^T v) = I_d - 2 u u^T, quad u = v/(||v||_2). $
  性质：$H^T = H$，$H^2 = I_d$，$H^T H = I_d$（对称正交对合）#linebreak() $H v = -v$，若 $v^T w = 0$ 则 $H w = w$。
  几何：是关于超平面 $v^perp$ 的镜面反射#linebreak() $z = z_parallel + z_perp$（$z_parallel$ 沿 $v$，$z_perp perp v$）被映为 $H z = -z_parallel + z_perp$。
  因此 $H$ 保持欧氏长度：$||H z||_2 = ||z||_2$。
  #linebreak()
  作用技巧（不必形成 $H$）：$H z = z - (2 v^T z)/(v^T v) v$#linebreak() $H B = B - (2 v^T B)/(v^T v) v$，运算量 $O(d)$ / $O(d p)$。
]

#thm("Householder 消元构造（稳定符号选择）")[
  给定 $a = (a_1, dots, a_d)^T != 0$，希望 $H a = alpha e_1$。令
  $ s = cases(1 & a_1 >= 0, -1 & a_1 < 0), quad alpha = -s ||a||_2, quad v = a - alpha e_1, quad H = I - (2 v v^T)/(v^T v). $
  则 $H a = alpha e_1 = (-s ||a||_2, 0, dots, 0)^T$。
  #linebreak()
  若用 $v = a + ||a|| e_1$（取 $alpha = -||a||$），就是 $a_1 >= 0$ 时的上述公式#linebreak() 若 $a_1 < 0$，直接取 $v = a + ||a||e_1$ 会让 $v_1 = a_1 + ||a||$ 变小，
  而稳定公式取 $alpha = +||a||$，使 $v_1 = a_1 - ||a||$ 的绝对值为 $|a_1| + ||a||$，避免相近数相减。
  #linebreak()
  验证：$v^T v = 2 alpha(alpha - a_1) = 2 v^T a$，故 $H a = a - 2 v (v^T a)/(v^T v) = a - v = alpha e_1$。
]
#proofidea("为什么符号要选得“反着来”")[
  若 $a_1 > 0$ 且尾部很小，$a_1 - ||a||_2 = -||a_"tail"||^2/(a_1 + ||a||)$ 会灾难性抵消#linebreak() 选 $alpha = -||a||$，首分量 $a_1 - alpha = a_1 + ||a||$ 变为同号相加，不会丢精度。
  同理 $a_1 < 0$ 时取 $alpha = +||a||$。注意 $a_1 = 0$ 时按 $a_1 >= 0$ 取 $s = 1$，$alpha = -||a||$ 正确（不能取 $alpha = 0$）。
]

#example("Householder 变换手算（复习课 p63）", question: [
  #strong[题目：] 设
  $ x = vec(1,2,2), quad y = vec(0,1,2). $
  (1) 计算 $||x||_2$，取 $v = x + ||x||_2 e_1$，其中 $e_1 = (1,0,0)^T$#linebreak()
  (2) 求 $H = I - (2 v v^T)/(v^T v)$，计算 $H x$ 和 $H y$。
])[
  #strong[解：] $||x||_2 = 3$，$e_1 = (1, 0, 0)^T$。按 $a_1 >= 0$，取 $alpha = -3$，$v = x + 3 e_1 = (4, 2, 2)^T$。
  $v^T v = 16 + 4 + 4 = 24$，$H = I - 2 (v v^T)/(24) = I - (v v^T)/(12)$：
  $ H = mat(1, 0, 0; 0, 1, 0; 0, 0, 1) - 1/12 mat(16, 8, 8; 8, 4, 4; 8, 4, 4) = mat(-1/3, -2/3, -2/3; -2/3, 2/3, -1/3; -2/3, -1/3, 2/3). $
  $H x = (-3, 0, 0)^T$。
  #linebreak()
  再取 $y = (0, 1, 2)^T$：$v^T y = 0*4 + 1*2 + 2*2 = 6$，$H y = y - 2 v (6/24) = y - 1/2 v = (0, 1, 2)^T - (2, 1, 1)^T = (-2, 0, 1)^T$。
  验证 $||H y||_2 = sqrt(4 + 0 + 1) = sqrt(5) = ||y||_2$，保长度。
]

#algo("Householder QR 分解（m ≥ n）")[
  令 $A^((0)) = A$。对 $k = 1, dots, n$：
  + 取活动列 $a = A^((k-1))_(k:m, k) in RR^(m-k+1)$。
  + 按稳定构造求 $alpha_k, v_k, H_k = I_(m-k+1) - (2 v_k v_k^T)/(v_k^T v_k)$。
  + 嵌入：$H_k = op("diag")(I_(k-1), H_k) in RR^(m times m)$，更新 $A^((k)) = H_k A^((k-1))$。
  #linebreak()
  结果 $H_n dots H_1 A = mat(R; 0)$，$R in RR^(n times n)$ 上三角#linebreak() $Q = H_1 H_2 dots H_n$ 正交，故完整 QR：$A = Q mat(R; 0)$。
  薄 QR：$A = Q_1 R$，$Q_1 = Q[:, 1:n] in RR^(m times n)$，$Q_1^T Q_1 = I_n$。
  #linebreak()
  解最小二乘：对 $A, b$ 同步作用 $H_1, dots, H_n$（即 $Q^T b = vec(c_1,c_2)$，$c_1 in RR^n$，$c_2 in RR^(m-n)$），解 $R x = c_1$#linebreak()
  最小残差范数 $||c_2||_2$，残差 $r = Q vec(0,c_2)$（若需要原坐标）。
  #linebreak()
  运算量：约 $2 m n^2 - 2/3 n^3$ 次 flop（$m >> n$ 时约 $2 m n^2$）#linebreak() 后向稳定。
  #linebreak()
  注意：$Q z$ 的作用顺序是 $H_n, dots, H_1$（先最后构造的反射）#linebreak() $Q^T z$ 的顺序是 $H_1, dots, H_n$。QR 的 $R$ 对角元可正可负，不唯一（Q 列变号同时 R 行变号仍成立）。
]

#example("Householder QR 三步手算（复习课 p85）", question: [
  #strong[题目：] 设
  $ A = mat(3,-3,-3; 4,1,-4; 0,4,5). $
  (1) 构造 $H_1$，使 $H_1 A$ 的第一列为 $(-5,0,0)^T$#linebreak()
  (2) 构造只作用于最后两个坐标的 $H_2$，使 $H_2 H_1 A$ 为上三角矩阵，并使第二个对角元为 $-5$#linebreak()
  (3) 写出 $Q = H_1 H_2$ 和 $R = H_2 H_1 A$，验证 $Q^T Q = I$ 及 $Q R = A$。
])[
  #strong[解：] 第 1 列 $a_1 = (3, 4, 0)^T$，$||a_1|| = 5$，取 $alpha_1 = -5$，$v_1 = a_1 + 5 e_1 = (8, 4, 0)^T$。
  $v_1^T v_1 = 80$，$H_1 = I - 2 v_1 v_1^T/80 = I - v_1 v_1^T/40 = mat(-3/5, -4/5, 0; -4/5, 3/5, 0; 0, 0, 1)$。
  计算 $H_1 A$：第 1 列 $= (-5, 0, 0)^T$#linebreak() 第 2 列 $= H_1(-3, 1, 4)^T = (1, 3, 4)^T$（验算：$-3/5(-3)-4/5(1)= (9-4)/5=1$#linebreak() $-4/5(-3)+3/5(1)=(12+3)/5=3$）#linebreak() 第 3 列 $= H_1(-3,-4,5)^T = (5, 0, 5)^T$。
  得 $H_1 A = mat(-5, 1, 5; 0, 3, 0; 0, 4, 5)$。
  #linebreak()
  第 2 步只看右下 $2 times 2$ 的第 2 列 $y = (3, 4)^T$，$||y|| = 5$，取 $tilde(H)_2$ 由 $v_2 = y + 5 e_1 = (8, 4)^T$：
  $tilde(H)_2 = mat(-3/5, -4/5; -4/5, 3/5)$，嵌入 $H_2 = mat(1, 0, 0; 0, -3/5, -4/5; 0, -4/5, 3/5)$。
  #linebreak()
  $R = H_2 H_1 A = mat(-5, 1, 5; 0, -5, -4; 0, 0, 3)$（对第 2、3 行作用：第 2 列变为 $(-5, 0)^T$#linebreak() 第 3 列 $(0,5)^T$ 作用得 $(-4, 3)^T$）。
  第二对角元为 $-5$，符合题目要求。
  #linebreak()
  $Q = H_1 H_2 = mat(-3/5, 12/25, 16/25; -4/5, -9/25, -12/25; 0, -4/5, 3/5)$。
  验证 $Q^T Q = I_3$、$Q R = A$（列向量逐列核对）。
]

#example("Householder QR 解直线拟合（讲义例 2.9）", question: [
  #strong[题目：] 给定三个观测点 $(0,1),(1,2),(2,2)$，用直线 $y=c+a t$ 作最小二乘拟合。写出设计矩阵和观测向量，用 Householder QR 求截距、斜率、残差向量与最小残差平方和。
])[
  #strong[解：] $ A = mat(1, 0; 1, 1; 1, 2), quad b = vec(1, 2, 2), quad x = vec(c, a). $
  两次 Householder 后：
  $ R = mat(-sqrt(3), -sqrt(3); 0, -sqrt(2)), quad Q^T b = vec(-5/sqrt(3), -1/sqrt(2), -1/sqrt(6)). $
  解 $R x = (-5/sqrt(3), -1/sqrt(2))^T$：回代 $-sqrt(2) a = -1/sqrt(2) => a = 1/2$#linebreak()
  $-sqrt(3)(c + a) = -5/sqrt(3) => c + 1/2 = 5/3 => c = 7/6$。
  故 $x = (7/6, 1/2)^T$，最小残差平方和 $||c_2||^2 = 1/6$，$min F = 1/12$，残差 $r = (-1/6, 1/3, -1/6)^T$。
]

#note("正规方程解与 QR 解的关系")[
  由 $A = Q_1 R$ 得 $A^T A = R^T Q_1^T Q_1 R = R^T R$，$A^T b = R^T Q_1^T b = R^T c_1$。
  正规方程 $A^T A x = A^T b$ 等价于 $R^T R x = R^T c_1$，因 $R^T$ 可逆，等价于 $R x = c_1$。
  所以两种方法在精确算术下给出同一解#linebreak() 但 QR 避免了 $A^T A$ 的条件数平方，数值更稳定。
]

== 秩亏情形：无穷多解与最小范数解
#block(sticky: true, below: 4pt)[#text(fill: teal, weight: "bold")[先看]　解族相差核向量，唯一最短解在行空间内]

#defn("最小范数最小二乘解")[
  当 $op("rank")(A) < n$ 时，全部最小二乘解 $S = x_0 + ker A$ 是仿射集。增加准则：
  $ x_min = op("argmin")_(x in S) 1/2 ||x||_2^2. $
  即先让残差最小，再在所有最优解中选欧氏范数最小的一个。
]

#thm("最小范数解的唯一刻画（讲义定理 3.1）")[
  每个线性最小二乘问题存在唯一的最小范数解 $x_min$，它由以下两条唯一确定：
  $ A^T A x_min = A^T b, quad x_min in op("range")(A^T) = (ker A)^perp. $
  且对任意 $z in ker A$，$x_min perp z$，$||x_min + z||_2^2 = ||x_min||_2^2 + ||z||_2^2$。
]
#proofidea("最小范数解证明", core: true)[
  任取 $x_0 in S$，$S = x_0 + ker A = {x_0 - z: z in ker A}$。在 $S$ 中找范数最小等价于在 $ker A$ 中找离 $x_0$ 最近的点，即 $x_0$ 在 $ker A$ 上的正交投影 $P_(ker A) x_0$。
  令 $x_min = x_0 - P_(ker A) x_0$，则 $x_min in S$ 且 $x_min perp ker A$#linebreak() 任意 $x = x_min + z$（$z in ker A$）满足勾股定理，故 $x_min$ 唯一。
  又 $range(A^T) = (ker A)^perp$，所以 $x_min in range(A^T)$#linebreak() 它作为最小二乘解满足正规方程。反之满足这两条的向量必是最小范数解。
]

#thm("满行秩欠定情形（讲义命题 3.3 / 定理 3.4）")[
  若 $m <= n$ 且 $op("rank")(A) = m$（行满秩），则 $A A^T$ 对称正定，最小残差为 0，最小范数解为
  $ x_min = A^T (A A^T)^(-1) b. $
  计算可用转置 QR：取薄 QR $A^T = Q_1 S$（$Q_1 in RR^(n times m)$，$Q_1^T Q_1 = I_m$，$S in RR^(m times m)$ 可逆上三角），
  先解下三角 $S^T y = b$，再算 $x_min = Q_1 y$。
  #linebreak()
  核空间：若对 $A^T$ 做完整 QR $A^T = Q mat(S; 0) = Q_1 S$，$Q = [Q_1, Q_2]$，$Q_2 in RR^(n times (n-m))$，则
  $ ker A = op("range")(Q_2) $（$Q_2$ 的列是标准正交核基）。
]
#proofidea("满行秩公式")[
  行满秩 ⇒ $op("range")(A) = RR^m$，任意 $b$ 都有精确解 $A x = b$。最小范数解应属于 $range(A^T)$，设 $x = A^T y$，
  代入 $A x = b$ 得 $A A^T y = b$，$y = (A A^T)^(-1) b$，故 $x_min = A^T(A A^T)^(-1)b$。
  代入 $A^T = Q_1 S$：$A A^T = S^T Q_1^T Q_1 S = S^T S$，于是
  $x_min = Q_1 S (S^T S)^(-1)b = Q_1 S S^(-1) (S^T)^(-1)b = Q_1 (S^T)^(-1)b = Q_1 y$，其中 $S^T y = b$。
]

#example("欠定相容：解族与最小范数解（讲义例 3.5）", question: [
  #strong[题目：] 设 $A=mat(1,0,1;0,1,1)$，$b=(1,1)^T$。求全部最小二乘解，并分别用参数化和 $A^T$ 的薄 QR 分解求最小二范数解。
])[
  #strong[解：] 方程 $x_1 + x_3 = 1$，$x_2 + x_3 = 1$。令 $x_3 = t$，全部解
  $ x(t) = vec(1 - t, 1 - t, t) = vec(1, 1, 0) + t vec(-1, -1, 1). $
  最小化 $||x(t)||^2 = 2(1 - t)^2 + t^2 = 3(t - 2/3)^2 + 2/3$，得 $t = 2/3$，
  $x_min = (1/3, 1/3, 2/3)^T$。它与零空间方向 $(-1, -1, 1)^T$ 正交：$-1/3 - 1/3 + 2/3 = 0$。
  #linebreak()
  转置 QR：$A^T = mat(1, 0; 0, 1; 1, 1) = Q_1 S$，其中 $Q_1$ 两列两两正交单位（取 $Q_1 = mat(1/sqrt(2), -1/sqrt(6); 0, 2/sqrt(6); 1/sqrt(2), 1/sqrt(6))$），$S = mat(sqrt(2), 1/sqrt(2); 0, sqrt(3/2))$#linebreak()
  解 $S^T y = b$ 得 $y = (1/sqrt(2), 1/sqrt(6))^T$，$x_min = Q_1 y = (1/3, 1/3, 2/3)^T$。
]

#example("复习 PDF p65 练习 1：全部最小二乘解与最小范数解", question: [
  #strong[题目：] 设
  $ A = mat(1, 1, 0; 0, 1, 1), quad b = vec(1, 1). $
  求全部最小二乘解及唯一最小范数解，并验证后者属于 $op("range")(A^T)$。
])[
  #strong[解：] 方程 $A x = b$ 即 $x_1 + x_2 = 1$，$x_2 + x_3 = 1$，相容且有无穷多解。令 $x_2 = t$：
  $ x = (1 - t, t, 1 - t)^T = (1, 0, 1)^T + t(-1, 1, -1)^T. $
  #linebreak()
  最小化 $||x||_2^2 = 2(1-t)^2 + t^2 = 3t^2 - 4t + 2 = 3(t - 2/3)^2 + 2/3$，得 $t = 2/3$，
  $ x_min = (1/3, 2/3, 1/3)^T. $
  验证 $x_min in op("range")(A^T)$：$x_min = 1/3 (1, 1, 0)^T + 1/3 (0, 1, 1)^T$，且 $x_min$ 与零空间方向 $(-1, 1, -1)^T$ 正交。
]

#algo("一般秩亏情形：列主元 QR + 第二次 QR（讲义第 3.3 节）")[
  设 $r = op("rank")(A) < min(m, n)$。
  + #strong[第一次：列主元 QR] 对 $A$ 做带列主元的 QR（每步在当前活动块的各列中选范数最大者换到当前列），
    得到 $A P = Q mat(R_(1 1), R_(1 2); 0, 0)$，其中 $R_(1 1) in RR^(r times r)$ 可逆上三角。
    记 $B = [R_(1 1), R_(1 2)] in RR^(r times n)$（满行秩），$Q^T b = vec(c_1,c_2)$，$c_1 in RR^r$。
  + #strong[第二步：最小范数] 对 $B^T$ 作薄 QR：$B^T = Z_1 T$（$Z_1 in RR^(n times r)$，$T in RR^(r times r)$ 可逆上三角）。
    解 $T^T y = c_1$，原问题的最小范数最小二乘解为
    $ x_min = P Z_1 y. $
  + 最小残差 $r^* = Q vec(0,c_2)$，$min F = 1/2 ||c_2||^2$。
  #linebreak()
  直观：第一次 QR 把“残差最小”化成 $B z = c_1$（其中 $x = P z$）#linebreak() 第二次 QR 在 $B$ 的解族中选最小范数。
  只把自由变量置零得到的是#strong[基本解]，一般不最小范数。
]

#example("秩亏且不相容（讲义例 3.8）", question: [
  #strong[题目：] 给定 $A=mat(1,1;2,2)$，$b=(1,0)^T$。判断方程是否相容，求 $F(x)=1/2||A x-b||_2^2$ 的全部极小点、最佳拟合向量和残差，并用两次 QR 分解找出最小范数解。
])[
  #strong[解：] $A = u v^T$ 形式：$A = (1, 2)^T (1, 1)$，$op("rank")(A) = 1$，$op("range")(A) = op("span"){(1, 2)^T}$，$b in.not op("range")(A)$。
  令 $s = x_1 + x_2$，$F(x) = 1/2[(s - 1)^2 + (2 s)^2] = 5/2(s - 1/5)^2 + 2/5$。
  故全部最小二乘解满足 $x_1 + x_2 = 1/5$，拟合向量 $(1/5, 2/5)^T$，残差 $r^* = (4/5, -2/5)^T$，$min F = 2/5$。
  #linebreak()
  取 $P = I$，$Q = 1/sqrt(5) mat(1, -2; 2, 1)$，则
  $Q^T A = mat(sqrt(5), sqrt(5); 0, 0)$，$Q^T b = vec(1/sqrt(5), -2/sqrt(5))$。
  $B = (sqrt(5), sqrt(5))$，$c_1 = 1/sqrt(5)$，$c_2 = -2/sqrt(5)$#linebreak() $B x = c_1$ 即 $x_1 + x_2 = 1/5$。
  #linebreak()
  第二次 QR：$B^T = (sqrt(5), sqrt(5))^T = Z_1 T$，$Z_1 = 1/sqrt(2)(1, 1)^T$，$T = sqrt(10)$。
  解 $T^T y = c_1$ 得 $y = c_1 / sqrt(10) = 1/(5 sqrt(2))$，$x_min = P Z_1 y = (1/10, 1/10)^T$。
  全部解 $x_min + t(1, -1)^T$，$||x_min + t(1,-1)^T||^2 = 1/50 + 2t^2$，$t = 0$ 唯一最小。
]

== 奇异值分解（SVD）
#block(sticky: true, below: 4pt)[#text(fill: teal, weight: "bold")[先看]　对正特征值开平方，再用 $A v_i=sigma_i u_i$ 配对]

#defn("紧致 SVD 与完整 SVD")[
  任意 $A in RR^(m times n)$（设 $r = op("rank")(A)$）都可分解为
  $ A = U_r Sigma_r V_r^T = sum_(i=1)^r sigma_i u_i v_i^T, $
  其中 $U_r = [u_1, dots, u_r] in RR^(m times r)$ 列正交（$U_r^T U_r = I_r$），$V_r = [v_1, dots, v_r] in RR^(n times r)$ 列正交，
  $Sigma_r = op("diag")(sigma_1, dots, sigma_r)$，$sigma_1 >= sigma_2 >= dots >= sigma_r > 0$ 为#strong[奇异值]。
  #linebreak()
  完整 SVD：$A = U Sigma V^T$，$U in RR^(m times m)$、$V in RR^(n times n)$ 为完整正交矩阵，$Sigma in RR^(m times n)$ 为对角块（其余为 0）。
]

#thm("SVD 的构造与基本性质")[
  + $sigma_i^2$ 是 $A^T A$ 的特征值#linebreak() $v_i$ 是 $A^T A$ 对应特征值的单位特征向量#linebreak() $u_i = (A v_i)/(sigma_i)$（$i = 1, dots, r$）。
    也可先对 $A A^T$ 求特征值 / 特征向量得 $u_i$，再由 $v_i = (A^T u_i)/(sigma_i)$。
  + $A^T A = V Sigma^T Sigma V^T$，$A A^T = U Sigma Sigma^T U^T$#linebreak() $A^T A$ 与 $A A^T$ 的非零特征值相同（都是 $sigma_i^2$）。
  + $op("rank")(A) = r$（非零奇异值个数）#linebreak() $op("range")(A) = op("span"){u_1, dots, u_r}$#linebreak() $op("range")(A^T) = op("span"){v_1, dots, v_r}$#linebreak()
    $ker A = op("span"){v_(r+1), dots, v_n}$#linebreak() $ker A^T = op("span"){u_(r+1), dots, u_m}$。
  + 范数与条件数：
    $ ||A||_2 = sigma_1, quad ||A||_F = sqrt(sum_(i=1)^r sigma_i^2), quad ||A||_* = sum_(i=1)^r sigma_i, quad kappa_2(A) = sigma_1 / sigma_r quad (r = n). $
  + 最佳秩 $k$ 逼近（Eckart–Young，扩展）：$A_k = sum_(i=1)^k sigma_i u_i v_i^T$ 是秩 $<= k$ 矩阵中 2-范数 / Frobenius 范数误差最小者。
  + 几何：$A$ 把单位球映射成椭球，半轴长 $sigma_i$，方向 $u_i$（$v_i$ 是原像方向）#linebreak() 这也是 $||A||_2$ 和条件数的几何解释。
]

#example("SVD 与伪逆（复习课 p64）", question: [
  #strong[题目：] 设
  $ A = mat(9,12; 12,16; 0,0), quad b = vec(3,4,1). $
  (1) 计算 $A^T A$ 的特征值，求 $A$ 的非零奇异值及对应的左右单位奇异向量，写出紧致奇异值分解 $A = U_r Sigma_r V_r^T$#linebreak()
  (2) 由分解求 Moore–Penrose 伪逆 $A^(dagger)$，计算最小范数最小二乘解 $A^(dagger) b$。
])[
  #strong[解：] $A = (3, 4, 0)^T (3, 4)$（秩 1）。$A^T A = mat(225, 300; 300, 400) = 25 mat(3, 4)^T mat(3, 4)$，特征值 $625, 0$（$625 = 25^2$）。
  非零奇异值 $sigma_1 = 25$，$v_1 = (3/5, 4/5)^T$，$u_1 = (A v_1)/(sigma_1) = (3/5, 4/5, 0)^T$。
  #linebreak()
  紧致 SVD：$A = U_r Sigma_r V_r^T = mat(3/5; 4/5; 0) (25) mat(3/5, 4/5)$。
  #linebreak()
  伪逆：
  $ A^(dagger) = V_r Sigma_r^(-1) U_r^T = 1/25 mat(3/5; 4/5) mat(3/5, 4/5, 0) = mat(9/625, 12/625, 0; 12/625, 16/625, 0). $
  于是
  $ A^(dagger) b = 1/25 mat(3/5; 4/5) (3/5*3 + 4/5*4 + 0*1) = 1/25 mat(3/5; 4/5) (5) = vec(3/25, 4/25). $
  即 $A^(dagger) b = (3/25, 4/25)^T$，是最小范数最小二乘解#linebreak() $b$ 的第三分量 1 在 $op("range")(A)^perp$ 上，被投影丢弃（残差含第三分量 1）。
]

#example("从 A Aᵀ 出发求 SVD（复习课 p86）", question: [
  #strong[题目：] 设
  $ A = mat(3,4,0; 0,0,2), quad b = vec(5,4). $
  (1) 从 $A A^T$ 出发，求两个非零奇异值及对应的左右单位奇异向量，按奇异值从大到小写出紧致 SVD#linebreak()
  (2) 由分解求 $A^(dagger)$，再求 $A x = b$ 的最小范数解并代回验证。
])[
  #strong[解：] $A A^T = mat(25, 0; 0, 4)$，奇异值 $sigma_1 = 5$，$sigma_2 = 2$（降序）#linebreak() $u_1 = (1, 0)^T$，$u_2 = (0, 1)^T$，$U = I_2$。
  #linebreak()
  $v_1 = (A^T u_1)/(sigma_1) = (3/5, 4/5, 0)^T$#linebreak() $v_2 = (A^T u_2)/(sigma_2) = (0, 0, 1)^T$。
  $V_r = mat(3/5, 0; 4/5, 0; 0, 1)$。
  #linebreak()
  伪逆：
  $ A^(dagger) = V_r Sigma_r^(-1) U_r^T = mat(3/5, 0; 4/5, 0; 0, 1) mat(1/5, 0; 0, 1/2) = mat(3/25, 0; 4/25, 0; 0, 1/2). $
  $A^(dagger) b = (3/25*5, 4/25*5, 1/2*4)^T = (3/5, 4/5, 2)^T$，$A(A^(dagger)b) = (3*3/5 + 4*4/5, 2*2)^T = (5, 4)^T = b$。
  因而紧致分解为 $A=U diag(5,2) V_r^T$。
]

#example("复习 PDF p67 练习 3：SVD 的几何意义", question: [
  #strong[题目：] 对 $C = mat(2, 1; 1, 2)$ 求 SVD，写出单位圆像在原坐标下的方程，并确定主轴方向、半轴长、焦点和内部面积#linebreak() 与讲义例 2.13 的 $A=1/sqrt(10) mat(1,5;7,5)$ 比较，说明左右奇异向量能否取为相同。
])[
  #strong[解：] $C$ 对称正定，$C^T C = C^2$ 的特征值为 $9, 1$，故奇异值 $sigma_1 = 3$，$sigma_2 = 1$。
  单位特征向量 $v_1 = (1,1)^T/sqrt(2)$，$v_2 = (1,-1)^T/sqrt(2)$#linebreak() 取 $U = V = [v_1, v_2]$，则
  $ C = U mat(3, 0; 0, 1) V^T. $
  本例 $C$ 对称正定，可取 $U=V$。若例 2.13 也能这样取，则 $A=U Sigma U^T$ 必对称，与题设不符。
  #linebreak()
  单位圆上的点 $x = V z$（$||z||_2 = 1$）经 $y = C x$ 变为 $y' = U^T y = (3 z_1, z_2)^T$，满足
  $ ((y_1')^2)/9 + ((y_2')^2)/1 = 1. $
  换回原坐标 $y_1' = (y_1 + y_2)/sqrt(2)$，$y_2' = (y_1 - y_2)/sqrt(2)$：
  $ (y_1 + y_2)^2/18 + (y_1 - y_2)^2/2 = 1 quad <==> quad 5 y_1^2 - 8 y_1 y_2 + 5 y_2^2 = 9. $
  这是椭圆：长半轴 $3$ 沿 $(1,1)^T/sqrt(2)$，短半轴 $1$ 沿 $(1,-1)^T/sqrt(2)$#linebreak() 焦距参数 $c = sqrt(9-1) = 2 sqrt(2)$，
  焦点位于 $plus.minus (2, 2)$（在长轴方向上距中心 $2 sqrt(2)$），面积为 $pi * 3 * 1 = 3 pi$。
]

== Moore–Penrose 伪逆
#block(sticky: true, below: 4pt)[#text(fill: teal, weight: "bold")[先看]　交换左右奇异向量，只对非零奇异值取倒数]

#defn("Moore–Penrose 伪逆（四个 Penrose 条件）")[
  给定 $A in RR^(m times n)$，若 $X in RR^(n times m)$ 满足
  $ A X A = A, quad X A X = X, quad (A X)^T = A X, quad (X A)^T = X A, $
  则称 $X$ 为 $A$ 的 Moore–Penrose 伪逆，记 $A^(dagger)$（或 $A^+$）。
  前两条使 $A X$、$X A$ 幂等（投影），后两条要求它们对称（正交投影）。
]

#thm("存在唯一性与最小范数最小二乘解（讲义定理 4.2）")[
  任意 $A in RR^(m times n)$ 都有唯一的伪逆 $A^(dagger)$，且对每个 $b in RR^m$，
  $ A^(dagger) b = x_min = op("argmin")_(x in S) ||x||_2, $
  即 $A^(dagger) b$ 是最小二乘问题的最小范数解，其中 $S = argmin_x ||A x - b||_2^2$。$A^(dagger)$ 只由 $A$ 决定，与 $b$ 无关。
  #linebreak()
  SVD 显式公式：若 $A = U_r Sigma_r V_r^T$（紧致 SVD），则
  $ A^(dagger) = V_r Sigma_r^(-1) U_r^T = sum_(i=1)^r 1/(sigma_i) v_i u_i^T. $
]
#proofidea("伪逆存在唯一性")[
  对每个 $b$，令 $G b = x_min(b)$（最小范数最小二乘解）。由唯一性与正规方程容易验证 $G$ 线性，故是矩阵。
  $A G = P_(range(A))$，$G A = P_(range(A^T))$（把任意 $x$ 正交分解为 $range(A^T) plus ker A$ 可看出 $G A$ 是到行空间的投影），二者对称且满足四条 Penrose 条件。
  #linebreak()
  唯一性：若 $X$ 满足四条，由 $A X A = A$ 与 $A X$ 对称得 $A^T A X = A^T (A X)^T = (A X A)^T = A^T$，故 $X b$ 满足正规方程#linebreak()
  又对 $z in ker A$，$z^T X b = z^T X A X b = (X A z)^T X b = 0$，故 $X b perp ker A$，即 $X b in range(A^T)$。由最小范数解的唯一刻画 $X b = G b$。
]

#thm("伪逆的投影性质与基本运算（讲义命题 4.3 / 4.4）")[
  + $A A^(dagger) = P_(range(A))$，$A^(dagger) A = P_(range(A^T))$，$I_m - A A^(dagger) = P_(ker A^T)$，$I_n - A^(dagger) A = P_(ker A)$。
  + 最优拟合与残差：$A x_min = A A^(dagger) b$，$r^* = (I_m - A A^(dagger)) b$。
  + 全部最小二乘解：$S = {A^(dagger) b + (I_n - A^(dagger) A) w : w in RR^n}$#linebreak() $A x = b$ 相容 $<==> A A^(dagger) b = b$。
  + $op("range")(A^(dagger)) = op("range")(A^T)$，$ker A^(dagger) = ker A^T$，$op("rank")(A^(dagger)) = op("rank")(A)$。
  + $(A^(dagger))^(dagger) = A$，$(A^T)^(dagger) = (A^(dagger))^T$，$(c A)^(dagger) = c^(-1) A^(dagger)$（$c != 0$），$(U A W^T)^(dagger) = W A^(dagger) U^T$（$U, W$ 正交）。
  + 若 $A$ 为可逆方阵，则 $A^(dagger) = A^(-1)$。
]

#table(
  columns: (1.4fr, 1.8fr, 1.4fr),
  align: (left, left, left),
  stroke: 0.4pt + rgb("#C9D3E0"),
  fill: (_, y) => if y == 0 { rgb("#E8EEF6") },
  table.header([情形], [$A^(dagger)$ 的表达式], [求解步骤]),
  [满列秩 $m >= n$，$A = Q_1 R$], [$R^(-1) Q_1^T = (A^T A)^(-1) A^T$], [解 $R x = Q_1^T b$],
  [满行秩 $m <= n$，$A^T = Q_1 S$], [$Q_1 (S^T)^(-1) = A^T (A A^T)^(-1)$], [解 $S^T y = b$，$x = Q_1 y$],
  [一般秩，$A P = Q mat(B; 0)$，$B^T = Z_1 T$], [$P Z_1 (T^T)^(-1) Q_1^T$], [解 $T^T y = c_1$，$x = P Z_1 y$],
  [任意，SVD $A = U_r Sigma_r V_r^T$], [$V_r Sigma_r^(-1) U_r^T$], [$x_min = sum_i (u_i^T b)/(sigma_i) v_i$],
)

#warn("伪逆与最小二乘易错点")[
  + $A^(dagger)$ 不是 $A^(-1)$：非方阵 / 奇异矩阵没有普通逆，只有伪逆#linebreak() 可逆方阵时 $A^(dagger) = A^(-1)$。
  + $A A^(dagger) != I_m$ 一般（只有满行秩时 $A A^(dagger) = I_m$）#linebreak() $A^(dagger) A = I_n$ 只有满列秩时成立。
  + $A^(dagger) b$ 是#key[最小范数]最小二乘解，不一定是某个“把自由变量置零”的基本解。
  + 伪逆对秩的变化极敏感：$A_epsilon = op("diag")(1, epsilon)$，$A_epsilon^(dagger) = op("diag")(1, epsilon^(-1))$，$epsilon -> 0$ 时发散#linebreak() 数值秩要用容差 / SVD 判定。
  + 求 SVD 时奇异值按#key[降序]排列#linebreak() $u_i = A v_i / sigma_i$ 只在 $sigma_i > 0$ 时有效#linebreak() $v_i$ 来自 $A^T A$ 的单位特征向量。
  + Householder QR 中 $R$ 对角元不一定为正#linebreak() 题目要求“对角元为正”时可在最后把 $Q$ 列与 $R$ 行同时变号。
]

#method("最小二乘三类题的标准套路")[
  + #strong[超定 + 列满秩（最常见）]：写 $A, b$ → 算 $A^T A, A^T b$ → 解正规方程（或题目要求 QR 时做 QR）→ 写残差 $r = b - A x$ → 验证 $A^T r = 0$ → 算 $||r||^2$ 或 $F = 1/2||r||^2$。
  + #strong[欠定 / 秩亏]：先求通解（$x_0 +$ 核空间方向），再对通解关于自由参数配方求 $||x||^2$ 最小，得 $x_min$#linebreak() 或直接套 $A^(dagger)b$ / 转置 QR。
  + #strong[伪逆 / SVD 题]：先算 $A^T A$（或 $A A^T$，选阶数小的）→ 特征值开方得奇异值（降序）→ 单位特征向量得 $v_i$（或 $u_i$）→ 另一个向量用 $u_i = A v_i / sigma_i$ → 写紧致 SVD → 用 $A^(dagger) = sum v_i u_i^T / sigma_i$ 或 $V_r Sigma_r^(-1) U_r^T$ 算 $A^(dagger)b$。
  + #strong[检查]：$A^T r = 0$#linebreak() $A x_min$ 等于 $b$ 在列空间的投影#linebreak() $A^(dagger) b$ 与 $ker A$ 正交#linebreak() $U_r^T U_r = V_r^T V_r = I_r$。
]

#method("Householder / QR 手算步骤")[
  + #strong[Householder]：取当前列活动部分 $a$ → 按 $a_1$ 符号选 $alpha = -op("sgn")_+(a_1)||a||$ → $v = a - alpha e_1$ → $H = I - 2 v v^T/(v^T v)$ → 同步作用到 $A$ 的活动列（和 $b$）→ 继续下一列（只动右下块）。
  + #strong[Gram–Schmidt]：逐列减投影、归一化#linebreak() $R_(i j) = q_i^T a_j$（$i <= j$）。
  + #strong[验证]：$Q^T Q = I$，$Q R = A$，$R$ 上三角#linebreak() 解最小二乘时 $R x = Q^T b$，残差范数用 $||b - Q Q^T b||$。
]



#warn("本章高频易错清单（补充）")[
  + 写 $A^T A$ 时维度别弄反：$A$ 是 $m times n$，$A^T A$ 是 $n times n$#linebreak() $A A^T$ 是 $m times m$。
  + 残差 $r$ 在 $RR^m$，梯度 $A^T(A x - b)$ 在 $RR^n$，二者不在同一空间#linebreak() $A^T r = 0$ 不是 $r = 0$。
  + 算 $||A||_2$ 时 $A^T A$ 与 $A A^T$ 非零特征值相同，取阶数小的算#linebreak() $||A||_2 = sigma_max = sqrt(lambda_max)$。
  + SVD 的 $u_i$ 来自 $A A^T$，$v_i$ 来自 $A^T A$，对应同一奇异值#linebreak() 构造时不要配错。
  + 伪逆公式 $V_r Sigma_r^(-1) U_r^T$ 的维度：$V_r$ 是 $n times r$，$U_r^T$ 是 $r times m$，结果 $n times m$。
  + Householder 的 $H$ 是对称的（$H^T = H$），但两个反射的乘积 $Q = H_1 H_2$ 一般不 对称#linebreak() $Q^T = H_2 H_1$，作用顺序相反。
  + 最小二乘解唯一 $<=>$ 列满秩，不是行满秩#linebreak() 行满秩且 $m < n$ 时解无穷多，但可谈最小范数解。
]

#recap("E", [最小二乘], [数值 p59、61、63、64、84–86，作业代表题 3、4],
  [列满秩优先薄 QR。行满秩且欠定用转置 QR。一般秩亏用紧致 SVD，先区分求全部解还是最短解],
  [取 $A^T A$ 或 $A A^T$ 中较小者，正特征值开方，单位化后用 $A v_i=sigma_i u_i$ 配对],
  [先查 $A^T(b-A x)=0$。要求最小范数时还要查 $x perp ker A$，单看残差不够],
  [沿任意方向求导得残差正交。解族相差核向量，行空间解加任意非零核向量都由勾股定理增大范数],
  [$x_1+x_2=1$ 取自由变量为零得到精确解，却不是最短解],
  ([$A=(1,1)$ 的秩？], [$b=1$ 时全部解？], [最小范数解？], [最小残差？], [若改成 $b=2$，最小范数解如何变？]),
  [① 1　② $(t,1-t)^T$　③ $(1/2,1/2)^T$　④ 0　⑤ 加倍为 $(1,1)^T$],
) <endE>
