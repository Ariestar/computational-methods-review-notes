#import "template.typ": *

= 第一章 基础知识：误差、浮点、范数与条件数 <beginA>
#import "review.typ": start, recap
#start("A", [输入偏一点，结果最多偏多少？], [误差来源 → 选范数 → 估计放大倍数], [绝对值、特征值], [列和、行和与谱范数], [右端扰动相对界], [问题病态与算法稳定性])

#exam("本章重点分级")[
  #table(
    columns: (1.5fr, 0.6fr, 2.5fr),
    align: (left, center, left),
    stroke: 0.4pt + rgb("#C9D3E0"),
    fill: (_, y) => if y == 0 { rgb("#E8EEF6") },
    table.header([知识点], [等级], [常见考法]),
    [误差、相对误差、有效数字], [★★], [有效数字位数判断#linebreak() 误差传播估算],
    [误差传播与算法设计], [★★★], [单 / 多变量误差公式#linebreak() 避免相近数相减#linebreak() Horner],
    [浮点数与舍入误差], [★★], [规格化浮点、机器精度、$u = 1/2 beta^(1-t)$、$op("fl")(x)$],
    [向量范数、等价性], [★★★], [验证范数三公理#linebreak() $1,2,infinity$ 范数#linebreak() 等价常数],
    [矩阵范数、算子范数], [★★★], [$||A||_1, ||A||_infinity, ||A||_2, ||A||_F$#linebreak() 相容性#linebreak() 谱范数],
    [范数性质与逆矩阵界], [★★★], [$||A^(-1)|| >= 1/(||A||)$#linebreak() $||(I +- A)^(-1)||$ 界#linebreak() $||A^(-1)-B^(-1)||$],
    [条件数], [★★★], [$b$ 与 $A$ 扰动界#linebreak() 谱条件数#linebreak() 病态判断],
  )
]


== 误差来源与误差度量
#block(sticky: true, below: 4pt)[#text(fill: teal, weight: "bold")[先看]　精度要求先改写成绝对误差限，再比较有效位数]

#defn("误差的来源")[
  用计算机解决实际问题的过程是：实际问题 → 数学模型 → 数值方法 → 程序计算。相应地有四类误差：
  + #strong[模型误差]：实际问题抽象成数学模型时忽略的因素
  + #strong[观测误差]：测量模型参数产生的误差
  + #strong[截断误差（方法误差）]：用有限步算法近似无限过程（如 Taylor 展开截断、数值积分）产生的误差
  + #strong[舍入误差]：机器字长有限，实数用浮点数近似表示与运算产生的误差。
  数值分析通常#key[假定数学模型准确]，只研究截断误差与舍入误差对计算结果的影响。
]

#defn("绝对误差、相对误差与误差限")[
  设 $x^*$ 为精确值，$x$ 为近似值：
  + #strong[绝对误差]：$e = x - x^*$（也有教材写 $x^* - x$，只差符号）#linebreak() 其绝对值上界 $epsilon^*$ 称为#strong[绝对误差限]，工程记作 $x = x^* plus.minus epsilon^*$，即 $|x - x^*| <= epsilon^*$。
  + #strong[相对误差]：$e_r = (x - x^*)/x^*$（$x^* != 0$）。真值未知时常用 $e_r approx e/x$（$x != 0$），并以相对误差限 $epsilon_r^* = (epsilon^*)/(|x|)$ 估计。
  + 绝对误差相同的两个近似值，数值越大越精确#linebreak() 因此 #hl[衡量精确程度应看相对误差]。
]

#example("有效数字", question: [
  #strong[题目：] 以 $3.1415$ 近似 $pi$，按绝对误差限判断最多有几位有效数字。再把 $42.195$ 和 $0.0375551$ 分别四舍五入到 4 位有效数字。
])[
  #strong[解：] 把近似值写成十进制规格化形式
  $ x = plus.minus 0.a_1 a_2 dots a_n times 10^m, quad a_1 != 0. $
  若 $|x - x^*| <= 0.5 times 10^(m-n)$，则称 $x$ 有 #hl[$n$ 位有效数字]（即从第一个非零数字起数到第 $n$ 位，末位按四舍五入得到）。
  #linebreak()
  例：$x^* = pi = 3.14159265 dots$，取 $x = 3.1415$。写成 $0.31415 times 10^1$，$m = 1$。
  $|3.1415 - pi| = 0.00009265... <= 0.5 times 10^(-3) = 0.5 times 10^(1-4)$，故有 #strong[4 位]有效数字（作为 $pi$ 的近似值，前 4 位 $3,1,4,1$ 可靠#linebreak() 虽然写出了 5 位数字，但末位 5 已不可靠）。
  #linebreak()
  练习：$42.195$ 取 4 位有效数字 $approx 42.20$（末尾 0 必须保留，表示精度到百分位）#linebreak() $0.0375551$ 取 4 位有效数字 $approx 0.03756$。
]

#warn("有效数字的常见坑")[
  + 数 $n$ 是“从第一个非零数字起”的有效位，不是小数位数#linebreak() $0.03756$ 有 4 位有效数字，不是 5 位。
  + 四舍五入后末尾的 $0$ 不能省略：$42.20$ 表示精确到 $0.01$，$42.2$ 只有 3 位有效数字。
  + 有效数字位数与相对误差限的关系：若 $x$ 有 $n$ 位有效数字，则
    $ |e_r| <= 1/(2 a_1) times 10^(1-n) <= 5 times 10^(-n) quad (a_1 >= 1). $
    反过来，若 $|e_r| <= 1/(2(a_1+1)) times 10^(1-n)$，则至少有 $n$ 位有效数字。
]

== 误差传播与算法设计
#block(sticky: true, below: 4pt)[#text(fill: teal, weight: "bold")[先看]　传播看导数，算法改写优先避免两个近似相等的数相减]

#thm("单变量与多变量误差传播（一阶）")[
  设 $x^*$ 是 $x$ 的近似值，$f$ 可微。
  + 单变量：在 $x^*$ 处 Taylor 展开并略去高阶项，
    $ e(f(x^*)) = f(x) - f(x^*) approx f'(x^*) e(x^*), quad e_r(f) approx (x^* f'(x^*)) / (f(x^*)) e_r(x^*). $
    系数 $C_p = |(x f'(x)) / f(x)|$ 称为#strong[函数条件数]：$C_p$ 大时，$x$ 的微小相对误差会被 $f$ 放大，称 $f$ 在 $x$ 处#strong[病态]。
  + 多变量：$f(u, v)$，近似值 $(u^*, v^*)$，
    $ e(f) approx (partial f) / (partial u) e(u^*) + (partial f) / (partial v) e(v^*). $
    更一般地，$e(f) approx sum_i (partial f) / (partial x_i) e(x_i)$。
]
#proofidea("一阶误差传播")[
  由 Taylor 公式 $f(x) = f(x^*) + f'(x^*)(x - x^*) + O((x - x^*)^2)$。
  当误差足够小时，高阶项相对于一阶项可以忽略#linebreak() 多变量情形保留一阶偏导项。
  注意这是#key[局部一阶近似]，误差大或 $f$ 剧烈变化时不适用。
]

#example("相近数相减会丢有效数字", question: [
  #strong[题目：] 两个近似数 $a_1=0.12345$、$a_2=0.12346$ 各有 5 位有效数字。求差 $a_2-a_1$，解释相消为何放大相对误差。$x$ 接近零时，怎样稳定计算 $sqrt(1+x)-1$ 和 $1-cos x$？
])[
  #strong[解：] $a_2-a_1=0.00001$。若两数均由舍入得到，每个绝对误差至多 $0.5 times 10^(-5)$，则差的绝对误差可达 $10^(-5)$，与差本身同量级，连首位也未必可靠。
  又如 $x$ 很小时计算 $sqrt(1+x) - 1$：直接相减会灾难性抵消#linebreak() 应改写为
  $ sqrt(1+x) - 1 = x / (sqrt(1+x) + 1). $
  类似地：$1 - cos x = 2 sin^2(x/2)$#linebreak() $ln x - ln y = ln(x/y)$#linebreak() $e^x - 1$ 在 $x approx 0$ 用泰勒或 $op("expm1")$。
]

#method("设计数值算法的几条经验")[
  + #strong[避免相近数相减]：分子分母有理化、三角恒等式、对数合并、Taylor 展开。
  + #strong[避免小分母]：除以绝对值很小的数会放大误差#linebreak() 必要时换公式或选主元。
  + #strong[避免大数吃小数]：求和时#hl[从小到大相加]（先加小数，后加大数）。例如
    $S = 1 + 2 + dots + 40 + 10^8$，按升序加保留小项，按降序加小项会被 $10^8$ 吞掉。
  + #strong[减少运算次数]：多项式用 #strong[秦九韶 / Horner 算法]：
    $P_n(x) = a_n x^n + dots + a_0 = (dots((a_n x + a_(n-1))x + a_(n-2))dots)x + a_0,$
    从 $b_n = a_n$，$b_i = b_(i+1) x + a_i$ 递推，乘法 $n$ 次、加法 $n$ 次（直接计算需 $n(n+1)/2$ 次乘法）。
  + #strong[控制误差放大]：只做条件数小的运算#linebreak() 用稳定等价形式（如 $A=Q R$ 代替正规方程）。
]

#note("秦九韶算法示例")[
  $P(x) = 2x^3 - 3x^2 + 4x - 5$，按 $P(x) = ((2x - 3)x + 4)x - 5$ 计算：
  先算 $b_3 = 2$，$b_2 = 2x - 3$，$b_1 = b_2 x + 4$，$b_0 = b_1 x - 5 = P(x)$。只需 3 次乘法、3 次加法。
]

== 浮点数与舍入误差
#block(sticky: true, below: 4pt)[#text(fill: teal, weight: "bold")[先看]　单位舍入误差约束单次舍入，不是全过程误差]

#defn("浮点数系统 F(β, t, m, M)")[
  基为 $beta$、尾数位数为 $t$、阶码范围 $m <= j <= M$ 的规格化浮点数形如
  $ x = plus.minus 0.d_1 d_2 dots d_t times beta^j = plus.minus (sum_(r=1)^t d_r beta^(-r)) beta^j, $
  其中 $1 <= d_1 <= beta - 1$，$0 <= d_i <= beta - 1$（$i >= 2$），$m <= j <= M$。
  它是有限个散点组成的集合，只能表示有限个实数#linebreak() 基为 $beta$ 时尾数末位的单位是 $beta^(j-t)$。
  IEEE 754：单精度 32 位（1 符号位 + 8 阶码 + 23 尾数，隐含前导 1 则有效 24 位）#linebreak() 双精度 64 位（1 + 11 + 52，有效 53 位）。
]

#thm("舍入误差与机器精度")[
  实数 $x_R$ 用最近的浮点数 $x_f$ 表示（四舍五入）：
  $ |x_f - x_R| <= 1/2 beta^(j-t). $
  由此可得 #hl[$x_f = x_R (1 + delta)$，其中 $|delta| <= 1/2 beta^(1-t) =: u$]。
  $u = 1/2 beta^(1-t)$ 称为#strong[单位舍入误差]（unit roundoff）#linebreak() $epsilon_"mach" = beta^(1-t) = 2u$ 常称机器精度。
  双精度 $beta = 2, t = 53$（含隐含位）时 $u = 2^(-53) approx 1.11 times 10^(-16)$，$epsilon_"mach" approx 2.22 times 10^(-16)$。
  实际计算中通常写 $op("fl")(x) = x(1 + delta)$，$|delta| <= u$#linebreak() 一次运算 $op("fl")(x op y) = (x op y)(1 + delta)$。
]

#warn("机器精度不是“最小正数”")[
  考试里常见两个概念混淆：
  #linebreak()
  · #strong[机器精度 / 单位舍入误差]：$u = 1/2 beta^(1-t)$，表示 1 与下一个可表示浮点数之差的相对大小，双精度 $approx 1.1 times 10^(-16)$ 或 $2.2 times 10^(-16)$（定义差一个因子 2，答题时写清定义）。
  #linebreak()
  · #strong[最小正规格化数]：$beta^(m-1)$（按尾数 $0.100...0 times beta^m$），双精度约 $2.2 times 10^(-308)$。二者差很多个数量级，不能混写。
]

#insight("为什么浮点误差会积累")[
  每一步运算都引入相对误差 $delta$，经过 $n$ 步后误差可能线性或更高增长。若问题条件数 $kappa$ 大，
  输入误差会被放大 $kappa$ 倍#linebreak() 算法若“后向稳定”，则计算解是某个附近问题的精确解，误差大小约为 $u dot kappa$。
  这就是后面要区分“问题病态”和“算法不稳定”的原因。
]

== 向量范数、矩阵范数与算子范数
#block(sticky: true, below: 4pt)[#text(fill: teal, weight: "bold")[先看]　最大列和、最大行和、最大奇异值依次对应一、无穷、二范数]

#defn("向量范数")[
  函数 $||dot||: RR^n -> RR$ 若满足下面三条，称为向量范数：
  + #strong[正定性]：$||v|| >= 0$，且 $||v|| = 0 <==> v = 0$
  + #strong[绝对齐次性]：$||alpha v|| = |alpha| ||v||$，$forall alpha in RR$
  + #strong[三角不等式]：$||v + w|| <= ||v|| + ||w||$。
  常用 $ell_p$ 范数（$p >= 1$）：
  $ ||v||_p = (sum_(i=1)^n |v_i|^p)^(1/p), quad ||v||_infinity = max_(1 <= j <= n) |v_j|. $
  基本性质：$||-v|| = ||v||$，$| ||v|| - ||w|| | <= ||v - w||$，$||dot||$ 是连续函数。
]

#example("向量范数计算", question: [
  #strong[题目：] 设 $x=(1,-2,3)^T$，分别求 $||x||_1,||x||_2,||x||_infinity$。写出 $RR^n$ 中三者的比较不等式。
])[
  #strong[解：] $ ||x||_1 = 1 + 2 + 3 = 6, quad ||x||_2 = sqrt(1 + 4 + 9) = sqrt(14), quad ||x||_infinity = max(1, 2, 3) = 3. $
  在 $RR^n$ 中三种范数满足等价关系：
  $ ||x||_infinity <= ||x||_1 <= n ||x||_infinity, quad ||x||_infinity <= ||x||_2 <= sqrt(n) ||x||_infinity, $
  $ ||x||_1 <= sqrt(n) ||x||_2, quad ||x||_2 <= ||x||_1. $
  这些都是最紧的常数（分别在只有一个非零分量、全为 1 的分量处取等）。
]

#thm("范数等价与向量序列收敛")[
  + 有限维空间 $RR^n$ 上#hl[任意两个范数都等价]：存在 $c_1, c_2 > 0$ 使
    $ c_1 ||x||' <= ||x|| <= c_2 ||x||' quad (forall x in RR^n). $
  + 由此，$lim_(k->infinity) ||x_k - x^*|| = 0$ 与所选范数无关#linebreak() 且等价于#hl[逐分量收敛] $lim_k x_k^((i)) = x_i^*$（$i=1,dots,n$）。
  + 向量序列的线性运算、极限运算与收敛性相容：$lim (x_k plus.minus y_k) = x^* plus.minus y^*$。
]

#proofidea("有限维范数等价")[
  只需证任意范数 $||dot||$ 与 $||dot||_infinity$ 等价。下界：$||x|| >= (sum_i ||e_i|| ) min_i |x_i|$ 不直接给出，但由
  $||x|| <= sum_i |x_i| ||e_i|| <= (sum_i ||e_i||) ||x||_infinity$ 得上界 $c_2$。
  下界：设 $f(x) = ||x||$ 在单位球面 $S = {x: ||x||_infinity = 1}$ 上连续，$S$ 紧致，故 $f$ 在 $S$ 上取到最小值 $c_1 > 0$#linebreak()
  再由齐次性得 $||x|| >= c_1 ||x||_infinity$。
]

#defn("矩阵范数与相容性")[
  函数 $||dot||: RR^(m times n) -> RR$ 满足正定性、齐次性、三角不等式，称为矩阵范数#linebreak() 若还满足
  $ ||A B|| <= ||A|| ||B|| quad (A in RR^(m times l), B in RR^(l times n)), $
  则称其为#strong[相容的矩阵范数]（矩阵模）。若还与向量范数 $||dot||_v$ 相容：
  $ ||A x||_v <= ||A|| ||x||_v, $
  则称该矩阵范数与向量范数相容。
  Frobenius 范数：
  $ ||A||_F = (sum_(i=1)^m sum_(j=1)^n |a_(i j)|^2)^(1/2) = sqrt(op("tr")(A^T A)) = sqrt(sum_i sigma_i^2). $
  更一般地，$||A||_1 = sum_(i,j) |a_(i j)|$（注意这是矩阵元素绝对值和，不是算子 1-范数）#linebreak() 核范数 $||A||_* = sum_i sigma_i$。
]

#warn("矩阵 1-范数与算子 1-范数不是一回事")[
  记法 $||A||_1$ 在不同语境下可能指“元素绝对值之和”（向量 1-范数直接推广到矩阵）或“列和最大”（算子 1-范数）。
  本课程在“算子范数”一节用 $||A||_1 = max_j sum_i |a_(i j)|$（#hl[列和最大]）#linebreak() 证明相容性 / 讲核范数时可能用元素和。
  答题时按题目上下文写定义，不要混用。
]

#thm("算子范数（从属范数）")[
  给定向量范数 $||dot||$（$m$ 维与 $n$ 维各一个），定义
  $ ||A|| = sup_(x != 0) (||A x||)/(||x||) = max_(||x|| = 1) ||A x||. $
  它是由该向量范数诱导的矩阵范数，且与对应向量范数相容。对常用的 $1, 2, infinity$ 范数：
  $ ||A||_1 = max_(1 <= j <= n) sum_(i=1)^m |a_(i j)| quad ("列绝对值和最大"), $
  $ ||A||_infinity = max_(1 <= i <= m) sum_(j=1)^n |a_(i j)| quad ("行绝对值和最大"), $
  $ ||A||_2 = sqrt(lambda_max(A^T A)) = sigma_max(A) quad ("谱范数"). $
]
#proofidea("算子范数公式")[
  · $||A||_infinity$：$||A x||_infinity = max_i |sum_j a_(i j) x_j| <= (max_i sum_j |a_(i j)|) ||x||_infinity$#linebreak() 取 $x_j = op("sgn")(a_(i_0 j))$ 在最大行 $i_0$ 取等。
  #linebreak()
  · $||A||_1$：$||A x||_1 = sum_i |sum_j a_(i j) x_j| <= sum_j (sum_i |a_(i j)|) |x_j| <= (max_j sum_i |a_(i j)|) ||x||_1$#linebreak() 取 $x = e_(j_0)$ 在最大列取等。
  #linebreak()
  · $||A||_2$：$||A x||_2^2 = x^T A^T A x$。$A^T A$ 对称半正定，设特征值 $lambda_1 >= dots >= lambda_r > 0$，正交特征向量 $v_i$。
    展开 $x = sum_i c_i v_i$ 得 $||A x||_2^2 = sum_i lambda_i c_i^2 <= lambda_max sum_i c_i^2 = lambda_max ||x||_2^2$，在 $x = v_1$ 取等。
]

#thm("算子范数的性质")[
  + #strong[相容性]：向量范数与其从属矩阵范数相容，$||A x|| <= ||A|| ||x||$#linebreak() 从而 $||A B|| <= ||A|| ||B||$。
  + #strong[最小性]：在与给定向量范数相容的所有矩阵范数中，#hl[算子范数最小]。
  + #strong[单位矩阵]：若 $||dot||$ 是从属（算子）范数，则 $||I|| = 1$。
  + #strong[等价性]：$RR^(n times n)$ 上不同算子范数等价。
  + #strong[Frobenius 相容性]：$||A x||_2 <= ||A||_F ||x||_2$#linebreak() $||A B||_F <= ||A||_F ||B||_F$#linebreak()
    且 $||A B||_F <= ||A||_2 ||B||_F$，$||A B||_F <= ||A||_F ||B||_2$。
  + 若 $||A|| < 1$（某算子范数），则 $I plus.minus A$ 可逆，且
    $ 1/(1 + ||A||) <= ||(I plus.minus A)^(-1)|| <= 1/(1 - ||A||). $
  + 若 $A$ 可逆且 $||delta A|| < 1/(||A^(-1)||)$，则 $A + delta A$ 可逆。
]
#note("相容矩阵范数可诱导相容向量范数（复习 PDF p9）")[
  设 $||dot||_m$ 是 $RR^(n times n)$ 上任一相容矩阵范数（满足次乘性）。固定非零向量 $a in RR^n$，定义
  $ ||x||_v = ||x a^T||_m quad (x in RR^n). $
  验证：$x != 0 => x a^T != 0$，故 $||x||_v > 0$#linebreak() 齐次性与三角不等式由矩阵范数公理直接得到#linebreak() 且
  $ ||A x||_v = ||(A x) a^T||_m = ||A (x a^T)||_m <= ||A||_m ||x a^T||_m = ||A||_m ||x||_v, $
  故 $||dot||_m$ 与 $||dot||_v$ 相容。这说明矩阵范数与向量范数相容并不要求矩阵范数必须是算子范数（如 Frobenius 范数与 2-范数相容）。
]

#proofidea("逆矩阵界与可逆性")[
  $||A|| < 1$ 时，Neumann 级数 $sum_(k=0)^infinity (plus.minus A)^k$ 绝对收敛（因为 $||A||^k$ 可和），
  其和就是 $(I plus.minus A)^(-1)$#linebreak() 取范数得 $||(I plus.minus A)^(-1)|| <= sum ||A||^k = 1/(1 - ||A||)$。
  左边不等式由 $1 = ||I|| <= ||I plus.minus A|| ||(I plus.minus A)^(-1)||$ 与 $||I plus.minus A|| <= 1 + ||A||$ 得到。
  对 $A + delta A = A(I + A^(-1) delta A)$，若 $||A^(-1) delta A|| < 1$ 则右因子可逆，故 $A + delta A$ 可逆。
]

#example("算子范数计算（复习课 p9）", question: [
  #strong[题目：] 设 $A = mat(3, -8; 4, 6)$。
  (1) 计算各列、各行的绝对值和，求 $||A||_1$ 和 $||A||_infinity$#linebreak()
  (2) 计算 $A^T A$ 及其特征值，求谱范数 $||A||_2$#linebreak()
  (3) 求一个单位向量 $x$，使 $||A x||_2 = ||A||_2$。
  #linebreak() #strong[另题 p80] 设
  $ A = mat(0,0; -3,4). $
  (1) 计算 $||A||_1$ 和 $||A||_infinity$#linebreak()
  (2) 从算子范数的定义出发，用柯西–施瓦茨不等式求 $||A||_2$，并给出一个达到上界的单位向量。
])[
  #strong[解：] 分列绝对值和：$7, 14$，故 $||A||_1 = 14$#linebreak() 分行绝对值和：$11, 10$，故 $||A||_infinity = 11$。
  #linebreak()
  $A^T A = mat(3, 4; -8, 6) mat(3, -8; 4, 6) = mat(25, 0; 0, 100)$，特征值 $25, 100$，故
  $ ||A||_2 = sqrt(100) = 10. $
  取 $x = e_2 = (0, 1)^T$，$A x = (-8, 6)^T$，$||A x||_2 = 10 = ||A||_2 ||x||_2$，确实达到上界。
  #linebreak()
  p80：对 $||x||_2=1$，由 Cauchy–Schwarz 得 $||A x||_2=|-3x_1+4x_2|<=5$。$A = mat(0, 0; -3, 4)$，$||A||_1 = max(3,4) = 4$，$||A||_infinity = 7$，$A^T A = mat(9, -12; -12, 16)$ 特征值 $25, 0$，$||A||_2 = 5$，达界单位向量 $x = (-3/5, 4/5)^T$。
]

#example("Frobenius 范数（复习课 p6）", question: [
  #strong[题目：] 设
  $ A = mat(-1, 2; -2, 4), quad B = mat(2, -2, 3; 1, 1, 2; -1, 3, 4). $
  (1) 计算矩阵 $A$ 的 Frobenius 范数#linebreak()
  (2) 分别计算矩阵 $B$ 和 $-2B$ 的 Frobenius 范数。
])[
  #strong[解：] $||A||_F = sqrt(1 + 4 + 4 + 16) = sqrt(25) = 5$。
  #linebreak()
  $B = mat(2, -2, 3; 1, 1, 2; -1, 3, 4)$：$||B||_F = sqrt(4 + 4 + 9 + 1 + 1 + 4 + 1 + 9 + 16) = sqrt(49) = 7$#linebreak()
  齐次性给 $||-2 B||_F = |-2| ||B||_F = 14$。
]

#method("求算子范数的标准流程")[
  + #strong[$||A||_1$]：把每列取绝对值再求和，取最大#linebreak() #strong[$||A||_infinity$]：每行绝对值和取最大。
  + #strong[$||A||_2$]：算 $A^T A$（或 $A A^T$，取阶数小的），求最大特征值 $lambda_max$，再开方 $sqrt(lambda_max)$。
  + #strong[达界向量]：取 $A^T A$ 最大特征值对应的单位特征向量 $v$，则 $||A v||_2 = ||A||_2$。
  + #strong[检查]：$||A||_2 <= sqrt(||A||_1 ||A||_infinity)$，且 $||A||_2 <= ||A||_F$#linebreak() 若不对称矩阵，$A^T A$ 别算错。
]

#method("证明范数 / 范数不等式")[
  + 验证范数三公理：正定性逐项看零条件#linebreak() 齐次性提公因子#linebreak() 三角不等式用 Cauchy–Schwarz 或 $|a+b| <= |a|+|b|$。
  + 涉及 $A x$ 的界：先用算子范数定义转成 $||A||$，再用 Cauchy–Schwarz#linebreak() 涉及乘积用相容性。
  + 涉及逆矩阵：$(I +- A)^(-1) = sum (minus.plus A)^k$（需 $||A|| < 1$）#linebreak() 或 $A^(-1) - B^(-1) = A^(-1)(B - A)B^(-1)$。
]

== 线性方程组的性态与条件数
#block(sticky: true, below: 4pt)[#text(fill: teal, weight: "bold")[先看]　残差小不等于解准确，先看条件数]

#defn("条件数")[
  对可逆矩阵 $A$ 和某种算子范数，定义#strong[条件数]
  $ op("cond")(A) = kappa(A) = ||A|| ||A^(-1)||. $
  谱范数下 $kappa_2(A) = ||A||_2 ||A^(-1)||_2 = sigma_max / sigma_min$（$A$ 可逆时）#linebreak() 1- / $infinity$-范数对应 $kappa_1, kappa_infinity$。
  性质：$kappa(A) >= 1$#linebreak() $kappa(k A) = kappa(A)$（$k != 0$）#linebreak() $kappa(A) = kappa(A^(-1))$#linebreak()
  若 $A$ 正交，$kappa_2(A) = 1$。$kappa$ 越大越#strong[病态]，越难求准确解#linebreak() $kappa$ 接近 1 为良态。
]

#thm("b 受扰动时的误差界")[
  设 $A x = b$，$A(x + delta x) = b + delta b$（$A$ 精确）。则
  $ delta x = A^(-1) delta b, quad (||delta x||)/(||x||) <= kappa(A) (||delta b||)/(||b||). $
  绝对误差放大因子是 $||A^(-1)||$，相对误差放大因子是 $kappa(A) = ||A|| ||A^(-1)||$。
]
#proofidea("b 扰动", core: true)[
  由 $A x = b$ 得 $||b|| <= ||A|| ||x||$，即 $1/(||x||) <= (||A||)/(||b||)$#linebreak()
  而 $||delta x|| <= ||A^(-1)|| ||delta b||$。两式相乘即得相对误差界。
  界是紧的：存在 $b, delta b$ 使等号近似成立。
]

#thm("A 受扰动时的误差界")[
  设 $A$ 可逆，$b != 0$，$(A + delta A)(x + delta x) = b$（$b$ 精确）。若 $||A^(-1) delta A|| < 1$，则
  $ (||delta x||)/(||x + delta x||) <= kappa(A) (||delta A||)/(||A||), $
  若进一步有 $eta = kappa(A) (||delta A||)/(||A||) < 1$，则由原解归一化可得
  $ (||delta x||)/(||x||) <= (kappa(A) (||delta A||)/(||A||)) / (1 - kappa(A) (||delta A||)/(||A||)). $
  当 $||delta A||$ 足够小时，右端一阶近似为 $kappa(A) (||delta A||)/(||A||)$。
]
#proofidea("A 扰动", core: true)[
  展开：$A delta x + delta A x + delta A delta x = 0$，即
  $delta x = -A^(-1) delta A (x + delta x)$，取范数得 $||delta x|| <= ||A^(-1)|| ||delta A|| ||x + delta x||$#linebreak()
  直接除以 $||x+delta x||$，再用 $||A^(-1) delta A|| <= eta$ 得第一界。
  #linebreak() 由三角不等式 $||delta x|| <= eta (||x||+||delta x||)$，只有 $eta<1$ 才能移项除以 $1-eta$ 得第二界。

]

#example("病态方程组（Hilbert 型）", question: [
  #strong[题目：] 设 $A=mat(1,1;1,1.001)$。分别以 $b=(2,2)^T$ 和 $b=(2,2.001)^T$ 为右端求解 $A x=b$。比较右端与解的相对变化，估计 $kappa_infinity(A)$ 并判断方程组是否病态。
])[
  #strong[解：] 当右端 $b = (2, 2)^T$ 时，解为 $x = (2, 0)^T$#linebreak()
  当右端扰动为 $b = (2, 2.001)^T$ 时，解为 $x = (1, 1)^T$。
  右端 $10^(-3)$ 量级的相对扰动使解变化了 $O(1)$，相对变化完全失控#linebreak() $kappa_infinity(A) approx 4000$。
  #linebreak()
  经典 Hilbert 矩阵 $H_(i j) = 1/(i + j - 1)$ 随 $n$ 增长条件数指数增长（$n=10$ 时 $kappa_2 approx 10^13$），是典型病态矩阵。
]

#note("判断病态的经验")[
  一般不必显式算 $A^(-1)$，可由以下迹象警惕病态：
  + 行列式很大或很小（如某些行 / 列近似相关）
  + 元素数量级相差大且无规律
  + 消元过程中出现绝对值很小的主元
  + 特征值数量级相差悬殊（$lambda_max / lambda_min$ 大）。
  #linebreak()
  但 #key[行列式小并不一定病态]（如 $10^(-20) I_n$ 行列式极小，条件数为 1，完全良态）#linebreak() 条件数才抓住本质。
  #linebreak()
  算法稳定性：若算法产生的计算解是某个“邻近问题”的精确解（后向稳定），且问题条件数不大，则前向误差小#linebreak() 问题病态时，任何算法都难以给出准确解。
]

#example("显式求逆 vs 解方程", question: [
  #strong[题目：] 若 $A$ 为可逆稠密方阵，求解 $A x=b$ 时，先算 $A^(-1)$ 再乘 $b$ 与直接分解后求解有何区别？若只有 $b$ 有误差，什么量控制解的相对误差？
])[
  #strong[解：] 解 $A x = b$ 时不应先算 $A^(-1)$ 再乘 $b$：显式求逆运算量大（$O(n^3)$ 常数更大）且数值上往往比 LU 求解更不稳定。
  标准做法是 LU / Cholesky / QR 分解后做三角求解。仅 $b$ 受扰动时，$kappa(A)$ 给出相对误差放大倍数的上界。
]



#warn("本章高频易错清单")[
  + 有效数字位数从第一个非零数字起、不是小数点后位数#linebreak() 末尾 0 不能丢。
  + 相对误差公式分母是精确值 $x^*$，近似计算用 $e/x$。
  + 向量范数齐次性写成 $||alpha x|| = |alpha| ||x||$，漏绝对值错。
  + $||A||_1$ 是列和最大、$||A||_infinity$ 是行和最大#linebreak() 记反直接丢分。
  + $||A||_2$ 先算 $A^T A$ 的最大特征值再开方，不是直接 $lambda_max(A)$（除非 $A$ 对称正定，此时二者相等）。
  + 条件数依赖范数#linebreak() 谱条件数才有 $sigma_max / sigma_min$ 公式。
  + 题目说“某算子范数满足 $||A|| < 1$”才能用 Neumann 级数#linebreak() 一般矩阵范数不保证 $||I|| = 1$。
]

#recap("A", [误差与条件数], [数值 p6、9、80，作业代表题 1],
  [问最大伸长先看指定范数。问解的变化先圈出扰动在 $A$ 还是 $b$，再看分母是哪一个解],
  [一范数取最大列绝对和，无穷范数取最大行绝对和。二范数先算 $A^T A$ 再对最大特征值开方],
  [谱范数不超过 Frobenius 范数。要证达到上界，给单位向量并乘回去],
  [从 $A delta x=delta b$ 控制分子，再用 $||b||<=||A|| ||x||$ 控制分母，两界相乘],
  [$A=t I$ 即使行列式很小，非零 $t$ 时条件数仍为 1],
  ([$A=mat(1,-2;0,1)$ 的一范数与无穷范数？], [同一矩阵的 Frobenius 范数？], [其谱范数平方是哪一个矩阵的最大特征值？], [若仅右端相对扰动为 0.01，条件数为 8，相对误差上界？], [把可逆矩阵换成 $10^6 A$，条件数变几倍？]),
  [① 3、3　② $sqrt(6)$　③ $mat(1,-2;-2,5)$　④ 0.08　⑤ 不变，逆矩阵反向缩放],
) <endA>
