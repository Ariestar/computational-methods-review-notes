#import "template.typ": *

= 第二章 线性方程组直接法：Gauss 消元与矩阵三角分解

#block(fill: rgb("#F3F6FA"), stroke: (left: 3pt + navy), inset: 1em, radius: (right: 3pt))[
  #set par(first-line-indent: 0em)
  #text(size: 9.8pt)[
    #strong[本章主线]：解 $A x = b$ 的直接法分两步：先把 $A$ 化成三角阵（消元 / 分解），再回代求解。
    Gauss 消元等价于 Doolittle 分解 $A = L U$#linebreak() 带行交换就是列主元 $P A = L U$#linebreak() 
    对称正定矩阵有更省运算、无需选主元的 Cholesky 分解 $A = G G^T$ 与 $A = L D L^T$#linebreak() 
    三对角矩阵有专门的追赶法。所有方法的目标都是把 $O(n^3)$ 的消元组织得既省运算又数值稳定。
  ]
]

#exam("本章重点分级")[
  #table(
    columns: (1.5fr, 0.6fr, 2.5fr),
    align: (left, center, left),
    stroke: 0.4pt + rgb("#C9D3E0"),
    fill: (_, y) => if y == 0 { rgb("#E8EEF6") },
    table.header([知识点], [等级], [常见考法]),
    [Cramer 法则与运算量], [★], [运算量阶乘级#linebreak() 为什么不用],
    [Gauss 消元与回代], [★★★], [手算消元#linebreak() 运算量 $2/3 n^3$#linebreak() 小主元失稳例子],
    [列主元 / 全主元], [★★★], [选择主元#linebreak() $P A = L U$#linebreak() 换行对 $b$ 的影响],
    [顺序主子式与主元], [★★], [主元非零 $<=>$ 各阶顺序主子式非零],
    [Doolittle / Crout 分解], [★★★], [求 $L, U$#linebreak() $L y = b$，$U x = y$#linebreak() 唯一性],
    [Cholesky 与改进平方根法], [★★★], [SPD 判断#linebreak() $G G^T$#linebreak() $L D L^T$#linebreak() 解方程],
    [追赶法（三对角）], [★★], [Crout 形式#linebreak() $L y = f$，$U x = y$ 递推],
  )
]

#insight("本章一句话")[
  Gauss 消元、LU 分解、Cholesky 分解本质上是同一件事的三种说法：
  #hl[把 $A$ 拆成容易求解的三角因子]，把“解一次方程”变成“分解一次 + 三角求解”。
  带主元是为了数值稳定，Cholesky / $L D L^T$ 是利用对称正定性省一半工作量，追赶法是利用三对角稀疏性把 $O(n^3)$ 降到 $O(n)$。
]

== Cramer 法则与 Gauss 消元

#note("Cramer 法则为什么不可用")[
  $x_i = det(A_i) / det(A)$，其中 $A_i$ 是把 $A$ 第 $i$ 列换为 $b$。每个 $n$ 阶行列式有 $n!$ 项，每项 $n$ 个因子#linebreak() 
  计算 $n+1$ 个行列式再加 $n$ 次除法，乘除法次数
  $ N = (n+1)(n-1) n! + n = O((n+1)!). $
  $n = 8$ 时约 $2 times 10^6$ 次，$n = 20$ 时约 $9.7 times 10^(20)$ 次#linebreak() 而 Gauss 消元只需约 $2/3 n^3$ 次（$n=20$ 时约 $5 times 10^3$）。
  因此 Cramer 法则只具理论意义（证明解存在唯一），实际计算不用。
]

#defn("Gauss 消元（行消元 + 回代）")[
  记 $A^((1)) = A$，$b^((1)) = b$。对 $k = 1, 2, dots, n-1$：
  #linebreak()
  1. 设主元 $a_(k k)^((k)) != 0$，计算乘数
  $ m_(i k) = (a_(i k)^((k)))/(a_(k k)^((k))), quad i = k+1, dots, n. $
  2. 用第 $k$ 行消去第 $i$ 行（$i > k$）：
  $ a_(i j)^((k+1)) = a_(i j)^((k)) - m_(i k) a_(k j)^((k)), quad j = k+1, dots, n, $
  $ b_i^((k+1)) = b_i^((k)) - m_(i k) b_k^((k)), quad a_(i k)^((k+1)) = 0. $
  #linebreak()
  消元后得 $A^((n)) x = b^((n))$，$A^((n)) = U$ 上三角。回代：
  $ x_n = (b_n^((n)))/(a_(n n)^((n))), quad x_k = (b_k^((k)) - sum_(j=k+1)^n a_(k j)^((k)) x_j)/(a_(k k)^((k))), quad k = n-1, dots, 1. $
  #linebreak()
  注：课件把乘数记作 $l_(i k) = -a_(i k)^((k)) / a_(k k)^((k))$，更新写成 $a_(i j)^((k+1)) = a_(i j)^((k)) + l_(i k) a_(k j)^((k))$，与上式只差一个符号。
  本笔记统一用正乘数 $m_(i k)$（减去 $m_(i k)$ 倍第 $k$ 行），而 $L$ 中的元素就是 $m_(i k)$。
]

#thm("Gauss 消元运算量")[
  消元第 $k$ 步需要 $(n-k)^2$ 次乘法、$(n-k)^2$ 次加法（更新 $a_(i j)$ 与 $b_i$ 共 $(n-k)(n-k+1)$ 次加 / 乘）与 $n-k$ 次除法。
  累加得消元约 $n^3/3$ 次乘法 + $n^3/3$ 次加法 + $n^2/2$ 次除法#linebreak() 回代约 $n^2/2$ 次乘法 + $n^2/2$ 次加法 + $n$ 次除法。
  总运算量（乘除法计）约为
  $ N approx n^3/3 + n^3/3 + n^2/2 + n^2/2 = 2/3 n^3 + O(n^2) = O(n^3). $
  如果只做乘法计，LU 分解约 $n^3/3$ 次（加上回代 $n^2/2$）。Doolittle / Crout 的运算量与 Gauss 消元同阶同常数。
]

#thm("主元与顺序主子式")[
  消元过程中所有主元 $a_(k k)^((k)) != 0$（$k=1,dots,n$）的充要条件是 $A$ 的#hl[各阶顺序主子式 $Delta_k != 0$]（$k=1,dots,n$）。
  其中 $Delta_k = det(A_(1:k, 1:k))$ 为左上角 $k times k$ 子式。
]
#proofidea("主元与主子式")[
  消元不改变左上角 $k$ 阶顺序主子式的行列式（行倍加不改变行列式）#linebreak() 而消元完成后左上角 $k$ 阶块是上三角 $U_(1:k,1:k)$，
  其行列式为 $a_(1 1)^((1)) a_(2 2)^((2)) dots a_(k k)^((k))$。故 $Delta_k = product_(i=1)^k a_(i i)^((i))$。
  于是所有 $a_(k k)^((k)) != 0 <==> $ 所有 $Delta_k != 0$。
]

#example("小主元导致的数值灾难（8 位有效数字）")[
  解
  $ cases(10^(-9) x_1 + x_2 = 1, x_1 + x_2 = 2). $
  精确解：第二式减第一式得 $(1 - 10^(-9)) x_1 = 1$，故
  $ x_1 = 1/(1 - 10^(-9)) approx 1 + 10^(-9), quad x_2 = 2 - x_1 approx 1 - 10^(-9). $
  #linebreak()
  若不换行：用第一行消第二行，$m = 10^9$，第二行变为 $x_2 - 10^9 x_2 = 2 - 10^9$，即 $(1 - 10^9) x_2 = 2 - 10^9$。
  由于只保留 8 位有效数字，$1 - 10^9$ 舍入为 $-10^9$，$2 - 10^9$ 舍入为 $-10^9$，得 $x_2 = 1$，再回代 $10^(-9) x_1 + 1 = 1$ 得 $x_1 = 0$，完全错误。
  #linebreak()
  若先换行（列主元）：取绝对值大的 $1$ 作主元，消去后 $x_2$ 的方程变为 $(1 - 10^(-9)) x_2 = 1 - 2 times 10^(-9)$，
  数值上稳定得多，得 $x_2 approx 1$，$x_1 approx 1$（误差约 $10^(-9)$）。
]

#algo("列主元 Gauss 消元（Gaussian Elimination with Partial Pivoting）")[
  对 $k = 1, dots, n-1$：
  + 选主元：找 $p in {k, k+1, dots, n}$ 使 $|a_(p k)^((k))| = max_(k <= i <= n) |a_(i k)^((k))|$。若最大值为 0，则 $A$ 奇异或列相关，停止。
  + 换行：交换第 $p$ 行与第 $k$ 行（$A$ 与 $b$ 同时换）。
  + 消元：对 $i = k+1, dots, n$，计算 $m_(i k) = a_(i k)^((k)) / a_(k k)^((k))$，然后
    $a_(i j)^((k+1)) = a_(i j)^((k)) - m_(i k) a_(k j)^((k))$（$j >= k+1$），$b_i^((k+1)) = b_i^((k)) - m_(i k) b_k^((k))$。
  #linebreak()
  最后回代。列主元不改变方程组的解，但会记录行置换 $P$，使分解形式为 $P A = L U$。
]

#defn("全主元消去法")[
  第 $k$ 步在右下角 $(n-k+1) times (n-k+1)$ 子矩阵中选绝对值最大元素，
  $|a_(p q)^((k))| = max_(k <= i, j <= n) |a_(i j)^((k))| != 0. $
  交换第 $p$ 行与第 $k$ 行（$b$ 同步），再交换第 $q$ 列与第 $k$ 列，并记录未知量 $x_q$ 与 $x_k$ 的位置交换，解完后换回。
  全主元更稳定，但每步要搜索 $O((n-k)^2)$ 个元素，计算量增加#linebreak() 实际中列主元已足够稳定。
]

== 初等矩阵与三角分解

#defn("三种初等变换矩阵")[
  + #strong[对换矩阵] $I_(i j)$：交换第 $i$ 行（或列）与第 $j$ 行（或列）#linebreak() $I_(i j) = I_(i j)^T = I_(i j)^(-1)$。
  + #strong[倍乘矩阵] $I_i(k)$：第 $i$ 行（或列）乘 $k$#linebreak() $I_i(k)^T = I_i(k)$，$I_i(k)^(-1) = I_i(1/k)$。
  + #strong[倍加矩阵] $I_(i j)(k)$：第 $j$ 行加 $k$ 倍第 $i$ 行（左乘）#linebreak() $I_(i j)(k)^T = I_(j i)(k)$，$I_(i j)(k)^(-1) = I_(i j)(-k)$。
  #linebreak()
  左乘做行变换，右乘做列变换。Gauss 消元每一步就是左乘一个倍加矩阵。
]

#thm("Gauss 消元 = Doolittle 分解 A = L U")[
  设消元过程中主元 $a_(1 1)^((1)), dots, a_(n-1,n-1)^((n-1))$ 均非零。第 $k$ 步消元矩阵为
  $ L_k = I - m_k e_k^T, quad m_k = (0, dots, 0, m_(k+1,k), dots, m_(n k))^T, $
  左乘 $L_k$ 相当于“第 $i$ 行减去 $m_(i k)$ 倍第 $k$ 行”。于是
  $ L_(n-1) L_(n-2) dots L_1 A = U, quad A = L_1^(-1) L_2^(-1) dots L_(n-1)^(-1) U = L U, $
  其中
  $ L = mat(1, 0, dots, 0; m_(2 1), 1, dots, 0; dots.v, dots.v, dots.down, dots.v; m_(n 1), m_(n 2), dots, 1) $
  是单位下三角矩阵（对角元全为 1），$U$ 是上三角矩阵（对角元为各步主元）。
  这个分解称为 #strong[Doolittle 分解]#linebreak() 若要求 $U$ 是单位上三角、$L$ 是下三角，则称 #strong[Crout 分解]。
]

#thm("顺序主子式与 LU 唯一性")[
  + 若 $A$ 各阶顺序主子式 $Delta_1, dots, Delta_(n-1) != 0$，则 $A$ 存在唯一的 Doolittle 分解 $A = L U$（$L$ 单位下三角）。
  + 若 $A$ 的各阶顺序主子阵非奇异，则存在唯一的 $L D R$ 分解（$L$ 单位下三角，$D$ 对角，$R$ 单位上三角）#linebreak() 当 $A$ 对称时退化为 $A = L D L^T$。
  + 若 $A$ 非奇异，则 LU 分解存在但不唯一（例如 $L$ 对角元不要求 1 时可自由缩放）#linebreak() Doolittle 与 Crout 规范化后都唯一。
]

#algo("Doolittle 分解（按行 k 递推）")[
  输入 $A = (a_(i j))$。对 $k = 1, 2, dots, n$：
  + 算 $U$ 的第 $k$ 行（$j >= k$）：
    $ u_(k j) = a_(k j) - sum_(s=1)^(k-1) l_(k s) u_(s j). $
  + 算 $L$ 的第 $k$ 列（$i > k$）：
    $ l_(i k) = (a_(i k) - sum_(s=1)^(k-1) l_(i s) u_(s k))/(u_(k k)), quad l_(k k) = 1. $
  #linebreak()
  实际计算顺序：第 1 行 $u_(1 j) = a_(1 j)$#linebreak() 第 1 列 $l_(j 1) = a_(j 1)/u_(1 1)$#linebreak() 
  第 2 行 $u_(2 j) = a_(2 j) - l_(2 1) u_(1 j)$#linebreak() 第 2 列 $l_(j 2) = (a_(j 2) - l_(j 1)u_(1 2))/u_(2 2)$#linebreak() 依次交替。
]

#example("Doolittle 分解与求解（复习课 p21）")[
  设
  $ A = mat(2, -1, 1; 4, 1, 4; -2, 4, 5), quad b = vec(-1, 2, 1). $
  #linebreak()
  第 1 行：$U$ 的第 1 行 $= (2, -1, 1)$#linebreak() 第 1 列：$l_(2 1) = 4/2 = 2$，$l_(3 1) = -2/2 = -1$。
  #linebreak()
  第 2 行：$u_(2 2) = a_(2 2) - l_(2 1) u_(1 2) = 1 - 2(-1) = 3$#linebreak() 
  $u_(2 3) = 4 - 2(1) = 2$。
  第 2 列：$l_(3 2) = (a_(3 2) - l_(3 1) u_(1 2))/u_(2 2) = (4 - (-1)(-1))/3 = 3/3 = 1$。
  #linebreak()
  第 3 行：$u_(3 3) = a_(3 3) - l_(3 1) u_(1 3) - l_(3 2) u_(2 3) = 5 - (-1)(1) - 1(2) = 4$。
  因此
  $ L = mat(1, 0, 0; 2, 1, 0; -1, 1, 1), quad U = mat(2, -1, 1; 0, 3, 2; 0, 0, 4). $
  #linebreak()
  解 $L y = b$（前代）：
  $ y_1 = -1, quad y_2 = 2 - 2(-1) = 4, quad y_3 = 1 - (-1)(-1) - 1(4) = -4. $
  解 $U x = y$（回代）：
  $ x_3 = (-4)/4 = -1, quad x_2 = (4 - 2(-1))/3 = 2, quad x_1 = (-1 - (-1)(2) - 1(-1))/2 = 1. $
  所以 $x = (1, 2, -1)^T$。验算 $A x = (2 - 2 - 1, 4 + 2 - 4, -2 + 8 - 5)^T = (-1, 2, 1)^T = b$。
]

#note("Crout 分解")[
  Crout 分解要求 $U$ 对角元为 1（$L$ 为一般下三角）。它与 Doolittle 的关系：若 $A = L_D U_D$（Doolittle），取 $D = diag(u_(k k))$，
  则 $A = (L_D D) D^(-1) U_D$，$L_c = L_D D$ 是下三角，$U_c = D^(-1) U_D$ 是单位上三角。两种分解的 $L, U$ 对角元素对调了归一化方式，计算量相同。
  #linebreak()
  实际解方程时，若用 Crout：$A = L_c U_c$，解 $L_c y = b$ 后 $U_c x = y$，$U_c$ 对角为 1，最后一步无需除法。
]

#example("为什么 L 的对角元取 1？")[
  $A = L U$ 中 $L$ 与 $U$ 的缩放自由度：若 $L$ 第 $i$ 行乘 $c_i$，$U$ 第 $i$ 行除以 $c_i$，乘积不变。
  Doolittle 规定 $l_(i i) = 1$，消除了这个自由度，使分解唯一#linebreak() Crout 规定 $u_(i i) = 1$，同样唯一。
  若不规定，$A = L U$ 不唯一，无法写成固定的算法。
]

#algo("列主元的 P A = L U 分解")[
  对 $A$ 做列主元 Gauss 消元时，第 $k$ 步先选主元行 $p$ 并交换行。记录所有换行为一个置换矩阵 $P$（$P$ 是若干次对换矩阵的乘积，$P^T = P^(-1)$）。
  消元结束后，矩阵的“原始顺序”自动满足
  $ P A = L U, quad L " 单位下三角", quad U " 上三角". $
  求解 $A x = b$：$P A x = P b <==> L U x = P b$，先解 $L y = P b$，再解 $U x = y$。
  #linebreak()
  注意：换行时 $b$ 必须同步换#linebreak() $L$ 中已算出的前 $k-1$ 列元素不交换（它们记录的是消元历史，不能跟着换）。
]

#example("列主元 LU 分解（复习课 p81，含严格列主元补注）")[
  设
  $ A = mat(0, 2, 1; 2, 1, 0; 1, 3, 2), quad b = vec(3, 3, 6). $
  #linebreak()
  按习题答案的做法：第 1 步选列主元，$|a_(2 1)| = 2$ 最大，交换第 1、2 行：
  $ P = mat(0, 1, 0; 1, 0, 0; 0, 0, 1), quad P A = mat(2, 1, 0; 0, 2, 1; 1, 3, 2), quad P b = vec(3, 3, 6). $
  消去第 1 列：$m_(3 1) = 1/2$，第 3 行变为 $(0, 5/2, 2)$，$b_3$ 变为 $6 - 3/2 = 9/2$。
  第 2 列取 $m_(3 2) = (5/2)/2 = 5/4$，第 3 行变为 $(0, 0, 3/4)$。于是
  $ L = mat(1, 0, 0; 0, 1, 0; 1/2, 5/4, 1), quad U = mat(2, 1, 0; 0, 2, 1; 0, 0, 3/4). $
  解 $L y = P b$：$y_1 = 3$，$y_2 = 3$，$y_3 = 6 - (1/2)(3) - (5/4)(3) = 6 - 21/4 = 3/4$。
  解 $U x = y$：$x_3 = (3/4)/(3/4) = 1$，$x_2 = (3 - 1)/2 = 1$，$x_1 = (3 - 1)/2 = 1$。故 $x = (1, 1, 1)^T$。
  #linebreak()
  #strong[严格每步列主元补注]：第 2 步未消元行中 $|5/2| > |2|$，若严格按列主元还应交换第 2、3 行，
  得到 $P' = mat(0, 1, 0; 0, 0, 1; 1, 0, 0)$，$L' = mat(1, 0, 0; 1/2, 1, 0; 0, 4/5, 1)$，
  $U' = mat(2, 1, 0; 0, 5/2, 2; 0, 0, -3/5)$#linebreak() 解同样为 $(1, 1, 1)^T$。
  考试若题目明确“每一步选主元”，建议写出第 2 步换行#linebreak() 若只问 $P A = L U$ 分解，两种分解都合法，验证 $P A = L U$ 即可。
]

== 对称正定矩阵：Cholesky 分解与 $L D L^T$

#thm("对称正定矩阵的基本性质")[
  设 $A in RR^(n times n)$ 对称正定（记 $A = A^T > 0$，即 $forall x != 0,$ $x^T A x > 0$），则：
  + $A^(-1)$ 对称正定#linebreak() 
  + $A$ 的各阶顺序主子阵 $A_p$ 也对称正定#linebreak() 
  + $A$ 的特征值全为正实数#linebreak() 
  + 各阶顺序主子式 $det(A_p) > 0$。
  #linebreak()
  等价判定：对称矩阵 $A$ 正定 $<=>$ 所有特征值 $> 0$ $<=>$ 所有顺序主子式 $> 0$ $<=>$ 存在可逆 $G$ 使 $A = G G^T$。
]

#thm("Cholesky 分解（平方根法）")[
  若 $A$ 对称正定，则存在唯一的下三角矩阵 $G$（对角元取正）使
  $ A = G G^T, quad G = mat(g_(1 1), 0, dots, 0; g_(2 1), g_(2 2), dots, 0; dots.v, dots.v, dots.down, dots.v; g_(n 1), g_(n 2), dots, g_(n n)), quad g_(i i) > 0. $
  按列计算（$j = 1, 2, dots, n$）：
  $ g_(j j) = (a_(j j) - sum_(k=1)^(j-1) g_(j k)^2)^(1/2), $
  $ g_(i j) = (a_(i j) - sum_(k=1)^(j-1) g_(i k) g_(j k))/(g_(j j)), quad i = j+1, dots, n. $
  计算顺序：$g_(1 1) -> g_(2 1) -> dots -> g_(n 1) -> g_(2 2) -> g_(3 2) -> dots -> g_(n 2) -> dots -> g_(n n)$。
]
#proofidea("Cholesky 存在性与公式")[
  由 SPD 知各阶顺序主子式 $> 0$，故存在唯一 Doolittle 分解 $A = L U$。由 $A = A^T$ 得 $L U = U^T L^T$，
  比较对角元得 $u_(i i) > 0$。令 $D = diag(u_(1 1), dots, u_(n n))$，$U_0 = D^(-1) U$ 是单位上三角#linebreak() 
  由唯一性 $L = U_0^T$，故 $A = L D L^T$。
  再取 $D^(1/2) = diag(sqrt(u_(i i)))$，$G = L D^(1/2)$，则 $A = G G^T$。
  比较 $a_(i j) = sum_(k=1)^(min(i,j)) g_(i k) g_(j k)$，对 $i >= j$ 得 $a_(j j) = sum_(k=1)^(j-1) g_(j k)^2 + g_(j j)^2$，
  解出 $g_(j j)$#linebreak() 对 $i > j$ 得 $a_(i j) = sum_(k=1)^(j-1) g_(i k) g_(j k) + g_(i j) g_(j j)$，解出 $g_(i j)$。
]

#algo("用 Cholesky 解 A x = b")[
  + 判断 $A$ 对称正定（顺序主子式全正或特征值全正）。
  + 按列算 $G$：$g_(j j) = sqrt(a_(j j) - sum_(k<j) g_(j k)^2)$，
    $g_(i j) = (a_(i j) - sum_(k<j) g_(i k) g_(j k))/g_(j j)$。
  + 解 $G y = b$（前代）：$y_i = (b_i - sum_(k=1)^(i-1) g_(i k) y_k)/g_(i i)$，$i = 1, dots, n$。
  + 解 $G^T x = y$（回代）：$x_j = (y_j - sum_(k=j+1)^n g_(k j) x_k)/g_(j j)$，$j = n, dots, 1$。
  #linebreak()
  优点：无需选主元（SPD 保证主元 $g_(j j)^2 > 0$）#linebreak() 存储只需 $n(n+1)/2$ 个元素#linebreak() 运算量约 $n^3/3$ 次乘加（约为 LU 的一半）加 $n$ 次开方。
]

#algo("改进平方根法 A = L D Lᵀ（避免开方）")[
  令 $A = L D L^T$，$L$ 单位下三角，$D = diag(d_1, dots, d_n)$。按列 $j = 1, dots, n$：
  $ d_j = a_(j j) - sum_(k=1)^(j-1) l_(j k)^2 d_k, $
  $ l_(i j) = (a_(i j) - sum_(k=1)^(j-1) l_(i k) l_(j k) d_k)/(d_j), quad i = j+1, dots, n. $
  解方程：$L D L^T x = b$。先解 $L y = b$（$y_i = b_i - sum_(k<i) l_(i k) y_k$），
  再解 $D L^T x = y$：$x_j = (y_j)/(d_j) - sum_(k=j+1)^n l_(k j) x_k$（从 $n$ 到 1 回代）。
  #linebreak()
  与 Cholesky 关系：$G = L D^(1/2)$，$g_(j j) = sqrt(d_j)$，$D = diag(g_(j j)^2)$。
]

#example("Cholesky 分解（复习课 p24）")[
  设
  $ A = mat(4, 2, -2; 2, 10, 5; -2, 5, 9). $
  判断 SPD：顺序主子式 $Delta_1 = 4 > 0$，$Delta_2 = 40 - 4 = 36 > 0$，$det A = 4(90 - 25) - 2(18 + 10) + (-2)(10 + 20) = 260 - 56 - 60 = 144 > 0$，故正定。
  #linebreak()
  按列计算：
  $ g_(1 1) = sqrt(4) = 2, quad g_(2 1) = 2/2 = 1, quad g_(3 1) = -2/2 = -1. $
  $ g_(2 2) = sqrt(10 - 1^2) = 3, quad g_(3 2) = (5 - (-1)(1))/3 = 6/3 = 2. $
  $ g_(3 3) = sqrt(9 - (-1)^2 - 2^2) = sqrt(4) = 2. $
  所以
  $ G = mat(2, 0, 0; 1, 3, 0; -1, 2, 2), quad G G^T = A. $
  #linebreak()
  写成 $A = L D L^T$：$G = L diag(2, 3, 2)$，故
  $ L = mat(1, 0, 0; 1/2, 1, 0; -1/2, 2/3, 1), quad D = op("diag")(4, 9, 4). $
]

#example("Cholesky 解方程（复习课 p82）")[
  $ A = mat(9, 6; 6, 8), quad b = vec(3, -2). $
  顺序主子式 $9 > 0$，$det A = 72 - 36 = 36 > 0$，故 SPD。
  $ G = mat(3, 0; 2, 2) quad (g_(1 1) = 3, g_(2 1) = 6/3 = 2, g_(2 2) = sqrt(8 - 4) = 2). $
  $ G y = b: quad 3 y_1 = 3 => y_1 = 1, quad 2 y_1 + 2 y_2 = -2 => y_2 = -2. $
  $ G^T x = y: quad 3 x_1 + 2 x_2 = 1, quad 2 x_2 = -2 => x_2 = -1, x_1 = 1. $
  故 $x = (1, -1)^T$#linebreak() 验算 $A x = (9 - 6, 6 - 8)^T = (3, -2)^T$。
]

== 追赶法（三对角方程组）

#defn("三对角矩阵与追赶法")[
  设
  $ A = mat(b_1, c_1, 0, dots, 0; a_2, b_2, c_2, dots, 0; 0, a_3, b_3, dots.down, 0; dots.v, dots.v, dots.down, dots.down, c_(n-1); 0, 0, dots, a_n, b_n). $
  对 $A$ 作 Crout 分解 $A = L U$，其中 $L$ 是下双对角（对角元 $beta_i$，下次对角元 $a_i$），$U$ 是上双对角（对角元 1，上次对角元 $gamma_i$）。
  推导得递推：
  $ beta_1 = b_1, quad gamma_1 = c_1 / beta_1, quad beta_i = b_i - a_i gamma_(i-1), quad gamma_i = c_i / beta_i quad (i = 2, dots, n-1), quad beta_n = b_n - a_n gamma_(n-1). $
  #linebreak()
  解 $A x = f$（右端也常记 $f$）：
  先解 $L y = f$（追）：
  $ y_1 = f_1 / beta_1, quad y_i = (f_i - a_i y_(i-1))/beta_i quad (i = 2, dots, n). $
  再解 $U x = y$（赶）：
  $ x_n = y_n, quad x_i = y_i - gamma_i x_(i+1) quad (i = n-1, dots, 1). $
  运算量 $O(n)$（约 $5 n$ 次乘除），存储 $O(n)$。
]
#note("追赶法的适用条件")[
  若 $A$ 是三对角严格对角占优（$|b_i| > |a_i| + |c_i|$），或 $A$ 对称正定，则追赶法中的分母 $beta_i != 0$，算法稳定无需选主元。
  若 $beta_i$ 可能为零，需要做三对角的选主元（部分选主元）变体。
]

#summary("第二章")[
  + #strong[Gauss 消元]：消元 + 回代，主元非零 $<=>$ 各阶顺序主子式非零#linebreak() 运算量 $2/3 n^3$#linebreak() 小主元会引起舍入误差爆炸。
  + #strong[选主元]：列主元（每列对角线以下选最大，行交换）、全主元（右下子阵选最大，行 + 列交换，记录变量位置）#linebreak() 列主元形式 $P A = L U$。
  + #strong[Doolittle]：$L$ 单位下三角，公式 $u_(k j) = a_(k j) - sum_(s<k) l_(k s) u_(s j)$，
    $l_(i k) = (a_(i k) - sum_(s<k) l_(i s) u_(s k))/u_(k k)$#linebreak() 解 $L y = b$，$U x = y$。Crout 则 $U$ 单位上三角。
  + #strong[Cholesky]：仅对 SPD，$A = G G^T$，$G$ 下三角对角正#linebreak() 按列公式#linebreak() $G y = b$，$G^T x = y$#linebreak() 无需选主元，运算量约 $n^3/3$。
  + #strong[$L D L^T$]：$d_j = a_(j j) - sum_(k<j) l_(j k)^2 d_k$，$l_(i j) = (a_(i j) - sum_(k<j) l_(i k) l_(j k) d_k)/d_j$#linebreak() 避免开方。
  + #strong[追赶法]：三对角 Crout#linebreak() $beta_i = b_i - a_i gamma_(i-1)$，$gamma_i = c_i/beta_i$#linebreak() 前代 $y_i = (f_i - a_i y_(i-1))/beta_i$，回代 $x_i = y_i - gamma_i x_(i+1)$。
]

#method("LU / Cholesky 计算题的标准步骤")[
  + #strong[先看矩阵]：一般矩阵 → Doolittle#linebreak() 对称正定 → Cholesky 或 $L D L^T$#linebreak() 三对角 → 追赶法#linebreak() 
    若某步主元为 0 或很小 → 列主元 $P A = L U$。
  + #strong[写清每一步]：Doolittle 按“第 $k$ 行 → 第 $k$ 列”交替#linebreak() Cholesky 按列 $g_(j j) → g_(i j)$#linebreak() 别跳步。
  + #strong[解方程分两步]：$L y = b$ 前代，$U x = y$ 回代#linebreak() $P A = L U$ 时右端先变 $P b$。
  + #strong[验算]：$L U = A$（或 $G G^T = A$）#linebreak() $A x = b$#linebreak() Cholesky 对角元必须为正。
]

#method("判断“能否直接 LU / 是否需要选主元”")[
  + 若题目给出 $A$ 的顺序主子式全非零（或 $A$ SPD），可直接 Doolittle / Cholesky，不必选主元。
  + 若第一列主元为 0（如 $a_(1 1) = 0$ 但矩阵可逆），必须选主元#linebreak() 若主元很小，也应选主元。
  + $A$ 对称正定：Cholesky 稳定，绝不会出现零主元。
  + 严格对角占优：Gauss 消元稳定（主元不会太小，作业题 2.1 第 8 题：消去一步后仍严格对角占优）。
]

#warn("本章高频易错清单")[
  + Doolittle 的 $L$ 对角元是 1，公式里 $u_(k k)$ 是 $U$ 的对角元，不要与 $a_(k k)$ 混淆。
  + $L y = b$ 用前代（从上往下），$U x = y$ 用回代（从下往上）#linebreak() 上下三角搞反必错。
  + 列主元换行后右端 $b$ 要同步换#linebreak() $L$ 中已经算好的列不能跟着换。
  + Cholesky 只适用于对称正定矩阵#linebreak() 计算 $g_(j j)$ 时根号内为负说明不是 SPD 或前面算错。
  + $L D L^T$ 中 $l_(i i) = 1$，$D$ 对角元是 $d_j$（不是 $sqrt(d_j)$）#linebreak() 关系 $G = L D^(1/2)$。
  + 追赶法公式下标从 2 起，$gamma_n$ 不需要算#linebreak() 最后 $x_n = y_n$ 不是除以 $beta_n$（因为 $U$ 单位上三角）。
  + 运算量问题：LU 分解本身约 $n^3/3$ 次乘除，加上回代 $n^2/2$ 才是 $n^3/3 + n^2/2$#linebreak() Gauss 消元整体（含 $b$）约 $2/3 n^3$ 次乘加。问“LU 分解运算量”与“解方程总运算量”不同，答题说明口径。
]
