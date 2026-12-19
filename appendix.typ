#import "template.typ": *

= 附录

== 公式速查（按 A–H 分块）

#block(fill: rgb("#F3F6FA"), stroke: (left: 3pt + navy), inset: 0.9em, radius: (right: 3pt))[
  #set par(first-line-indent: 0em)
  #text(size: 9.2pt)[
    考前最后过一遍：下面只列必须默写的公式与成立条件；推导与例题见各章正文。
  ]
]

=== A 误差、范数、条件数

#table(
  columns: (1.05fr, 3.2fr),
  align: (left, left),
  stroke: 0.4pt + rgb("#C9D3E0"),
  fill: (_, y) => if y == 0 { rgb("#E8EEF6") },
  table.header([主题], [公式 / 条件]),
  [绝对 / 相对误差], [$e = x - x^*$，$e_r = (x - x^*)/x^* approx e/x$；误差限 $|x - x^*| <= epsilon^*$],
  [有效数字], [$x = plus.minus 0.a_1 a_2 dots a_n times 10^m$，$|x - x^*| <= 0.5 times 10^(m-n)$ $<=>$ $n$ 位有效数字],
  [误差传播], [$e(f) approx f'(x^*) e(x^*)$；$e_r(f) approx (x^* f'(x^*))/(f(x^*)) e_r(x^*)$；$C_p = |(x f'(x))/f(x)|$],
  [多变量传播], [$e(f) approx sum_i (partial f)/(partial x_i) e(x_i)$],
  [浮点数], [$x = plus.minus 0.d_1 dots d_t beta^j$；$op("fl")(x) = x(1 + delta)$，$|delta| <= u = 1/2 beta^(1-t)$；双精度 $u approx 1.1 times 10^(-16)$],
  [Horner], [$P_n(x) = (dots((a_n x + a_(n-1))x + dots)x + a_0$，乘法 $n$ 次、加法 $n$ 次],
  [向量范数], [$||x||_1 = sum |x_i|$，$||x||_2 = sqrt(sum x_i^2)$，$||x||_infinity = max |x_i|$，$||x||_p = (sum |x_i|^p)^(1/p)$],
  [等价关系], [$||x||_infinity <= ||x||_1 <= n||x||_infinity$，$||x||_infinity <= ||x||_2 <= sqrt(n)||x||_infinity$，$||x||_1 <= sqrt(n)||x||_2 <= n||x||_1$],
  [矩阵范数], [$||A||_F = sqrt(sum_(i j) a_(i j)^2) = sqrt(op("tr")(A^T A))$；$||A||_* = sum sigma_i$；$||A B||_F <= ||A||_F ||B||_F$],
  [算子范数], [$||A||_1 = max_j sum_i |a_(i j)|$（列和最大）；$||A||_infinity = max_i sum_j |a_(i j)|$（行和最大）；$||A||_2 = sqrt(lambda_max(A^T A)) = sigma_max$],
  [算子范数性质], [$||A x|| <= ||A|| ||x||$；$||I|| = 1$；与给定向量范数相容的矩阵范数中算子范数最小],
  [逆矩阵界], [$||A|| < 1 => I plus.minus A$ 可逆，$1/(1+||A||) <= ||(I plus.minus A)^(-1)|| <= 1/(1-||A||)$],
  [逆扰动], [$||A^(-1) - B^(-1)|| <= ||A^(-1)|| ||B^(-1)|| ||A - B||$；$||A^(-1)|| >= 1/||A||$],
  [条件数], [$kappa(A) = ||A|| ||A^(-1)|| >= 1$；$kappa_2 = sigma_max/sigma_min$；$kappa(k A) = kappa(A)$],
  [$b$ / $A$ 扰动], [$(||delta x||)/(||x||) <= kappa (||delta b||)/(||b||)$；$(||delta x||)/(||x + delta x||) <= kappa (||delta A||)/(||A||)$],
  [病态迹象], [近似相关行列 / 小主元 / 特征值悬殊；但行列式小不等于病态],
)

=== B 直接法

#table(
  columns: (1.05fr, 3.2fr),
  align: (left, left),
  stroke: 0.4pt + rgb("#C9D3E0"),
  fill: (_, y) => if y == 0 { rgb("#E8EEF6") },
  table.header([主题], [公式 / 条件]),
  [Gauss 消元], [$m_(i k) = a_(i k)^((k)) / a_(k k)^((k))$；$a_(i j)^((k+1)) = a_(i j)^((k)) - m_(i k) a_(k j)^((k))$；$b_i^((k+1)) = b_i^((k)) - m_(i k) b_k^((k))$],
  [回代], [$x_n = b_n^((n))/a_(n n)^((n))$；$x_k = (b_k^((k)) - sum_(j>k) a_(k j)^((k)) x_j)/a_(k k)^((k))$],
  [运算量], [Gauss 消元 + 回代约 $2/3 n^3$（乘除计）；LU 分解约 $n^3/3$，回代 $n^2/2$；Cramer $O((n+1)!)$],
  [主元定理], [所有主元非零 $<=>$ 各阶顺序主子式 $Delta_k != 0$],
  [列主元], [$P A = L U$；$|a_(p k)^((k))| = max_(k <= i <= n) |a_(i k)^((k))|$；解 $L y = P b$，$U x = y$],
  [Doolittle], [$u_(k j) = a_(k j) - sum_(s<k) l_(k s) u_(s j)$（$j >= k$）；$l_(i k) = (a_(i k) - sum_(s<k) l_(i s) u_(s k))/u_(k k)$（$i > k$）；$l_(i i) = 1$],
  [Schur 补], [一步消元后 $A_2 = A_(2 2) - a_1 a_1^T/a_(1 1)$；$k$ 步后右下块为 Schur 补 $S = A_(2 2) - A_(2 1) A_(1 1)^(-1) A_(1 2)$],
  [Cholesky], [$A = G G^T$（SPD，$g_(i i) > 0$）；$g_(j j) = sqrt(a_(j j) - sum_(k<j) g_(j k)^2)$；$g_(i j) = (a_(i j) - sum_(k<j) g_(i k) g_(j k))/g_(j j)$],
  [Cholesky 求解], [$G y = b$，$G^T x = y$；无需选主元；运算量约 $n^3/3$ + $n$ 次开方],
  [$L D L^T$], [$d_j = a_(j j) - sum_(k<j) l_(j k)^2 d_k$；$l_(i j) = (a_(i j) - sum_(k<j) l_(i k) l_(j k) d_k)/d_j$；$G = L D^(1/2)$],
  [追赶法], [$beta_1 = b_1, gamma_1 = c_1/beta_1$；$beta_i = b_i - a_i gamma_(i-1)$，$gamma_i = c_i/beta_i$；$y_i = (f_i - a_i y_(i-1))/beta_i$；$x_i = y_i - gamma_i x_(i+1)$],
)

=== C 迭代法

#table(
  columns: (1.05fr, 3.2fr),
  align: (left, left),
  stroke: 0.4pt + rgb("#C9D3E0"),
  fill: (_, y) => if y == 0 { rgb("#E8EEF6") },
  table.header([主题], [公式 / 条件]),
  [分裂], [$A = M - N$；$B = M^(-1) N$，$f = M^(-1) b$；$x_(k+1) = B x_k + f$；误差 $e_k = B^k e_0$],
  [Jacobi], [$B_J = -D^(-1)(L+U)$，$f_J = D^(-1) b$；$x_i^((k+1)) = (b_i - sum_(j!=i) a_(i j) x_j^((k)))/a_(i i)$],
  [Gauss–Seidel], [$B_(G S) = -(D+L)^(-1) U$，$f_(G S) = (D+L)^(-1) b$；$x_i^((k+1)) = (b_i - sum_(j<i) a_(i j) x_j^((k+1)) - sum_(j>i) a_(i j) x_j^((k)))/a_(i i)$],
  [SOR], [$B_omega = (D+omega L)^(-1)[(1-omega)D - omega U]$，$f_omega = omega(D+omega L)^(-1) b$；$omega=1$ 即 GS],
  [收敛判别], [$rho(B) < 1$（充要，对任意初值）；$||B|| < 1$（充分）；误差 $||x_k - x^*|| <= (||B||^k)/(1-||B||) ||x_1 - x_0||$],
  [收敛速度], [$R(B) = -ln rho(B)$；迭代次数约 $(ln(1/epsilon))/(-ln rho(B))$],
  [对角占优], [严格对角占优：$|a_(i i)| > sum_(j!=i) |a_(i j)|$；则 Jacobi、GS 均收敛；不可约弱对角占优也收敛],
  [SOR 条件], [SOR 收敛 $=> 0 < omega < 2$；$A$ 实对称正定且 $0<omega<2$ $=>$ SOR 收敛（推论 GS 收敛）],
)

=== D 梯度法与 CG

#table(
  columns: (1.05fr, 3.2fr),
  align: (left, left),
  stroke: 0.4pt + rgb("#C9D3E0"),
  fill: (_, y) => if y == 0 { rgb("#E8EEF6") },
  table.header([主题], [公式 / 条件]),
  [二次泛函], [$phi(x) = 1/2 x^T A x - b^T x$；$nabla phi = A x - b = -r$；$phi(x) - phi(x^*) = 1/2 ||x - x^*||_A^2$；$A > 0$],
  [精确线搜索], [$alpha = (p^T r)/(p^T A p)$；$r_+^T p = 0$；最速下降 $p = r$：$alpha_k = (r_k^T r_k)/(r_k^T A r_k)$],
  [最速下降], [$x_(k+1) = x_k + alpha_k r_k$，$r_(k+1) = r_k - alpha_k A r_k$；$r_(k+1)^T r_k = 0$；$||e_k||_A <= ((kappa-1)/(kappa+1))^k ||e_0||_A$；$O(kappa log(1/epsilon))$],
  [A-共轭], [$p_i^T A p_j = 0$（$i != j$）；非零 A-共轭向量线性无关；$n$ 个共轭方向做精确线搜索 $n$ 步精确 $x^*$],
  [共轭方向法系数], [$x^* - x_0 = sum c_i p_i$，$c_i = (p_i^T r_0)/(p_i^T A p_i)$；$alpha_k = c_k$],
  [CG 递推], [$r_0 = b - A x_0$，$p_0 = r_0$；$alpha_k = (r_k^T r_k)/(p_k^T A p_k)$，$x_(k+1) = x_k + alpha_k p_k$，$r_(k+1) = r_k - alpha_k A p_k$；$beta_k = (r_(k+1)^T r_(k+1))/(r_k^T r_k)$，$p_(k+1) = r_(k+1) + beta_k p_k$],
  [结构定理], [$r_(k+1) perp p_i$（$i <= k$）；$r_i perp r_j$（$i != j$）；$p_i^T A p_j = 0$（$i != j$）],
  [终止与最优性], [精确算术至多 $n$ 步；$op("span"){p_0,dots,p_(k-1)} = cal(K)_k(A, r_0)$；$x_k = argmin_(x in x_0 + cal(K)_k) ||x - x^*||_A$],
  [收敛界], [$||e_k||_A <= 2((sqrt(kappa)-1)/(sqrt(kappa)+1))^k ||e_0||_A$；$O(sqrt(kappa) log(1/epsilon))$；$l$ 个不同特征值至多 $l$ 步],
)

=== E 最小二乘、QR、SVD、伪逆

#table(
  columns: (1.05fr, 3.2fr),
  align: (left, left),
  stroke: 0.4pt + rgb("#C9D3E0"),
  fill: (_, y) => if y == 0 { rgb("#E8EEF6") },
  table.header([主题], [公式 / 条件]),
  [最小二乘], [$min 1/2||A x - b||_2^2$；$nabla F = A^T(A x - b)$；$nabla^2 F = A^T A >= 0$；正规方程 $A^T A x = A^T b$；$r = b - A x perp op("range")(A)$],
  [解集], [$S = x_0 + ker A$；列满秩唯一；秩亏无穷多（维数 $n - op("rank")(A)$）；拟合向量 $A x = P_C b$ 与残差唯一],
  [满列秩], [$x = (A^T A)^(-1) A^T b$；$kappa_2(A^T A) = kappa_2(A)^2$；用 QR 避免平方条件数],
  [Gram–Schmidt], [$q_k = (a_k - sum_(j<k)(a_k^T q_j) q_j)/(||dots||)$；$R = Q^T A$ 上三角；$A = Q R$（薄）；解 $R x = Q^T b$],
  [Householder], [$H = I - 2 v v^T/(v^T v)$，$H^T = H$，$H^2 = I$，保长度；稳定构造 $s = op("sgn")_+(a_1)$，$alpha = -s||a||_2$，$v = a - alpha e_1$ $=>$ $H a = alpha e_1$],
  [Householder QR], [$H_n dots H_1 A = mat(R; 0)$，$Q = H_1 dots H_n$；$Q^T b = (c_1; c_2)$，解 $R x = c_1$，$min F = 1/2||c_2||^2$；运算量约 $2 m n^2 - 2/3 n^3$],
  [最小范数解], [$A^T A x_min = A^T b$ 且 $x_min in op("range")(A^T) = (ker A)^perp$；满行秩 $x_min = A^T(A A^T)^(-1)b$；转置 QR $A^T = Q_1 S$，$S^T y = b$，$x_min = Q_1 y$],
  [一般秩], [列主元 QR $A P = Q mat(R_(1 1), R_(1 2); 0, 0)$；$B = [R_(1 1), R_(1 2)]$，$B^T = Z_1 T$；$T^T y = c_1$，$x_min = P Z_1 y$],
  [SVD], [$A = U_r Sigma_r V_r^T = sum_(i=1)^r sigma_i u_i v_i^T$；$sigma_i = sqrt(lambda_i(A^T A))$；$v_i$ 单位特征向量；$u_i = A v_i / sigma_i$],
  [SVD 性质], [$||A||_2 = sigma_1$，$||A||_F^2 = sum sigma_i^2$，$||A||_* = sum sigma_i$，$kappa_2 = sigma_1/sigma_r$；$op("rank")(A) = r$；$op("range")(A) = op("span"){u_1,dots,u_r}$；$ker A = op("span"){v_(r+1),dots,v_n}$],
  [伪逆], [$A A^(dagger) A = A$，$A^(dagger) A A^(dagger) = A^(dagger)$，$(A A^(dagger))^T = A A^(dagger)$，$(A^(dagger) A)^T = A^(dagger) A$；$A^(dagger) = V_r Sigma_r^(-1) U_r^T$；$A^(dagger) b = x_min$],
  [投影], [$A A^(dagger) = P_(op("range")(A))$；$A^(dagger) A = P_(op("range")(A^T))$；$S = {A^(dagger)b + (I - A^(dagger)A)w}$；$A x = b$ 相容 $<=> A A^(dagger) b = b$],
)

=== F 非线性方程

#table(
  columns: (1.05fr, 3.2fr),
  align: (left, left),
  stroke: 0.4pt + rgb("#C9D3E0"),
  fill: (_, y) => if y == 0 { rgb("#E8EEF6") },
  table.header([主题], [公式 / 条件]),
  [二分法], [$f(a)f(b)<0$；第 $k$ 次后区间长 $(b-a)/2^k$，$|x_k - x^*| <= (b-a)/2^(k+1)$；线性，常数 1/2],
  [不动点全局], [$g([a,b]) subset [a,b]$，$|g'(x)| <= L < 1$；唯一不动点；$|x_k - x^*| <= L^k |x_0 - x^*|$],
  [局部收敛], [$|g'(x^*)| < 1$ 局部收敛；$|g'(x^*)| > 1$ 局部排斥（未必整体发散）],
  [误差估计], [$|x_k - x^*| <= L/(1-L)|x_k - x_(k-1)|$；$<= L^k/(1-L)|x_1 - x_0|$；停止阈值 $|x_k - x_(k-1)| < (1-L)/L epsilon$],
  [收敛阶], [$lim |e_(k+1)|/|e_k|^p = C$；$g'(x^*) != 0$ $=>$ 1 阶（常数 $|g'|$）；$g'=0, g'' != 0$ $=>$ 2 阶（常数 $|g''|/2$）；一般 $g^((p))(x^*) != 0$ 为 $p$ 阶（常数 $|g^((p))|/p!$）],
  [牛顿法], [$x_(k+1) = x_k - f(x_k)/f'(x_k)$；单根 $f'(x^*) != 0$ 局部二阶，$lim |e_(k+1)|/|e_k|^2 = |f''(x^*)|/(2|f'(x^*)|)$],
  [牛顿全局], [$f(a)f(b)<0$，$f' != 0$，$f''$ 不变号，$f(x_0)f''(x_0) > 0$ $=>$ 单调收敛，至少二阶],
  [重根], [$f = (x-x^*)^m h$，$h(x^*) != 0$：普通牛顿线性，比值 $(m-1)/m = 1 - 1/m$；修正牛顿 $x_(k+1) = x_k - m f/f'$ 恢复二阶],
  [割线法], [$x_(k+1) = x_k - (f(x_k)(x_k - x_(k-1)))/(f(x_k) - f(x_(k-1)))$；阶 $phi = (1+sqrt(5))/2 approx 1.618$；$e_(k+1) approx (f''/(2f')) e_k e_(k-1)$],
)

=== G 插值与数值积分

#table(
  columns: (1.05fr, 3.2fr),
  align: (left, left),
  stroke: 0.4pt + rgb("#C9D3E0"),
  fill: (_, y) => if y == 0 { rgb("#E8EEF6") },
  table.header([主题], [公式 / 条件]),
  [插值余项], [$R_n(x) = (f^((n+1))(xi))/((n+1)!) omega_(n+1)(x)$，$omega_(n+1)(x) = product_(i=0)^n (x - x_i)$],
  [Lagrange], [$l_i(x) = product_(j != i) (x - x_j)/(x_i - x_j)$，$L_n(x) = sum y_i l_i(x)$；$l_i(x_j) = delta_(i j)$，$sum l_i = 1$],
  [差商], [$f[x_0,dots,x_k] = (f[x_1,dots,x_k] - f[x_0,dots,x_(k-1)])/(x_k - x_0)$；对称；$= f^((k))(xi)/k!$；$k$ 次多项式 $k$ 阶差商为常数],
  [Newton 插值], [$N_n(x) = f(x_0) + sum_(k=1)^n f[x_0,dots,x_k] product_(j=0)^(k-1)(x - x_j)$；增节点只加一项；$N_n = L_n$],
  [Runge], [$f = 1/(1+x^2)$ 在 $[-5,5]$ 等距节点，$n -> infinity$ 端点附近振荡不收敛；高次插值不可靠],
  [分段线性], [$I_h(x) = y_i (x - x_(i+1))/(x_i - x_(i+1)) + y_(i+1)(x - x_i)/(x_(i+1) - x_i)$；$|R| <= M_2 h^2/8$],
  [代数精度], [对 $1,x,dots,x^m$ 精确，对 $x^(m+1)$ 不精确；插值型 $A_k = integral_a^b l_k(x) dif x$；至少 $n$ 次；$sum A_k = b-a$],
  [梯形], [$(b-a)/2 [f(a)+f(b)]$，精度 1，余项 $-(b-a)^3/12 f''(xi)$],
  [Simpson], [$(b-a)/6 [f(a)+4f((a+b)/2)+f(b)]$，精度 3，余项 $-(b-a)^5/2880 f^((4))(xi)$],
  [Cotes], [$(b-a)/90 [7f_0+32f_1+12f_2+32f_3+7f_4]$，精度 5，余项 $-8h^7/945 f^((6))(xi)$，$h=(b-a)/4$],
  [NC 性质], [$n$ 偶至少 $n+1$ 次，$n$ 奇至少 $n$ 次；系数全正才稳定；$n>=8$ 负系数不稳定],
  [复化梯形], [$T_n = h[1/2 f(a) + sum_(i=1)^(n-1) f(x_i) + 1/2 f(b)]$，$h=(b-a)/n$；余项 $-(b-a)h^2/12 f''(eta)$；$T_(2n) = 1/2 T_n + h/2 sum f(x_(i+1/2))$],
  [复化 Simpson], [$S_n = h/3[f(a) + 4 sum_("奇") f + 2 sum_("偶内") f + f(b)]$（$2n$ 个子区间，$h=(b-a)/(2n)$）；余项 $-(b-a)h^4/180 f^((4))(eta)$],
  [Romberg], [$S_n = (4T_(2n)-T_n)/3$；$C_n = (16S_(2n)-S_n)/15$；$R_n = (64C_(2n)-C_n)/63$；统一 $R_(k,j) = R_(k,j-1) + (R_(k,j-1)-R_(k-1,j-1))/(4^j-1)$],
)

=== H 优化

#table(
  columns: (1.05fr, 3.2fr),
  align: (left, left),
  stroke: 0.4pt + rgb("#C9D3E0"),
  fill: (_, y) => if y == 0 { rgb("#E8EEF6") },
  table.header([主题], [公式 / 条件]),
  [Q-收敛速度], [线性 $||e_(k+1)||/||e_k|| <= a < 1$；超线性 $-> 0$；次线性 $-> 1$；二次 $||e_(k+1)||/||e_k||^2 <= a$；例 $2^(-k)$ 线性、$2^(-2^k)$ 二次、$1/k$ 次线性],
  [凸集], [$theta x + (1-theta)y in C$（$theta in [0,1]$）；凸包 $op("conv") S$ 是最小凸集 = 一切含 $S$ 凸集的交；仿射集 $theta in RR$；凸锥对锥组合封闭],
  [重要凸集], [超平面 / 半空间 / 多面体 / 范数球 / 椭球 ${x | (x-x_c)^T P^(-1)(x-x_c)<=1}$ / 范数锥 ${(x,t)| ||x||<=t}$ / $S_+^n$],
  [保凸运算], [交、和、仿射像 / 原像、透视 $x/t$、分式线性 $(A x+b)/(c^T x+d)$],
  [分离定理], [$C, D$ 不交凸集 $=>$ 存在 $a != 0, b$ 使 $a^T x <= b <= a^T y$；$C$ 闭 $D$ 紧可严格分离；边界点有支撑超平面],
  [凸函数], [$f(theta x + (1-theta)y) <= theta f(x)+(1-theta)f(y)$；$op("epi") f$ 凸 $<=>$ $f$ 凸；限制在直线上凸],
  [一阶 / 二阶], [$f(y) >= f(x) + nabla f(x)^T(y-x)$；$(nabla f(x)-nabla f(y))^T(x-y) >= 0$；$nabla^2 f(x) >= 0$；$nabla^2 f > 0$ $=>$ 严格凸],
  [强凸], [$f(y) >= f(x) + nabla f(x)^T(y-x) + m/2||y-x||^2$；$nabla^2 f >= m I$；定义 1/2 仅对 2-范数等价；极小点唯一],
  [Jensen], [$f(sum theta_i x_i) <= sum theta_i f(x_i)$；$f(E z) <= E f(z)$],
  [凸优化最优性], [$nabla f_0(x)^T(y-x) >= 0$（$forall y in X$）；无约束 $nabla f_0 = 0$；等式 $nabla f_0 + A^T nu = 0$；非负互补条件],
  [LP 标准形], [$min c^T x$ s.t. $A x = b, x >= 0$；松弛 $s = e - G x >= 0$；$x = x^+ - x^-$；对偶 $max b^T y$ s.t. $A^T y <= c$（或 $max -b^T nu$ s.t. $A^T nu + c >= 0$）],
  [QP / QCQP], [$min 1/2 x^T P x + q^T x + r$ s.t. $G x <= h, A x = b$，$P >= 0$；QCQP 约束二次凸；$P_i > 0$ 时可行域为椭球交],
  [SOCP], [$min f^T x$ s.t. $||A_i x+b_i||_2 <= c_i^T x + d_i$，$F x = g$；二次锥 ${(x_1, bar(x)) | ||bar(x)||_2 <= x_1}$；旋转二次锥 $||bar(x)||^2 <= x_1 x_2$],
  [SDP], [$min c^T x$ s.t. $sum x_i A_i + B <= 0$，$G x = h$；标准形 $min chevron.l C, X chevron.r$ s.t. $chevron.l A_i, X chevron.r = b_i$，$X >= 0$；对偶 $max -b^T y$ s.t. $sum y_i A_i <= C$],
  [SDP 松弛], [令 $X = x x^T$，松弛 $X >= 0$（$tilde(X)_(n+1,n+1)=1$）；最大割 $min chevron.l C, X chevron.r$ s.t. $X_(i i)=1, X >= 0$；$lambda_max(A(x)) <= t <=> t I - A(x) >= 0$],
  [对偶], [$L = f + sum lambda_i c_i + sum nu_i c_i$，$lambda >= 0$；$g(lambda, nu) = inf_x L$；弱对偶 $g <= p^*$；$g$ 凹；LP 强对偶 / Slater 强对偶],
  [次梯度], [$h(y) >= h(x) + s^T(y-x)$；$partial |x|(0) = [-1,1]$；$0 in partial h(x)$ $<=>$ 全局极小],
  [KKT], [$0 in partial f + sum lambda_i partial c_i + A^T nu$；原始可行；$lambda >= 0$；$lambda_i c_i = 0$；凸 + Slater 下充要],
  [Armijo / 回溯], [$f(x_k + alpha d_k) <= f(x_k) + c_1 alpha nabla f(x_k)^T d_k$；不满足 $alpha <- gamma alpha$；$alpha_k >= min{hat(alpha), gamma bar(alpha)_k}$，$bar(alpha)_k = (2(1-c_1)(-nabla f^T d))/(L||d||^2)$],
  [$L$-光滑], [$||nabla f(x)-nabla f(y)|| <= L||x-y||$；$f(y) <= f(x) + nabla f(x)^T(y-x) + L/2||y-x||^2$；$alpha <= 1/L$ 有 $f(x - alpha nabla f) <= f(x) - alpha/2 ||nabla f||^2$],
  [梯度下降速率], [凸：$f(x_k)-f^* <= (||x_0-x^*||^2)/(2 k alpha_min)$，$O(1/k)$；$m$-强凸：$Delta_k <= (1-m alpha_min)^k Delta_0$，$O(kappa log(1/epsilon))$；非凸：$min ||nabla f||^2 = O(1/k)$],
  [LASSO 光滑化], [$l_delta(t) = cases(t^2/(2delta) & |t|<=delta, |t|-delta/2 & |t|>delta)$；$0 <= f - f_delta <= mu n delta/2$；$L = ||A^T A||_2 + mu/delta$；满列秩强凸 $m = lambda_min(A^T A)$；$0 <= f(x_k) - f^* <= Delta_k + epsilon_delta$],
)

== 复习课习题全解（`review_习题_1116.pptx`）

#block(fill: rgb("#FBF6EC"), stroke: (left: 3pt + amber), inset: 0.9em, radius: (right: 3pt))[
  #set par(first-line-indent: 0em)
  #text(size: 9.2pt)[
    下表列出复习课全部计算题与位置；“全解”给出关键步骤，答案与 `习题答案.md` 一致（经有理数 / 符号计算校验）。
    题号后“（二）”为补充题。
  ]
]

#table(
  columns: (0.65fr, 1.55fr, 1.25fr, 1.2fr),
  align: (center, left, left, left),
  stroke: 0.4pt + rgb("#C9D3E0"),
  fill: (_, y) => if y == 0 { rgb("#F0F4F9") },
  table.header([页], [题目], [考点], [答案摘要]),
  [p6], [Frobenius 范数], [$A, B$ 的 $||dot||_F$], [$5$；$7$，$14$],
  [p9], [算子范数], [$||A||_1, ||A||_infinity, ||A||_2$], [$14, 11, 10$；$x=e_2$],
  [p21], [Doolittle LU + 求解], [$A = L U$，$L y=b, U x=y$], [$x=(1,2,-1)^T$],
  [p24], [Cholesky + $L D L^T$], [按列算 $G$], [$G$ 见下；$D = op("diag")(4,9,4)$],
  [p51], [迭代法收敛性], [Jacobi / GS 矩阵、谱半径], [(1) 都收敛，$rho_J=1/2, rho_(G S)=1/4$；(2) 都不收敛],
  [p56], [共轭梯度], [两步手算 CG], [$x_2=(3/4,-1/4)^T$],
  [p59], [最小二乘], [正规方程、残差正交], [$x=(2,3)^T$，$r^T r = 6$],
  [p61], [Gram–Schmidt QR], [薄 QR $A = Q R$], [$Q, R$ 见下],
  [p63], [Householder], [$H x$，$H y$，保长度], [$H x=(-3,0,0)^T$；$H y=(-2,0,1)^T$],
  [p64], [SVD 与伪逆], [紧致 SVD、$A^(dagger) b$], [$sigma_1=25$，$A^(dagger)b=(3/25,4/25)^T$],
  [p66], [二分法], [3 次二分、误差上界], [区间 $[5/4, 11/8]$，$|e| <= 1/16$],
  [p73], [不动点迭代], [全局收敛、$x_1,x_2$], [$x_1=7/8$，$x_2=497/512$],
  [p79], [牛顿法], [$x^2-9$，$x_0=4$], [$x_1=25/8$，$x_2=1201/400$],
  [p80], [算子范数（二）], [$A = mat(0,0;-3,4)$], [$||A||_1=3, ||A||_infinity=7, ||A||_2=5$],
  [p81], [列主元 LU（二）], [$P A = L U$，解方程], [$x=(1,1,1)^T$；见补注],
  [p82], [Cholesky（二）], [SPD 判断、解方程], [$x=(1,-1)^T$],
  [p83], [CG（二）], [$x_0=(1,0,1)^T$，一步收敛], [$x_1=(6/5,1/5,1)^T$，$r_1=0$],
  [p84], [最小二乘（二）], [直线拟合 $y=a+c t$], [$a=1/2, c=3/2$，$r^T r=3/2$],
  [p85], [Householder QR（二）], [两步反射、$Q, R$], [$R$ 对角 $-5,-5,3$],
  [p86], [SVD（二）], [从 $A A^T$ 求 SVD / 伪逆], [$A^(dagger)b=(3/5,4/5,2)^T$],
  [p87], [牛顿（二）], [重根普通 / 修正牛顿], [普通 $x_1=2, x_2=3/2$；修正一步到 1],
)

#example("p6 矩阵范数练习")[
  $A = mat(-1, 2; -2, 4)$：$||A||_F = sqrt(1 + 4 + 4 + 16) = sqrt(25) = 5$。
  $B = mat(2, -2, 3; 1, 1, 2; -1, 3, 4)$：$||B||_F = sqrt(4+4+9+1+1+4+1+9+16) = sqrt(49) = 7$；$\|-2 B\|_F = 2 ||B||_F = 14$。
]

#example("p9 算子范数练习")[
  $A = mat(3, -8; 4, 6)$。列绝对值和 $14, 6$ $=>$ $||A||_1 = 14$；行绝对值和 $11, 10$ $=>$ $||A||_infinity = 11$。
  $A^T A = mat(25, 0; 0, 100)$，特征值 $25, 100$，$||A||_2 = sqrt(100) = 10$；达界单位向量 $x = (0, 1)^T$，$||A x||_2 = 10$。
]

#example("p21 Doolittle LU 练习")[
  $A = mat(2,-1,1; 4,1,4; -2,4,5)$，$b = vec(-1, 2, 1)$。
  $ L = mat(1,0,0; 2,1,0; -1,1,1), quad U = mat(2,-1,1; 0,3,2; 0,0,4). $
  $L y = b$：$y = (-1, 4, -4)^T$；$U x = y$：$x = (1, 2, -1)^T$；$A x = b$ 验算成立。
]

#example("p24 Cholesky 分解练习")[
  $A = mat(4,2,-2; 2,10,5; -2,5,9)$。
  $ G = mat(2,0,0; 1,3,0; -1,2,2), quad A = G G^T. $
  $A = L D L^T$：$L = mat(1,0,0; 1/2,1,0; -1/2,2/3,1)$，$D = op("diag")(4,9,4)$。
]

#example("p51 迭代法收敛性练习")[
  (1) $A = mat(4,2; 2,4)$，$b = (6,6)^T$：
  $ B_J = mat(0,-1/2; -1/2,0)$，$rho(B_J) = 1/2 < 1$；$B_(G S) = mat(0,-1/2; 0,1/4)$，$rho(B_(G S)) = 1/4 < 1$。
  两者都对任意初值收敛，GS 更快。
  #linebreak()
  (2) $B = mat(1,2; 2,1)$，$b$ 不变：
  $ B_J = mat(0,-2; -2,0)$，$rho = 2$；$B_(G S) = mat(0,-2; 0,4)$，$rho = 4$；均不收敛。
]

#example("p56 CG 练习")[
  $A = mat(3,1; 1,3)$，$b = (2,0)^T$，$x_0 = 0$。
  $r_0 = p_0 = (2,0)^T$，$alpha_0 = 4/12 = 1/3$，$x_1 = (2/3, 0)^T$，$r_1 = (0, -2/3)^T$，$beta_0 = 1/9$，$p_1 = (2/9, -2/3)^T$；
  $alpha_1 = 3/8$，$x_2 = (3/4, -1/4)^T$，$r_2 = 0$，$A x_2 = (2,0)^T$。
]

#example("p59 最小二乘练习")[
  $A = mat(1,-1; 1,0; 1,1)$，$b = (0,0,6)^T$：
  $A^T A = mat(3,0; 0,2)$，$A^T b = (6,6)^T$，$x = (2,3)^T$；$r = b - A x = (1,-2,1)^T$，$A^T r = 0$，$r^T r = 6$。
]

#example("p61 Gram–Schmidt QR 练习")[
  $A = mat(3,-1; 4,7; 0,12)$：
  $q_1 = (3/5, 4/5, 0)^T$，$w = a_2 - 5 q_1 = (-4, 3, 12)^T$，$||w|| = 13$，$q_2 = (-4/13, 3/13, 12/13)^T$；
  $Q = mat(3/5, -4/13; 4/5, 3/13; 0, 12/13)$，$R = mat(5,5; 0,13)$。
]

#example("p63 Householder 练习")[
  $x = (1,2,2)^T$，$||x||_2 = 3$，$e_1 = (1,0,0)^T$，$v = x + 3 e_1 = (4,2,2)^T$，
  $ H = I - (2 v v^T)/(v^T v) = mat(-1/3, -2/3, -2/3; -2/3, 2/3, -1/3; -2/3, -1/3, 2/3), quad H x = vec(-3,0,0). $
  对 $y = (0,1,2)^T$：$H y = (-2, 0, 1)^T$，$||H y||_2 = sqrt(5) = ||y||_2$。
]

#example("p64 SVD 与伪逆练习")[
  $A = mat(9,12; 12,16; 0,0) = mat(3; 4; 0) mat(3, 4)$，$b = (3,4,1)^T$。
  $A^T A = mat(225,300; 300,400)$，特征值 $625, 0$，$sigma_1 = 25$，$v_1 = (3/5,4/5)^T$，$u_1 = (3/5,4/5,0)^T$。
  紧致 SVD：$A = mat(3/5; 4/5; 0) (25) mat(3/5, 4/5)$。
  $ A^(dagger) = mat(9/625, 12/625, 0; 12/625, 16/625, 0), quad A^(dagger) b = vec(3/25, 4/25). $
]

#example("p66 二分法练习")[
  $f(x) = x^3 - x - 1$，$[1,2]$。第 1 次中点 $3/2$，$f > 0$，区间 $[1,3/2]$；
  第 2 次中点 $5/4$，$f = -19/64 < 0$，区间 $[5/4, 3/2]$；
  第 3 次中点 $11/8$，$f = 115/512 > 0$，区间 $[5/4, 11/8]$。
  取中点 $21/16$，误差上界 $((11/8 - 5/4))/2 = 1/16$。
]

#example("p73 不动点练习")[
  $g(x) = (x^2 + 7)/8$，$[0,2]$：$g([0,2]) = [7/8, 11/8] subset [0,2]$，$g'(x) = x/4$，$max |g'| = 1/2 < 1$，收敛到 $x^* = 1$。
  $x_0 = 0 -> x_1 = 7/8 = 0.875 -> x_2 = 497/512 approx 0.9707$。
]

#example("p79 牛顿法练习")[
  $f(x) = x^2 - 9$，$x_0 = 4$，$x_(k+1) = 1/2(x_k + 9/x_k)$。
  $x_1 = 25/8$，$f(x_1) = 49/64$；$x_2 = 1201/400$，$f(x_2) = 2401/160000$。
]

#example("p80–p87（二）补充题答案摘要")[
  + p80：$A = mat(0,0; -3,4)$，$||A||_1 = 3$，$||A||_infinity = 7$，$A^T A = mat(9,-12; -12,16)$，特征值 $25,0$，$||A||_2 = 5$，达界 $x = (-3/5, 4/5)^T$。
  + p81：$A = mat(0,2,1; 2,1,0; 1,3,2)$，$b = (3,3,6)^T$。按习题答案：换 1、2 行，$P = mat(0,1,0; 1,0,0; 0,0,1)$，
    $L = mat(1,0,0; 0,1,0; 1/2,5/4,1)$，$U = mat(2,1,0; 0,2,1; 0,0,3/4)$，$x = (1,1,1)^T$。
    （严格每步列主元会在第 2 步再换 2、3 行，见第二章补注；同样得 $x=(1,1,1)^T$。）
  + p82：$A = mat(9,6; 6,8)$，$b = (3,-2)^T$，$G = mat(3,0; 2,2)$，$y = (1,-2)^T$，$x = (1,-1)^T$。
  + p83：$A = mat(4,1,0; 1,4,0; 0,0,3)$，$b = (5,2,3)^T$，$x_0 = (1,0,1)^T$，$r_0 = (1,1,0)^T$，$alpha_0 = 1/5$，$x_1 = (6/5,1/5,1)^T$，$r_1 = 0$。
  + p84：点 $(0,1),(1,1),(2,4)$，$A = mat(1,0; 1,1; 1,2)$，$A^T A = mat(3,3; 3,5)$，$A^T b = (6,9)^T$，$a = 1/2, c = 3/2$，$r = (1/2,-1,1/2)^T$，$r^T r = 3/2$。
  + p85：$A = mat(3,-3,-3; 4,1,-4; 0,4,5)$，$H_1 = mat(-3/5,-4/5,0; -4/5,3/5,0; 0,0,1)$，$H_2 = mat(1,0,0; 0,-3/5,-4/5; 0,-4/5,3/5)$，
    $R = mat(-5,1,5; 0,-5,-4; 0,0,3)$，$Q = mat(-3/5,12/25,16/25; -4/5,-9/25,-12/25; 0,-4/5,3/5)$。
  + p86：$A = mat(3,4,0; 0,0,2)$，$b = (5,4)^T$，$A A^T = mat(25,0; 0,4)$，$sigma_1 = 5, sigma_2 = 2$，$U = I_2$，$V_r = mat(3/5,0; 4/5,0; 0,1)$，
    $A^(dagger) = mat(3/25,0; 4/25,0; 0,1/2)$，$A^(dagger) b = (3/5, 4/5, 2)^T$。
  + p87：$f(x) = (x-1)^2$，$x_0 = 3$；普通牛顿 $x_1 = 2, x_2 = 3/2$，误差 $2 -> 1 -> 1/2$（比值 $1/2$）；修正牛顿 $x_1 = 1$，$f(1) = 0$。
]

== 作业题索引与代表题全解（`计算方法与优化作业_1218.pdf`，11 次）

#table(
  columns: (0.5fr, 1.35fr, 1.4fr, 1.4fr),
  align: (center, left, left, left),
  stroke: 0.4pt + rgb("#C9D3E0"),
  fill: (_, y) => if y == 0 { rgb("#F0F4F9") },
  table.header([次], [来源 / 题号], [考点], [本笔记位置]),
  [1], [Page 72 1–5], [范数验证、Cauchy–Schwarz 等号、$||A||_F$ 列分块、Frobenius 相容性、max 范数相容性], [第一章；附录代表题 1],
  [2], [Page 37 7,8,10,11；Page 134 1–3], [Gauss 消元保对称 / 对角占优 / 正定 / Schur 补；Jacobi vs GS 反例；$rho=0$ 有限步终止；3 阶矩阵正定与迭代收敛], [第二、三章],
  [3], [补充题；Page 158 5,6], [严格对角占优 + $0<omega<=1$ 时 SOR 收敛；A-共轭向量线性无关；GS = 逐坐标极小化], [第三、四章；附录代表题 2],
  [4], [Page 158 7,8,9], [Krylov 维数 $<=$ 不同特征值个数；CG 至多 $l$ 步；CG 的 2-范数误差界], [第四章],
  [5], [Page 97 2,3,4,5,10], [LS 全部解；Householder 映射；Givens 旋转；复 Givens 酉矩阵；$A X A = A$, $(A X)^T = A X$], [第五章；附录代表题 3],
  [6], [两次 Householder QR], [3×3 矩阵 Householder QR 与验证], [第五章；附录代表题 4],
  [7], [迭代法收敛阶两题], [$x - ln x = 2$ 两种格式；$2x^3 - x - 1 = 0$ 两种格式], [第六章],
  [8], [差商表 / 插值误差], [Newton 插值 $N_1,N_2,N_3$；Taylor 与 Lagrange 误差对比], [第七章；附录代表题 5],
  [9], [凸包；凸函数二阶条件；强凸], [$op("conv") S$ 三性质；log-sum-exp、几何平均、$p$-范数；一般范数下强凸定义等价性], [第八章；附录代表题 6],
  [10], [病态 LS / 新 Sigmoid / LP / 最优性 / top-k], [正则化抑制病态；非凸损失；LP 转化与求解；等式 / 非负约束最优性；top-$k$ 和等价], [第八章；附录代表题 7],
  [11], [习题 5.7 对偶四题], [$||x||_1$、$||A x-b||_1$、$||A x-b||_infinity$、球约束二次目标的对偶], [第八章],
)

#example("代表题 1（作业 1，Page 72 第 3、4 题）")[
  (3) 设 $A = [a_1, dots, a_n]$ 按列分块，则
  $ ||A||_F^2 = sum_(i=1)^m sum_(j=1)^n |a_(i j)|^2 = sum_(j=1)^n sum_(i=1)^m |a_(i j)|^2 = sum_(j=1)^n ||a_j||_2^2. $
  (4) 设 $B = [b_1, dots, b_p]$，则 $A B = [A b_1, dots, A b_p]$。由 (3) 与 $||A x||_2 <= ||A||_2 ||x||_2$：
  $ ||A B||_F^2 = sum_(j=1)^p ||A b_j||_2^2 <= sum_(j=1)^p ||A||_2^2 ||b_j||_2^2 = ||A||_2^2 ||B||_F^2, $
  故 $||A B||_F <= ||A||_2 ||B||_F$。再利用 $||C^T||_F = ||C||_F$、$||C^T||_2 = ||C||_2$：
  $ ||A B||_F = ||B^T A^T||_F <= ||B^T||_2 ||A^T||_F = ||B||_2 ||A||_F. $
]

#example("代表题 2（作业 3.1：严格对角占优且 0<ω≤1 时 SOR 收敛）")[
  设 $A = D + L + U$ 按行严格对角占优，$0 < omega <= 1$。设 $lambda$ 是 $B_omega$ 的特征值，$x != 0$ 为特征向量：
  $ lambda(D + omega L) x = [(1-omega)D - omega U] x. $
  取 $i$ 使 $|x_i| = max_j |x_j| =: M > 0$，写第 $i$ 个分量：
  $ |lambda| (|a_(i i)| - omega sum_(j<i) |a_(i j)|) M <= ((1-omega)|a_(i i)| + omega sum_(j>i) |a_(i j)|) M. $
  若 $|lambda| >= 1$，则左边 $>= (|a_(i i)| - omega sum_(j<i) |a_(i j)|) M$，与右边比较需要
  $ |a_(i i)| - omega sum_(j<i) |a_(i j)| > (1-omega)|a_(i i)| + omega sum_(j>i) |a_(i j)| $
  $ <==> omega(|a_(i i)| - sum_(j != i) |a_(i j)|) > 0, $
  由严格对角占优与 $omega > 0$ 成立；矛盾。故 $|lambda| < 1$，$rho(B_omega) < 1$，SOR 收敛。
]

#example("代表题 3（作业 5，Page 97 第 2 题）")[
  $A = mat(1,3,1,1; 2,0,0,0; 1,0,0,0)$，$b = (1,1,1)^T$。设 $x = (x_1,x_2,x_3,x_4)^T$：
  $ ||A x - b||_2^2 = (x_1 + 3x_2 + x_3 + x_4 - 1)^2 + (2x_1 - 1)^2 + (x_1 - 1)^2. $
  后两项配方：
  $(2x_1 - 1)^2 + (x_1 - 1)^2 = 5x_1^2 - 6x_1 + 2 = 5(x_1 - 3/5)^2 + 1/5$。
  故最小残差平方为 $1/5$，最优解满足 $x_1 = 3/5$ 且 $x_1 + 3x_2 + x_3 + x_4 = 1$，即 $3x_2 + x_3 + x_4 = 2/5$。
  令 $x_2 = s, x_3 = t$，全部最小二乘解为
  $ x = (3/5, s, t, 2/5 - 3s - t)^T, quad s, t in RR. $
]

#example("代表题 4（作业 6：Householder QR）")[
  $A = mat(1,-4,3; 2,2,1; 2,3,2)$。第一列 $x_1 = (1,2,2)^T$，$||x_1|| = 3$，取 $u_1 = 1/sqrt(3)(1,-1,-1)^T$（等价于 $v_1 = x_1 + 3 e_1 = (4,2,2)^T$ 归一化），
  $ H_1 = mat(1/3, 2/3, 2/3; 2/3, 1/3, -2/3; 2/3, -2/3, 1/3), quad H_1 A = mat(3,2,3; 0,-4,1; 0,-3,2). $
  再对 $( -4, -3)^T$ 取 $u_2 = 1/sqrt(10)(1,-3)^T$，嵌入得
  $ H_2 = mat(1,0,0; 0,4/5,3/5; 0,3/5,-4/5), quad R = H_2 H_1 A = mat(3,2,3; 0,-5,2; 0,0,-1). $
  $Q = H_1 H_2 = mat(1/3, 14/15, -2/15; 2/3, -2/15, 11/15; 2/3, -1/3, -2/3)$，且 $Q^T Q = I_3$，$Q R = A$。
]

#example("代表题 5（作业 8：差商与 Taylor / Lagrange 误差）")[
  见第七章例 8.1、例 8.2：差商表给出 $N_1 = 1 - 8x$，$N_2 = 3x^2 - 2x + 1$，$N_3 = x^3 + 4x^2 - 4x + 1$；
  $f = x^4$ 时 $T_3 = 0$ 在 $[-1,1]$ 误差 $1$，取节点 $-2,-1,1,2$ 的 $L_3 = 5x^2 - 4$ 误差 $4$。
]

#example("代表题 6（作业 9.2：log-sum-exp 凸、几何平均凹）")[
  (1) $f(x) = ln(sum_k e^(x_k))$：令 $z_k = e^(x_k)$，$s = sum z_k$，
  $ v^T nabla^2 f(x) v = 1/s^2 [(sum_k z_k)(sum_k z_k v_k^2) - (sum_k z_k v_k)^2] >= 0 $
  由 Cauchy–Schwarz，故 $nabla^2 f >= 0$，$f$ 凸。
  #linebreak()
  (2) $f(x) = (product_k x_k)^(1/n)$，$x > 0$：$partial f / partial x_i = f/(n x_i)$，$partial^2 f / partial x_i partial x_j = f/(n^2 x_i x_j) - delta_(i j) f/(n x_i^2)$，
  $ v^T nabla^2 f v = f/n^2 [(sum_i v_i/x_i)^2 - n sum_i (v_i/x_i)^2] <= 0 $（Cauchy–Schwarz），故 $f$ 凹。
]

#example("代表题 7（作业 10.1：病态最小二乘与正则化）")[
  $U = mat(1,0,0; 0,1/2,-sqrt(3)/2; 0,sqrt(3)/2,1/2)$，$A = U op("diag")(10^(-6), 2, 3) U^T$。
  模型一 $min 1/2||A x - b||^2$ 的解 $x^* = A^(-1) b$；模型二 $min 1/2||A x - b||^2 + mu ||x||^2$ 的解 $x_mu^* = (A^T A + 2 mu I)^(-1) A^T b$。
  令 $D = op("diag")(10^(-6), 2, 3)$，则
  $ x^* = U D^(-1) U^T b, quad x_mu^* = U (D^2 + 2 mu I)^(-1) D U^T b. $
  当 $b = (10^(-4), 0, 0)^T$ 时（$U^T b = b$）：
  $ x^* = (100, 0, 0)^T, quad x_mu^* = ((10^(-10))/(10^(-12) + 2 mu), 0, 0)^T. $
  例如 $mu = 10^(-6)$ 时 $x_mu^* approx (5 times 10^(-5), 0, 0)^T$。$kappa_2(A) = 3 times 10^6$，
  正则化后 $kappa_2(A^T A + 2 mu I) = (9 + 2 mu)/(10^(-12) + 2 mu) < 9 times 10^12 = kappa_2(A^T A)$，抑制小特征值方向的噪声放大。
]

== 高频易错点总清单（考前 10 分钟）

#block(fill: rgb("#FBF0EE"), stroke: (left: 3pt + red), inset: 0.9em, radius: (right: 3pt))[
  #set par(first-line-indent: 0em)
  #text(size: 9.2pt)[
  #strong[A 误差 / 范数]
  + 有效数字位数从第一个非零数字起；末尾 0 要保留；$n$ 位 $<=> |x-x^*| <= 0.5 times 10^(m-n)$。
  + 相对误差分母用真值 / 近似值分清；函数条件数 $|x f'/f|$。
  + $||A||_1$ 列和最大、$||A||_infinity$ 行和最大；$||A||_2 = sqrt(lambda_max(A^T A))$；$||A||_F^2 = sum sigma_i^2$。
  + 条件数依赖范数；谱条件数才是 $sigma_max/sigma_min$；行列式小不等于病态。
  #linebreak()
  #strong[B 直接法]
  + Doolittle：$L$ 单位下三角；$u_(k j) = a_(k j) - sum_(s<k) l_(k s) u_(s j)$；$l_(i k) = (a_(i k) - sum_(s<k) l_(i s) u_(s k))/u_(k k)$。
  + 列主元要换 $b$，且 $P A = L U$ 解 $L y = P b$；$L$ 已算列不随换行改变。
  + Cholesky 只对 SPD，$g_(i i) > 0$；$L D L^T$ 的 $D$ 是 $d_j$ 不是 $sqrt(d_j)$。
  + 追赶法 $U$ 单位上三角，最后 $x_n = y_n$，$gamma_n$ 不算。
  #linebreak()
  #strong[C 迭代法]
  + $rho(B) < 1$ 是充要条件（对任意初值）；$||B|| < 1$ 只是充分。
  + 复特征值取模；$B_J = -D^(-1)(L+U)$，$B_(G S) = -(D+L)^(-1) U$，$B_omega = (D+omega L)^(-1)[(1-omega)D - omega U]$。
  + SOR 收敛 $=> 0<omega<2$；SPD + $0<omega<2$ $=>$ SOR 收敛（不是必要条件）。
  + Jacobi 与 GS 收敛性互不蕴含。
  #linebreak()
  #strong[D 梯度 / CG]
  + $r_k = b - A x_k$；$nabla phi = -r_k$；$alpha_k = (r_k^T r_k)/(p_k^T A p_k)$；$beta_k = (r_(k+1)^T r_(k+1))/(r_k^T r_k)$。
  + $r_(k+1) = 0$ 立即停；$A$ 必须 SPD；共轭是 $p_i^T A p_j = 0$，残差才是 $r_i^T r_j = 0$。
  + 最速下降 $O(kappa log(1/epsilon))$，CG $O(sqrt(kappa) log(1/epsilon))$。
  #linebreak()
  #strong[E 最小二乘 / QR / SVD / 伪逆]
  + 正规方程 $A^T r = 0$ 不是 $r = 0$；$A^T A$ 可能奇异；$kappa(A^T A) = kappa_2(A)^2$。
  + $Q^T b = (c_1; c_2)$，解 $R x = c_1$，最小残差 $||c_2||$；$Q^T$ 作用顺序 $H_1, H_2, dots$。
  + Householder 选 $alpha = -op("sgn")_+(a_1)||a||$；$Q = H_1 H_2 dots H_n$ 一般不对称。
  + 奇异值降序；$u_i = A v_i / sigma_i$；$A^(dagger) = V_r Sigma_r^(-1) U_r^T$；最小范数解 $x_min in op("range")(A^T)$。
  + 最小二乘解唯一 $<=>$ 列满秩，不是行满秩；伪逆不是逆。
  #linebreak()
  #strong[F 非线性方程]
  + 二分法误差 $(b-a)/2^(k+1)$；全局不动点必须同时验证自映射与压缩。
  + $|g'(x^*)| < 1$ 局部收敛；$|g'(x^*)| > 1$ 局部排斥（未必整体发散）。
  + 收敛阶看 $g$ 在 $x^*$ 的导数：$g' != 0$ 一阶；$g'=0, g'' != 0$ 二阶；一般第一个非零 $g^((p))$。
  + 重根：普通牛顿线性，比值 $(m-1)/m$；修正牛顿 $x - m f/f'$ 恢复二阶；割线法阶 1.618。
  #linebreak()
  #strong[G 插值 / 积分]
  + 余项 $(f^((n+1))(xi))/((n+1)!) omega_(n+1)(x)$；差商分母 $x_k - x_0$；$N_n = L_n$。
  + 分段线性误差 $M_2 h^2/8$；Runge 现象；Hermite $C^1$、样条 $C^2$。
  + 梯形精度 1、Simpson 3、Cotes 5；$n$ 偶 NC 至少 $n+1$ 次；$n>=8$ 不稳定。
  + 复化梯形 $O(h^2)$，复化 Simpson $O(h^4)$；Romberg 系数 $4^j - 1$。
  #linebreak()
  #strong[H 优化]
  + 凸集 $theta in [0,1]$；凸函数 $nabla^2 f >= 0$ 对所有 $x$；凹函数 $nabla^2 f <= 0$。
  + 强凸定义 1/2 仅对 2-范数等价；凸问题局部最优 = 全局；最优性条件 $nabla f(x)^T(y-x) >= 0$。
  + LP 对偶符号（$max -b^T nu$ s.t. $A^T nu + c >= 0$ 或 $max b^T y$ s.t. $A^T y <= c$）。
  + 弱对偶总成立；强对偶需条件（LP 可行 / Slater）；KKT 在凸 + Slater 下充要；互补松弛 $lambda_i c_i = 0$。
  + SDP 松弛 $X = x x^T -> X >= 0$（加 $tilde(X)_(n+1,n+1)=1$）；$"LP" subset "QP / QCQP" subset "SOCP" subset "SDP"$。
  + Armijo 只限制步长不太大；$L$-光滑 $alpha <= 1/L$；凸 $O(1/k)$，强凸 $O(kappa log(1/epsilon))$；$kappa = L/m$。
  ]
]

== 考前 30 分钟速记卡

#block(fill: rgb("#F3F6FA"), stroke: (left: 3pt + navy), inset: 1em, radius: (right: 3pt))[
  #set par(first-line-indent: 0em)
  #text(size: 9.8pt)[
  - #strong[拿到卷子先写]：$kappa(A) = ||A|| ||A^(-1)||$；$P A = L U$；$A = G G^T$；$rho(B)<1$；$p^T A p$；$A^T A x = A^T b$；$A^(dagger) = V_r Sigma_r^(-1) U_r^T$；$|e_(k+1)|/|e_k|^p$；$f^((n+1))(xi)/((n+1)!) omega_(n+1)$；$nabla f(x)^T(y-x)>=0$；KKT 四条件；$f(x- alpha nabla f) <= f(x) - alpha/2 ||nabla f||^2$。
  #linebreak()
  - #strong[手算顺序]：LU 行→列交替；Cholesky 列→列；CG 五件套；Householder 取活动列→$alpha$→$v$→$H$→更新；GS 减投影；SVD 先算 $A^T A$ 特征值开方再求 $v_i, u_i$；二分表中点符号；牛顿 $x - f/f'$。
  #linebreak()
  - #strong[证明套路]：范数 / 条件数 → Cauchy–Schwarz + 相容性；收敛性 → $e_k = B^k e_0$ 或压缩映射；CG → 左乘 $p_j^T A$ / 归纳；最小二乘 → 展开平方 + 正交分解；凸性 → 二阶条件 / 定义 / 一阶下界；对偶 → $inf_x L$；KKT → 弱对偶 + Slater。
  #linebreak()
  - #strong[交卷前检查]：$A x = b$ 验算；$Q^T Q=I$；$r^T A=0$；$g(x^*)=x^*$；权重和 $= b-a$；$f(x)$ 单调；$P A = L U$；特征值 / 奇异值排序；$x_min perp ker A$；$lambda_i c_i = 0$。
  ]
]

== 12 天复习路线（按 12/14–12/24，可按实际调整）

#table(
  columns: (0.7fr, 2.0fr, 1.9fr),
  align: (center, left, left),
  stroke: 0.4pt + rgb("#C9D3E0"),
  fill: (_, y) => if y == 0 { rgb("#E8EEF6") },
  table.header([日期], [主任务], [配套 / 检查]),
  [12/14], [A 基础 + B 直接法：背范数 / 条件数 / LU / Cholesky], [review p3–24；做 p6/9/21/24/80/81/82],
  [12/15], [C 迭代法 + D 梯度法：推 $B_J, B_(G S), B_omega$ 与 CG 递推], [review p25–56；做 p51/56/83],
  [12/16], [E 最小二乘 / QR / SVD / 伪逆], [review p57–64；做 p59/61/63/64/84/85/86],
  [12/17], [F 非线性方程：收敛定理 + 收敛阶 + 重根牛顿], [review p65–79；做 p66/73/79/87；读 `收敛性定理证明.pdf`],
  [12/18], [A–F 第一轮复盘：闭卷做 review 全部习题], [遮住 `习题答案.md` 校对],
  [12/19], [G 插值与数值积分：余项 / 差商 / 代数精度 / NC / 复化 / Romberg], [重做第 7 章例题与 Romberg 表],
  [12/20], [H 优化①②：凸集、保凸、分离超平面、凸函数判定], [第 8 章 8.1–8.2；作业 9 精选],
  [12/21], [H 优化③④：LP/QP/QCQP/SOCP/SDP、对偶、KKT], [第 8 章 8.3–8.4；作业 10/11],
  [12/22], [H 优化⑤：梯度下降、Armijo、光滑强凸、LASSO], [第 8 章 8.5；推导 $O(1/k)$ 与 $O(kappa log(1/epsilon))$],
  [12/23], [全真模拟：限时 2h 做 `模拟考题` A/B 卷], [对照详解，错题回到对应章节],
  [12/24], [只过公式速查 + 易错清单 + 错题本，早睡], [附录“考前 30 分钟速记卡”],
)
