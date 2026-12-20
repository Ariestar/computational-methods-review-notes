#import "template.typ": *

= 附录

== 公式速查（按 A–H 分块）

#block(fill: rgb("#F3F6FA"), stroke: (left: 3pt + navy), inset: 0.9em, radius: (right: 3pt))[
  #set par(first-line-indent: 0em)
  #text(size: 9.2pt)[
    考前最后过一遍：下面只列必须默写的公式与成立条件#linebreak() 推导与例题见各章正文。
  ]
]

=== A 误差、范数、条件数

#table(
  columns: (1.05fr, 3.2fr),
  align: (left, left),
  stroke: 0.4pt + rgb("#C9D3E0"),
  fill: (_, y) => if y == 0 { rgb("#E8EEF6") },
  table.header([主题], [公式 / 条件]),
  [绝对 / 相对误差], [$e = x - x^*$，$e_r = (x - x^*)/x^* approx e/x$#linebreak() 误差限 $|x - x^*| <= epsilon^*$],
  [有效数字], [$x = plus.minus 0.a_1 a_2 dots a_n times 10^m$，$|x - x^*| <= 0.5 times 10^(m-n)$ $<=>$ $n$ 位有效数字],
  [误差传播], [$e(f) approx f'(x^*) e(x^*)$#linebreak() $e_r(f) approx (x^* f'(x^*))/(f(x^*)) e_r(x^*)$#linebreak() $C_p = |(x f'(x))/f(x)|$],
  [多变量传播], [$e(f) approx sum_i (partial f)/(partial x_i) e(x_i)$],
  [浮点数], [$x = plus.minus 0.d_1 dots d_t beta^j$#linebreak() $op("fl")(x) = x(1 + delta)$，$|delta| <= u = 1/2 beta^(1-t)$#linebreak() 双精度 $u approx 1.1 times 10^(-16)$],
  [Horner], [$P_n(x) = (dots((a_n x + a_(n-1))x + dots)x + a_0$，乘法 $n$ 次、加法 $n$ 次],
  [向量范数], [$||x||_1 = sum |x_i|$，$||x||_2 = sqrt(sum x_i^2)$，$||x||_infinity = max |x_i|$，$||x||_p = (sum |x_i|^p)^(1/p)$],
  [等价关系], [$||x||_infinity <= ||x||_1 <= n||x||_infinity$，$||x||_infinity <= ||x||_2 <= sqrt(n)||x||_infinity$，$||x||_1 <= sqrt(n)||x||_2 <= n||x||_1$],
  [矩阵范数], [$||A||_F = sqrt(sum_(i j) a_(i j)^2) = sqrt(op("tr")(A^T A))$#linebreak() $||A||_* = sum sigma_i$#linebreak() $||A B||_F <= ||A||_F ||B||_F$],
  [算子范数], [$||A||_1 = max_j sum_i |a_(i j)|$（列和最大）#linebreak() $||A||_infinity = max_i sum_j |a_(i j)|$（行和最大）#linebreak() $||A||_2 = sqrt(lambda_max(A^T A)) = sigma_max$],
  [算子范数性质], [$||A x|| <= ||A|| ||x||$#linebreak() $||I|| = 1$#linebreak() 与给定向量范数相容的矩阵范数中算子范数最小],
  [逆矩阵界], [$||A|| < 1 => I plus.minus A$ 可逆，$1/(1+||A||) <= ||(I plus.minus A)^(-1)|| <= 1/(1-||A||)$],
  [逆扰动], [$||A^(-1) - B^(-1)|| <= ||A^(-1)|| ||B^(-1)|| ||A - B||$#linebreak() $||A^(-1)|| >= 1/(||A||)$],
  [条件数], [$kappa(A) = ||A|| ||A^(-1)|| >= 1$#linebreak() $kappa_2 = sigma_max/sigma_min$#linebreak() $kappa(k A) = kappa(A)$],
  [$b$ / $A$ 扰动], [$(||delta x||)/(||x||) <= kappa (||delta b||)/(||b||)$#linebreak() $(||delta x||)/(||x + delta x||) <= kappa (||delta A||)/(||A||)$],
  [病态迹象], [近似相关行列 / 小主元 / 特征值悬殊#linebreak() 但行列式小不等于病态],
)

=== B 直接法

#table(
  columns: (1.05fr, 3.2fr),
  align: (left, left),
  stroke: 0.4pt + rgb("#C9D3E0"),
  fill: (_, y) => if y == 0 { rgb("#E8EEF6") },
  table.header([主题], [公式 / 条件]),
  [Gauss 消元], [$m_(i k) = a_(i k)^((k)) / a_(k k)^((k))$#linebreak() $a_(i j)^((k+1)) = a_(i j)^((k)) - m_(i k) a_(k j)^((k))$#linebreak() $b_i^((k+1)) = b_i^((k)) - m_(i k) b_k^((k))$],
  [回代], [$x_n = b_n^((n))/a_(n n)^((n))$#linebreak() $x_k = (b_k^((k)) - sum_(j>k) a_(k j)^((k)) x_j)/a_(k k)^((k))$],
  [运算量], [Gauss 消元 + 回代约 $2/3 n^3$（乘除计）#linebreak() LU 分解约 $n^3/3$，回代 $n^2/2$#linebreak() Cramer $O((n+1)!)$],
  [主元定理], [所有主元非零 $<=>$ 各阶顺序主子式 $Delta_k != 0$],
  [列主元], [$P A = L U$#linebreak() $|a_(p k)^((k))| = max_(k <= i <= n) |a_(i k)^((k))|$#linebreak() 解 $L y = P b$，$U x = y$],
  [Doolittle], [$u_(k j) = a_(k j) - sum_(s<k) l_(k s) u_(s j)$（$j >= k$）#linebreak() $l_(i k) = (a_(i k) - sum_(s<k) l_(i s) u_(s k))/u_(k k)$（$i > k$）#linebreak() $l_(i i) = 1$],
  [Schur 补], [一步消元后 $A_2 = A_(2 2) - a_1 a_1^T/a_(1 1)$#linebreak() $k$ 步后右下块为 Schur 补 $S = A_(2 2) - A_(2 1) A_(1 1)^(-1) A_(1 2)$],
  [Cholesky], [$A = G G^T$（SPD，$g_(i i) > 0$）#linebreak() $g_(j j) = sqrt(a_(j j) - sum_(k<j) g_(j k)^2)$#linebreak() $g_(i j) = (a_(i j) - sum_(k<j) g_(i k) g_(j k))/g_(j j)$],
  [Cholesky 求解], [$G y = b$，$G^T x = y$#linebreak() 无需选主元#linebreak() 运算量约 $n^3/3$ + $n$ 次开方],
  [$L D L^T$], [$d_j = a_(j j) - sum_(k<j) l_(j k)^2 d_k$#linebreak() $l_(i j) = (a_(i j) - sum_(k<j) l_(i k) l_(j k) d_k)/d_j$#linebreak() $G = L D^(1/2)$],
  [追赶法], [$beta_1 = b_1, gamma_1 = c_1/beta_1$#linebreak() $beta_i = b_i - a_i gamma_(i-1)$，$gamma_i = c_i/beta_i$#linebreak() $y_i = (f_i - a_i y_(i-1))/beta_i$#linebreak() $x_i = y_i - gamma_i x_(i+1)$],
)

=== C 迭代法

#table(
  columns: (1.05fr, 3.2fr),
  align: (left, left),
  stroke: 0.4pt + rgb("#C9D3E0"),
  fill: (_, y) => if y == 0 { rgb("#E8EEF6") },
  table.header([主题], [公式 / 条件]),
  [分裂], [$A = M - N$#linebreak() $B = M^(-1) N$，$f = M^(-1) b$#linebreak() $x_(k+1) = B x_k + f$#linebreak() 误差 $e_k = B^k e_0$],
  [Jacobi], [$B_J = -D^(-1)(L+U)$，$f_J = D^(-1) b$#linebreak() $x_i^((k+1)) = (b_i - sum_(j!=i) a_(i j) x_j^((k)))/a_(i i)$],
  [Gauss–Seidel], [$B_(G S) = -(D+L)^(-1) U$，$f_(G S) = (D+L)^(-1) b$#linebreak() $x_i^((k+1)) = (b_i - sum_(j<i) a_(i j) x_j^((k+1)) - sum_(j>i) a_(i j) x_j^((k)))/a_(i i)$],
  [SOR], [$B_omega = (D+omega L)^(-1)[(1-omega)D - omega U]$，$f_omega = omega(D+omega L)^(-1) b$#linebreak() $omega=1$ 即 GS],
  [收敛判别], [$rho(B) < 1$（充要，对任意初值）#linebreak() $||B|| < 1$（充分）#linebreak() 误差 $||x_k - x^*|| <= (||B||^k)/(1-||B||) ||x_1 - x_0||$],
  [收敛速度], [$R(B) = -ln rho(B)$#linebreak() 迭代次数约 $(ln(1/epsilon))/(-ln rho(B))$],
  [对角占优], [严格对角占优：$|a_(i i)| > sum_(j!=i) |a_(i j)|$#linebreak() 则 Jacobi、GS 均收敛#linebreak() 不可约弱对角占优也收敛],
  [SOR 条件], [SOR 收敛 $=> 0 < omega < 2$#linebreak() $A$ 实对称正定且 $0<omega<2$ $=>$ SOR 收敛（推论 GS 收敛）],
)

=== D 梯度法与 CG

#table(
  columns: (1.05fr, 3.2fr),
  align: (left, left),
  stroke: 0.4pt + rgb("#C9D3E0"),
  fill: (_, y) => if y == 0 { rgb("#E8EEF6") },
  table.header([主题], [公式 / 条件]),
  [二次泛函], [$phi(x) = 1/2 x^T A x - b^T x$#linebreak() $nabla phi = A x - b = -r$#linebreak() $phi(x) - phi(x^*) = 1/2 ||x - x^*||_A^2$#linebreak() $A > 0$],
  [精确线搜索], [$alpha = (p^T r)/(p^T A p)$#linebreak() $r_+^T p = 0$#linebreak() 最速下降 $p = r$：$alpha_k = (r_k^T r_k)/(r_k^T A r_k)$],
  [最速下降], [$x_(k+1) = x_k + alpha_k r_k$，$r_(k+1) = r_k - alpha_k A r_k$#linebreak() $r_(k+1)^T r_k = 0$#linebreak() $||e_k||_A <= ((kappa-1)/(kappa+1))^k ||e_0||_A$#linebreak() $O(kappa log(1/epsilon))$],
  [A-共轭], [$p_i^T A p_j = 0$（$i != j$）#linebreak() 非零 A-共轭向量线性无关#linebreak() $n$ 个共轭方向做精确线搜索 $n$ 步精确 $x^*$],
  [共轭方向法系数], [$x^* - x_0 = sum c_i p_i$，$c_i = (p_i^T r_0)/(p_i^T A p_i)$#linebreak() $alpha_k = c_k$],
  [CG 递推], [$r_0 = b - A x_0$，$p_0 = r_0$#linebreak() $alpha_k = (r_k^T r_k)/(p_k^T A p_k)$，$x_(k+1) = x_k + alpha_k p_k$，$r_(k+1) = r_k - alpha_k A p_k$#linebreak() $beta_k = (r_(k+1)^T r_(k+1))/(r_k^T r_k)$，$p_(k+1) = r_(k+1) + beta_k p_k$],
  [结构定理], [$r_(k+1) perp p_i$（$i <= k$）#linebreak() $r_i perp r_j$（$i != j$）#linebreak() $p_i^T A p_j = 0$（$i != j$）],
  [终止与最优性], [精确算术至多 $n$ 步#linebreak() $op("span"){p_0,dots,p_(k-1)} = cal(K)_k(A, r_0)$#linebreak() $x_k = argmin_(x in x_0 + cal(K)_k) ||x - x^*||_A$],
  [收敛界], [$||e_k||_A <= 2((sqrt(kappa)-1)/(sqrt(kappa)+1))^k ||e_0||_A$#linebreak() $O(sqrt(kappa) log(1/epsilon))$#linebreak() $l$ 个不同特征值至多 $l$ 步],
)

=== E 最小二乘、QR、SVD、伪逆

#table(
  columns: (1.05fr, 3.2fr),
  align: (left, left),
  stroke: 0.4pt + rgb("#C9D3E0"),
  fill: (_, y) => if y == 0 { rgb("#E8EEF6") },
  table.header([主题], [公式 / 条件]),
  [最小二乘], [$min 1/2||A x - b||_2^2$#linebreak() $nabla F = A^T(A x - b)$#linebreak() $nabla^2 F = A^T A >= 0$#linebreak() 正规方程 $A^T A x = A^T b$#linebreak() $r = b - A x perp op("range")(A)$],
  [解集], [$S = x_0 + ker A$#linebreak() 列满秩唯一#linebreak() 秩亏无穷多（维数 $n - op("rank")(A)$）#linebreak() 拟合向量 $A x = P_C b$ 与残差唯一],
  [满列秩], [$x = (A^T A)^(-1) A^T b$#linebreak() $kappa_2(A^T A) = kappa_2(A)^2$#linebreak() 用 QR 避免平方条件数],
  [Gram–Schmidt], [$q_k = (a_k - sum_(j<k)(a_k^T q_j) q_j)/(||dots||)$#linebreak() $R = Q^T A$ 上三角#linebreak() $A = Q R$（薄）#linebreak() 解 $R x = Q^T b$],
  [Householder], [$H = I - 2 v v^T/(v^T v)$，$H^T = H$，$H^2 = I$，保长度#linebreak() 稳定构造 $s = op("sgn")_+(a_1)$，$alpha = -s||a||_2$，$v = a - alpha e_1$ $=>$ $H a = alpha e_1$],
  [Householder QR], [$H_n dots H_1 A = mat(R; 0)$，$Q = H_1 dots H_n$#linebreak() $Q^T b = (c_1; c_2)$，解 $R x = c_1$，$min F = 1/2||c_2||^2$#linebreak() 运算量约 $2 m n^2 - 2/3 n^3$],
  [最小范数解], [$A^T A x_min = A^T b$ 且 $x_min in op("range")(A^T) = (ker A)^perp$#linebreak() 满行秩 $x_min = A^T(A A^T)^(-1)b$#linebreak() 转置 QR $A^T = Q_1 S$，$S^T y = b$，$x_min = Q_1 y$],
  [一般秩], [列主元 QR $A P = Q mat(R_(1 1), R_(1 2); 0, 0)$#linebreak() $B = [R_(1 1), R_(1 2)]$，$B^T = Z_1 T$#linebreak() $T^T y = c_1$，$x_min = P Z_1 y$],
  [SVD], [$A = U_r Sigma_r V_r^T = sum_(i=1)^r sigma_i u_i v_i^T$#linebreak() $sigma_i = sqrt(lambda_i(A^T A))$#linebreak() $v_i$ 单位特征向量#linebreak() $u_i = A v_i / sigma_i$],
  [SVD 性质], [$||A||_2 = sigma_1$，$||A||_F^2 = sum sigma_i^2$，$||A||_* = sum sigma_i$，$kappa_2 = sigma_1/sigma_r$#linebreak() $op("rank")(A) = r$#linebreak() $op("range")(A) = op("span"){u_1,dots,u_r}$#linebreak() $ker A = op("span"){v_(r+1),dots,v_n}$],
  [伪逆], [$A A^(dagger) A = A$，$A^(dagger) A A^(dagger) = A^(dagger)$，$(A A^(dagger))^T = A A^(dagger)$，$(A^(dagger) A)^T = A^(dagger) A$#linebreak() $A^(dagger) = V_r Sigma_r^(-1) U_r^T$#linebreak() $A^(dagger) b = x_min$],
  [投影], [$A A^(dagger) = P_(op("range")(A))$#linebreak() $A^(dagger) A = P_(op("range")(A^T))$#linebreak() $S = {A^(dagger)b + (I - A^(dagger)A)w}$#linebreak() $A x = b$ 相容 $<=> A A^(dagger) b = b$],
)

=== F 非线性方程

#table(
  columns: (1.05fr, 3.2fr),
  align: (left, left),
  stroke: 0.4pt + rgb("#C9D3E0"),
  fill: (_, y) => if y == 0 { rgb("#E8EEF6") },
  table.header([主题], [公式 / 条件]),
  [二分法], [$f(a)f(b)<0$#linebreak() 第 $k$ 次后区间长 $(b-a)/2^k$，$|x_k - x^*| <= (b-a)/2^(k+1)$#linebreak() 线性，常数 1/2],
  [不动点全局], [$g([a,b]) subset [a,b]$，$|g'(x)| <= L < 1$#linebreak() 唯一不动点#linebreak() $|x_k - x^*| <= L^k |x_0 - x^*|$],
  [局部收敛], [$|g'(x^*)| < 1$ 局部收敛#linebreak() $|g'(x^*)| > 1$ 局部排斥（未必整体发散）],
  [误差估计], [$|x_k - x^*| <= L/(1-L)|x_k - x_(k-1)|$#linebreak() $<= L^k/(1-L)|x_1 - x_0|$#linebreak() 停止阈值 $|x_k - x_(k-1)| < (1-L)/L epsilon$],
  [收敛阶], [$lim (|e_(k+1)|)/(|e_k|^p) = C$#linebreak() $g'(x^*) != 0$ $=>$ 1 阶（常数 $|g'|$）#linebreak() $g'=0, g'' != 0$ $=>$ 2 阶（常数 $|g''|/2$）#linebreak() 一般 $g^((p))(x^*) != 0$ 为 $p$ 阶（常数 $|g^((p))|/p!$）],
  [牛顿法], [$x_(k+1) = x_k - f(x_k)/f'(x_k)$#linebreak() 单根 $f'(x^*) != 0$ 局部二阶，$lim (|e_(k+1)|)/(|e_k|^2) = |f''(x^*)|/(2|f'(x^*)|)$],
  [牛顿全局], [$f(a)f(b)<0$，$f' != 0$，$f''$ 不变号，$f(x_0)f''(x_0) > 0$ $=>$ 单调收敛，至少二阶],
  [重根], [$f = (x-x^*)^m h$，$h(x^*) != 0$：普通牛顿线性，比值 $(m-1)/m = 1 - 1/m$#linebreak() 修正牛顿 $x_(k+1) = x_k - m f/f'$ 恢复二阶],
  [割线法], [$x_(k+1) = x_k - (f(x_k)(x_k - x_(k-1)))/(f(x_k) - f(x_(k-1)))$#linebreak() 阶 $phi = (1+sqrt(5))/2 approx 1.618$#linebreak() $e_(k+1) approx (f''/(2f')) e_k e_(k-1)$],
)

=== G 插值与数值积分

#table(
  columns: (1.05fr, 3.2fr),
  align: (left, left),
  stroke: 0.4pt + rgb("#C9D3E0"),
  fill: (_, y) => if y == 0 { rgb("#E8EEF6") },
  table.header([主题], [公式 / 条件]),
  [插值余项], [$R_n(x) = (f^((n+1))(xi))/((n+1)!) omega_(n+1)(x)$，$omega_(n+1)(x) = product_(i=0)^n (x - x_i)$],
  [Lagrange], [$l_i(x) = product_(j != i) (x - x_j)/(x_i - x_j)$，$L_n(x) = sum y_i l_i(x)$#linebreak() $l_i(x_j) = delta_(i j)$，$sum l_i = 1$],
  [差商], [$f[x_0,dots,x_k] = (f[x_1,dots,x_k] - f[x_0,dots,x_(k-1)])/(x_k - x_0)$#linebreak() 对称#linebreak() $= f^((k))(xi)/k!$#linebreak() $k$ 次多项式 $k$ 阶差商为常数],
  [Newton 插值], [$N_n(x) = f(x_0) + sum_(k=1)^n f[x_0,dots,x_k] product_(j=0)^(k-1)(x - x_j)$#linebreak() 增节点只加一项#linebreak() $N_n = L_n$],
  [Runge], [$f = 1/(1+x^2)$ 在 $[-5,5]$ 等距节点，$n -> infinity$ 端点附近振荡不收敛#linebreak() 高次插值不可靠],
  [分段线性], [$I_h(x) = y_i (x - x_(i+1))/(x_i - x_(i+1)) + y_(i+1)(x - x_i)/(x_(i+1) - x_i)$#linebreak() $|R| <= M_2 h^2/8$],
  [代数精度], [对 $1,x,dots,x^m$ 精确，对 $x^(m+1)$ 不精确#linebreak() 插值型 $A_k = integral_a^b l_k(x) dif x$#linebreak() 至少 $n$ 次#linebreak() $sum A_k = b-a$],
  [梯形], [$(b-a)/2 [f(a)+f(b)]$，精度 1，余项 $-(b-a)^3/12 f''(xi)$],
  [Simpson], [$(b-a)/6 [f(a)+4f((a+b)/2)+f(b)]$，精度 3，余项 $-(b-a)^5/2880 f^((4))(xi)$],
  [Cotes], [$(b-a)/90 [7f_0+32f_1+12f_2+32f_3+7f_4]$，精度 5，余项 $-8h^7/945 f^((6))(xi)$，$h=(b-a)/4$],
  [NC 性质], [$n$ 偶至少 $n+1$ 次，$n$ 奇至少 $n$ 次#linebreak() 系数全正才稳定#linebreak() $n>=8$ 负系数不稳定],
  [复化梯形], [$T_n = h[1/2 f(a) + sum_(i=1)^(n-1) f(x_i) + 1/2 f(b)]$，$h=(b-a)/n$#linebreak() 余项 $-(b-a)h^2/12 f''(eta)$#linebreak() $T_(2n) = 1/2 T_n + h/2 sum f(x_(i+1/2))$],
  [复化 Simpson], [$S_n = h/3[f(a) + 4 sum_("奇") f + 2 sum_("偶内") f + f(b)]$（$2n$ 个子区间，$h=(b-a)/(2n)$）#linebreak() 余项 $-(b-a)h^4/180 f^((4))(eta)$],
  [Romberg], [$S_n = (4T_(2n)-T_n)/3$#linebreak() $C_n = (16S_(2n)-S_n)/15$#linebreak() $R_n = (64C_(2n)-C_n)/63$#linebreak() 统一 $R_(k,j) = R_(k,j-1) + (R_(k,j-1)-R_(k-1,j-1))/(4^j-1)$],
)

=== H 优化

#table(
  columns: (1.05fr, 3.2fr),
  align: (left, left),
  stroke: 0.4pt + rgb("#C9D3E0"),
  fill: (_, y) => if y == 0 { rgb("#E8EEF6") },
  table.header([主题], [公式 / 条件]),
  [Q-收敛速度], [线性 $(||e_(k+1)||)/(||e_k||) <= a < 1$#linebreak() 超线性 $-> 0$#linebreak() 次线性 $-> 1$#linebreak() 二次 $(||e_(k+1)||)/(||e_k||^2) <= a$#linebreak() 例 $2^(-k)$ 线性、$2^(-2^k)$ 二次、$1/k$ 次线性],
  [凸集], [$theta x + (1-theta)y in C$（$theta in [0,1]$）#linebreak() 凸包 $op("conv") S$ 是最小凸集 = 一切含 $S$ 凸集的交#linebreak() 仿射集 $theta in RR$#linebreak() 凸锥对锥组合封闭],
  [重要凸集], [超平面 / 半空间 / 多面体 / 范数球 / 椭球 ${x | (x-x_c)^T P^(-1)(x-x_c)<=1}$ / 范数锥 ${(x,t)| ||x||<=t}$ / $S_+^n$],
  [保凸运算], [交、和、仿射像 / 原像、透视 $x/t$、分式线性 $(A x+b)/(c^T x+d)$],
  [分离定理], [$C, D$ 不交凸集 $=>$ 存在 $a != 0, b$ 使 $a^T x <= b <= a^T y$#linebreak() $C$ 闭 $D$ 紧可严格分离#linebreak() 边界点有支撑超平面],
  [凸函数], [$f(theta x + (1-theta)y) <= theta f(x)+(1-theta)f(y)$#linebreak() $op("epi") f$ 凸 $<=>$ $f$ 凸#linebreak() 限制在直线上凸],
  [一阶 / 二阶], [$f(y) >= f(x) + nabla f(x)^T(y-x)$#linebreak() $(nabla f(x)-nabla f(y))^T(x-y) >= 0$#linebreak() $nabla^2 f(x) >= 0$#linebreak() $nabla^2 f > 0$ $=>$ 严格凸],
  [强凸], [$f(y) >= f(x) + nabla f(x)^T(y-x) + m/2||y-x||^2$#linebreak() $nabla^2 f >= m I$#linebreak() 定义 1/2 仅对 2-范数等价#linebreak() 极小点唯一],
  [Jensen], [$f(sum theta_i x_i) <= sum theta_i f(x_i)$#linebreak() $f(E z) <= E f(z)$],
  [凸优化最优性], [$nabla f_0(x)^T(y-x) >= 0$（$forall y in X$）#linebreak() 无约束 $nabla f_0 = 0$#linebreak() 等式 $nabla f_0 + A^T nu = 0$#linebreak() 非负互补条件],
  [LP 标准形], [$min c^T x$ s.t. $A x = b, x >= 0$#linebreak() 松弛 $s = e - G x >= 0$#linebreak() $x = x^+ - x^-$#linebreak() 对偶 $max b^T y$ s.t. $A^T y <= c$（或 $max -b^T nu$ s.t. $A^T nu + c >= 0$）],
  [QP / QCQP], [$min 1/2 x^T P x + q^T x + r$ s.t. $G x <= h, A x = b$，$P >= 0$#linebreak() QCQP 约束二次凸#linebreak() $P_i > 0$ 时可行域为椭球交],
  [SOCP], [$min f^T x$ s.t. $||A_i x+b_i||_2 <= c_i^T x + d_i$，$F x = g$#linebreak() 二次锥 ${(x_1, bar(x)) | ||bar(x)||_2 <= x_1}$#linebreak() 旋转二次锥 $||bar(x)||^2 <= x_1 x_2$],
  [SDP], [$min c^T x$ s.t. $sum x_i A_i + B <= 0$，$G x = h$#linebreak() 标准形 $min chevron.l C, X chevron.r$ s.t. $chevron.l A_i, X chevron.r = b_i$，$X >= 0$#linebreak() 对偶 $max -b^T y$ s.t. $sum y_i A_i <= C$],
  [SDP 松弛], [令 $X = x x^T$，松弛 $X >= 0$（$tilde(X)_(n+1,n+1)=1$）#linebreak() 最大割 $min chevron.l C, X chevron.r$ s.t. $X_(i i)=1, X >= 0$#linebreak() $lambda_max(A(x)) <= t <=> t I - A(x) >= 0$],
  [对偶], [$L = f + sum lambda_i c_i + sum nu_i c_i$，$lambda >= 0$#linebreak() $g(lambda, nu) = inf_x L$#linebreak() 弱对偶 $g <= p^*$#linebreak() $g$ 凹#linebreak() LP 强对偶 / Slater 强对偶],
  [次梯度], [$h(y) >= h(x) + s^T(y-x)$#linebreak() $partial |x|(0) = [-1,1]$#linebreak() $0 in partial h(x)$ $<=>$ 全局极小],
  [KKT], [$0 in partial f + sum lambda_i partial c_i + A^T nu$#linebreak() 原始可行#linebreak() $lambda >= 0$#linebreak() $lambda_i c_i = 0$#linebreak() 凸 + Slater 下充要],
  [Armijo / 回溯], [$f(x_k + alpha d_k) <= f(x_k) + c_1 alpha nabla f(x_k)^T d_k$#linebreak() 不满足 $alpha <- gamma alpha$#linebreak() $alpha_k >= min{hat(alpha), gamma bar(alpha)_k}$，$bar(alpha)_k = (2(1-c_1)(-nabla f^T d))/(L||d||^2)$],
  [$L$-光滑], [$||nabla f(x)-nabla f(y)|| <= L||x-y||$#linebreak() $f(y) <= f(x) + nabla f(x)^T(y-x) + L/2||y-x||^2$#linebreak() $alpha <= 1/L$ 有 $f(x - alpha nabla f) <= f(x) - alpha/2 ||nabla f||^2$],
  [梯度下降速率], [凸：$f(x_k)-f^* <= (||x_0-x^*||^2)/(2 k alpha_min)$，$O(1/k)$#linebreak() $m$-强凸：$Delta_k <= (1-m alpha_min)^k Delta_0$，$O(kappa log(1/epsilon))$#linebreak() 非凸：$min ||nabla f||^2 = O(1/k)$],
  [LASSO 光滑化], [$l_delta(t) = cases(t^2/(2delta) & |t|<=delta, |t|-delta/2 & |t|>delta)$#linebreak() $0 <= f - f_delta <= mu n delta/2$#linebreak() $L = ||A^T A||_2 + mu/delta$#linebreak() 满列秩强凸 $m = lambda_min(A^T A)$#linebreak() $0 <= f(x_k) - f^* <= Delta_k + epsilon_delta$],
)

== 复习课习题全解（`review_习题_1116.pptx` / `数值部分复习（含参考答案）.pdf`）

#block(fill: rgb("#FBF6EC"), stroke: (left: 3pt + amber), inset: 0.9em, radius: (right: 3pt))[
  #set par(first-line-indent: 0em)
  #text(size: 9.2pt)[
    下表列出复习课全部计算题与位置#linebreak() 每题先给完整题干，再给关键步骤与答案，答案与 `习题答案.md` 一致（经有理数 / 符号计算校验）。
    题号后“（二）”为补充题。
    #linebreak()
    老师新发的 `数值部分复习（含参考答案）.pdf`（110 页）是同一套复习课件的完整版（理论 + 例题 + 练习 + 参考答案）：
    练习内容与原复习课逐题对应#linebreak() 新增的少量例题已补入第 1、3、5、6 章，见附录 9.5 对照表。
  ]
]

#table(
  columns: (0.65fr, 1.55fr, 1.25fr, 1.2fr),
  align: (center, left, left, left),
  inset: (x: 5pt, y: 3pt),
  stroke: 0.4pt + rgb("#C9D3E0"),
  fill: (_, y) => if y == 0 { rgb("#F0F4F9") },
  table.header([页], [题目], [考点], [答案摘要]),
  [p6], [Frobenius 范数], [$A, B$ 的 $||dot||_F$], [$5$#linebreak() $7$，$14$],
  [p9], [算子范数], [$||A||_1, ||A||_infinity, ||A||_2$], [$14, 11, 10$#linebreak() $x=e_2$],
  [p21], [Doolittle LU + 求解], [$A = L U$，$L y=b, U x=y$], [$x=(1,2,-1)^T$],
  [p24], [Cholesky + $L D L^T$], [按列算 $G$], [$G$ 见下#linebreak() $D = op("diag")(4,9,4)$],
  [p51], [迭代法收敛性], [Jacobi / GS 矩阵、谱半径], [(1) 都收敛，$rho_J=1/2, rho_(G S)=1/4$#linebreak() (2) 都不收敛],
  [p56], [共轭梯度], [两步手算 CG], [$x_2=(3/4,-1/4)^T$],
  [p59], [最小二乘], [正规方程、残差正交], [$x=(2,3)^T$，$r^T r = 6$],
  [p61], [Gram–Schmidt QR], [薄 QR $A = Q R$], [$Q, R$ 见下],
  [p63], [Householder], [$H x$，$H y$，保长度], [$H x=(-3,0,0)^T$#linebreak() $H y=(-2,0,1)^T$],
  [p64], [SVD 与伪逆], [紧致 SVD、$A^(dagger) b$], [$sigma_1=25$，$A^(dagger)b=(3/25,4/25)^T$],
  [p66], [二分法], [3 次二分、误差上界], [区间 $[5/4, 11/8]$，$|e| <= 1/16$],
  [p73], [不动点迭代], [全局收敛、$x_1,x_2$], [$x_1=7/8$，$x_2=497/512$],
  [p79], [牛顿法], [$x^2-9$，$x_0=4$], [$x_1=25/8$，$x_2=1201/400$],
  [p80], [算子范数（二）], [$A = mat(0,0;-3,4)$], [$||A||_1=4, ||A||_infinity=7, ||A||_2=5$],
  [p81], [列主元 LU（二）], [$P A = L U$，解方程], [$x=(1,1,1)^T$#linebreak() 见下],
  [p82], [Cholesky（二）], [SPD 判断、解方程], [$x=(1,-1)^T$],
  [p83], [CG（二）], [$x_0=(1,0,1)^T$，一步收敛], [$x_1=(6/5,1/5,1)^T$，$r_1=0$],
  [p84], [最小二乘（二）], [直线拟合 $y=a+c t$], [$a=1/2, c=3/2$，$r^T r=3/2$],
  [p85], [Householder QR（二）], [两步反射、$Q, R$], [$R$ 对角 $-5,-5,3$],
  [p86], [SVD（二）], [从 $A A^T$ 求 SVD / 伪逆], [$A^(dagger)b=(3/5,4/5,2)^T$],
  [p87], [牛顿（二）], [重根普通 / 修正牛顿], [普通 $x_1=2, x_2=3/2$#linebreak() 修正一步到 1],
)

#example("p6 矩阵范数练习")[
  #strong[题目：] 设
  $ A = mat(-1, 2; -2, 4), quad B = mat(2, -2, 3; 1, 1, 2; -1, 3, 4). $
  (1) 计算矩阵 $A$ 的 Frobenius 范数#linebreak() 
  (2) 分别计算矩阵 $B$ 和 $-2B$ 的 Frobenius 范数。
  #linebreak()
  #strong[解：] $||A||_F = sqrt(1 + 4 + 4 + 16) = sqrt(25) = 5$。
  $||B||_F = sqrt(4+4+9+1+1+4+1+9+16) = sqrt(49) = 7$#linebreak() $||-2 B||_F = 2 ||B||_F = 14$。
]

#example("p9 算子范数练习")[
  #strong[题目：] 设 $A = mat(3, -8; 4, 6)$。
  (1) 计算各列、各行的绝对值和，求 $||A||_1$ 和 $||A||_infinity$#linebreak() 
  (2) 计算 $A^T A$ 及其特征值，求谱范数 $||A||_2$#linebreak() 
  (3) 求一个单位向量 $x$，使 $||A x||_2 = ||A||_2$。
  #linebreak()
  #strong[解：] 列绝对值和为 $7, 14$，故 $||A||_1 = 14$#linebreak() 行绝对值和为 $11, 10$，故 $||A||_infinity = 11$。
  $A^T A = mat(25, 0; 0, 100)$，特征值 $25, 100$，$||A||_2 = sqrt(100) = 10$#linebreak() 
  取 $x = (0, 1)^T$，则 $||x||_2 = 1$，$A x = (-8, 6)^T$，$||A x||_2 = 10$，达到上界。
]

#example("p21 Doolittle LU 练习")[
  #strong[题目：] 设
  $ A = mat(2,-1,1; 4,1,4; -2,4,5), quad b = vec(-1, 2, 1). $
  (1) 用 Doolittle 法求 $A = L U$，要求 $L$ 的对角元均为 1#linebreak() 
  (2) 依次求解 $L y = b$ 和 $U x = y$，并计算 $A x$ 验算。
  #linebreak()
  #strong[解：] 消元乘子 $l_(21)=2$，$l_(31)=-1$，$l_(32)=1$，故
  $ L = mat(1,0,0; 2,1,0; -1,1,1), quad U = mat(2,-1,1; 0,3,2; 0,0,4). $
  $L y = b$：$y = (-1, 4, -4)^T$#linebreak() $U x = y$：$x = (1, 2, -1)^T$#linebreak() $A x = b$ 验算成立。
]

#example("p24 Cholesky 分解练习")[
  #strong[题目：] 设
  $ A = mat(4,2,-2; 2,10,5; -2,5,9). $
  (1) 按列计算 $A = G G^T$ 的下三角因子 $G$，要求对角元为正#linebreak() 
  (2) 由 $G$ 写出 $A = L D L^T$，其中 $L$ 为单位下三角矩阵、$D$ 为对角矩阵。
  #linebreak()
  #strong[解：] 逐列计算得 $g_(11)=2$，$g_(21)=1$，$g_(31)=-1$，$g_(22)=3$，$g_(32)=2$，$g_(33)=2$，故
  $ G = mat(2,0,0; 1,3,0; -1,2,2), quad G G^T = A. $
  将 $G$ 的各列除以对应对角元可得单位下三角因子
  $ L = mat(1,0,0; 1/2,1,0; -1/2,2/3,1), quad D = op("diag")(4,9,4), quad A = L D L^T. $
]

#example("p51 迭代法收敛性练习")[
  #strong[题目：] 设 $A = mat(4,2; 2,4)$，$b = (6,6)^T$。
  (1) 计算 Jacobi 和 Gauss–Seidel 迭代矩阵，分别计算谱半径，判断两种迭代是否对任意初值收敛#linebreak() 
  (2) 将系数矩阵换成 $B = mat(1,2; 2,1)$，右端项仍为 $b$，重新计算两种迭代矩阵及谱半径，判断是否对任意初值收敛。
  #linebreak()
  #strong[解：] 将 $A$ 分裂为 $D - L - U$（$L,U$ 分别为严格下、上三角部分），迭代矩阵为 $B_J = D^(-1)(L+U)$ 与 $B_(G S) = (D-L)^(-1) U$（与正文 $A=D+L+U$ 的记号只差整体符号，谱半径相同）。
  (1) 对 $A$：$B_J = mat(0,-1/2; -1/2,0)$，$rho(B_J) = 1/2 < 1$#linebreak() 
  $B_(G S) = mat(0,-1/2; 0,1/4)$，$rho(B_(G S)) = 1/4 < 1$。两者都对任意初值收敛，GS 更快。
  #linebreak()
  (2) 对 $B$：$B_J = mat(0,-2; -2,0)$，$rho = 2$#linebreak() $B_(G S) = mat(0,-2; 0,4)$，$rho = 4$#linebreak() 均不收敛。
]

#example("p56 共轭梯度法练习")[
  #strong[题目：] 设
  $ A = mat(3,1; 1,3), quad b = vec(2,0). $
  用共轭梯度法求解 $A x = b$，取 $x_0 = 0$，令 $r_0 = b - A x_0$，$p_0 = r_0$。
  (1) 第 1 步求步长 $alpha_0$，再求 $x_1, r_1, beta_0$ 和新方向 $p_1$#linebreak() 
  (2) 第 2 步求步长 $alpha_1$，再求 $x_2, r_2$，并用 $r_2$ 检查是否已得到精确解。
  #linebreak()
  #strong[解：] $r_0 = p_0 = (2,0)^T$。由 $alpha_k = (r_k^T r_k)/(p_k^T A p_k)$ 得
  $alpha_0 = 4/12 = 1/3$，$x_1 = (2/3, 0)^T$，$r_1 = (0, -2/3)^T$，
  $beta_0 = (r_1^T r_1)/(r_0^T r_0) = (4/9)/4 = 1/9$，$p_1 = r_1 + beta_0 p_0 = (2/9, -2/3)^T$#linebreak() 
  $A p_1 = (0, -16/9)^T$，故 $alpha_1 = (4/9)/(32/27) = 3/8$，$x_2 = (3/4, -1/4)^T$，$r_2 = 0$，且 $A x_2 = (2,0)^T = b$。
]

#example("p59 最小二乘练习")[
  #strong[题目：] 设
  $ A = mat(1,-1; 1,0; 1,1), quad b = vec(0,0,6). $
  (1) 计算 $A^T A$ 和 $A^T b$，解正规方程，得到最小二乘解 $hat(x)$#linebreak() 
  (2) 求残差 $r = b - A hat(x)$，计算 $A^T r$ 和残差平方和 $r^T r$。
  #linebreak()
  #strong[解：] $A^T A = mat(3,0; 0,2)$，$A^T b = (6,6)^T$，$hat(x) = (2,3)^T$#linebreak() 
  $r = b - A hat(x) = (1,-2,1)^T$，$A^T r = 0$，$r^T r = 6$。
]

#example("p61 Gram–Schmidt QR 练习")[
  #strong[题目：] 设
  $ A = mat(3,-1; 4,7; 0,12). $
  (1) 用 Gram–Schmidt 正交化求 $A$ 的薄 QR 分解 $A = Q R$，$Q$ 为 $3 times 2$，$R$ 为 $2 times 2$ 且对角元为正#linebreak() 
  (2) 计算 $Q^T Q$ 和 $Q R$，验证分解。
  #linebreak()
  #strong[解：] 设两列为 $a_1, a_2$。$||a_1||_2 = 5$，故 $q_1 = (3/5, 4/5, 0)^T$，$q_1^T a_2 = 5$#linebreak() 
  第二列去掉投影后 $w = a_2 - 5 q_1 = (-4, 3, 12)^T$，$||w||_2 = 13$，$q_2 = (-4/13, 3/13, 12/13)^T$。
  $ Q = mat(3/5, -4/13; 4/5, 3/13; 0, 12/13), quad R = mat(5,5; 0,13), quad Q^T Q = I_2, quad Q R = A. $
]

#example("p63 Householder 变换练习")[
  #strong[题目：] 设
  $ x = vec(1,2,2), quad y = vec(0,1,2). $
  (1) 计算 $||x||_2$，取 $v = x + ||x||_2 e_1$，其中 $e_1 = (1,0,0)^T$#linebreak() 
  (2) 求 $H = I - (2 v v^T)/(v^T v)$，计算 $H x$ 和 $H y$。
  #linebreak()
  #strong[解：] $||x||_2 = 3$，$e_1 = (1,0,0)^T$，$v = x + 3 e_1 = (4,2,2)^T$，$v^T v = 24$，
  $ H = I - (2 v v^T)/(v^T v) = mat(-1/3, -2/3, -2/3; -2/3, 2/3, -1/3; -2/3, -1/3, 2/3), quad H x = vec(-3,0,0). $
  对 $y = (0,1,2)^T$：$H y = (-2, 0, 1)^T$，$||H y||_2 = sqrt(5) = ||y||_2$，反射保长度。
]

#example("p64 SVD 与伪逆练习")[
  #strong[题目：] 设
  $ A = mat(9,12; 12,16; 0,0), quad b = vec(3,4,1). $
  (1) 计算 $A^T A$ 的特征值，求 $A$ 的非零奇异值及对应的左右单位奇异向量，写出紧致奇异值分解 $A = U_r Sigma_r V_r^T$#linebreak() 
  (2) 由分解求 Moore–Penrose 伪逆 $A^(dagger)$，计算最小范数最小二乘解 $A^(dagger) b$。
  #linebreak()
  #strong[解：] $A = mat(3; 4; 0) mat(3, 4)$，秩 1#linebreak() $A^T A = mat(225,300; 300,400)$，特征值 $625, 0$，
  故 $sigma_1 = 25$，$v_1 = (3/5, 4/5)^T$，$u_1 = (3/5, 4/5, 0)^T$。
  紧致 SVD：$A = mat(3/5; 4/5; 0) (25) mat(3/5, 4/5)$。
  $ A^(dagger) = mat(9/625, 12/625, 0; 12/625, 16/625, 0), quad A^(dagger) b = vec(3/25, 4/25). $
  残差 $(0,0,1)^T$ 与列空间正交，所得解在行空间内，故为最小范数最小二乘解。
]

#example("p66 二分法练习")[
  #strong[题目：] 设 $f(x) = x^3 - x - 1$，初始区间为 $[1, 2]$。
  (1) 做 3 次二分，逐次写出中点、函数值的符号和更新后的区间#linebreak() 
  (2) 取第 3 次更新后区间的中点作为近似根，给出绝对误差上界。
  #linebreak()
  #strong[解：] 第 1 次中点 $3/2$，$f(3/2) = 7/8 > 0$，区间更新为 $[1, 3/2]$#linebreak() 
  第 2 次中点 $5/4$，$f(5/4) = -19/64 < 0$，区间 $[5/4, 3/2]$#linebreak() 
  第 3 次中点 $11/8$，$f(11/8) = 115/512 > 0$，区间 $[5/4, 11/8]$。
  取最后区间中点 $21/16$，绝对误差上界为区间长度的一半 $(11/8 - 5/4)/2 = 1/16$。
]

#example("p73 不动点迭代练习")[
  #strong[题目：] 方程 $x^2 - 8x + 7 = 0$，取 $g(x) = (x^2 + 7)/8$。
  (1) 求 $g$ 在区间 $[0, 2]$ 上的值域和 $|g'(x)|$ 的最大值，判断迭代 $x_(k+1) = g(x_k)$ 对区间内任意初值是否收敛#linebreak() 
  (2) 取 $x_0 = 0$，计算 $x_1$ 和 $x_2$。
  #linebreak()
  #strong[解：] $g([0,2]) = [7/8, 11/8] subset [0,2]$，且 $g'(x) = x/4$，$max_(x in [0,2]) |g'(x)| = 1/2 < 1$，
  故区间内任意初值均收敛到唯一不动点 $x^* = 1$。
  $x_0 = 0 -> x_1 = 7/8 = 0.875 -> x_2 = ((7/8)^2 + 7)/8 = 497/512 approx 0.9707$。
]

#example("p79 牛顿法练习")[
  #strong[题目：] 设 $f(x) = x^2 - 9$，取 $x_0 = 4$。
  (1) 写出牛顿迭代式，计算 $x_1$ 和 $x_2$，保留分数#linebreak() 
  (2) 计算 $|f(x_1)|$ 和 $|f(x_2)|$。
  #linebreak()
  #strong[解：] $x_(k+1) = x_k - (x_k^2 - 9)/(2 x_k) = 1/2 (x_k + 9/x_k)$。
  $x_1 = 25/8$，$|f(x_1)| = 49/64$#linebreak() $x_2 = 1201/400$，$|f(x_2)| = 2401/160000$。
]

#example("p80 算子范数（二）")[
  #strong[题目：] 设
  $ A = mat(0,0; -3,4). $
  (1) 计算 $||A||_1$ 和 $||A||_infinity$#linebreak() 
  (2) 从算子范数的定义出发，用柯西–施瓦茨不等式求 $||A||_2$，并给出一个达到上界的单位向量。
  #linebreak()
  #strong[解：] 列绝对值和为 $3, 4$，行绝对值和为 $0, 7$，故 $||A||_1 = 4$，$||A||_infinity = 7$。
  对 $||x||_2 = 1$，$||A x||_2^2 = (-3 x_1 + 4 x_2)^2 <= (9 + 16)(x_1^2 + x_2^2) = 25$#linebreak() 
  取 $x = (-3/5, 4/5)^T$，则 $A x = (0, 5)^T$，达到上界，故 $||A||_2 = 5$。
]

#example("p81 列主元 LU（二）")[
  #strong[题目：] 设
  $ A = mat(0,2,1; 2,1,0; 1,3,2), quad b = vec(3,3,6). $
  (1) 每一步在当前列的未消元行中选绝对值最大的元素作主元，写出换行过程和分解 $P A = L U$，其中 $L$ 的对角元均为 1#linebreak() 
  (2) 用所得分解求解 $A x = b$，并代回原方程验算。
  #linebreak()
  #strong[解：] 第 1 步第一列选主元 $2$，交换第 1、2 行，消元乘子为 $0, 1/2$#linebreak() 
  第 2 步在剩余两行的第 2 列元素 $2, 5/2$ 中选 $5/2$，交换当前第 2、3 行（已记录的第一列乘子随行交换），消元乘子为 $4/5$。因此
  $ P = mat(0,1,0; 0,0,1; 1,0,0), quad L = mat(1,0,0; 1/2,1,0; 0,4/5,1), quad U = mat(2,1,0; 0,5/2,2; 0,0,-3/5). $
  解 $L y = P b$ 得 $y = (3, 9/2, -3/5)^T$，解 $U x = y$ 得 $x = (1,1,1)^T$，$A x = (3,3,6)^T = b$。
]

#example("p82 Cholesky 分解（二）")[
  #strong[题目：] 设
  $ A = mat(9,6; 6,8), quad b = vec(3,-2). $
  (1) 计算各阶顺序主子式，判断 $A$ 是否对称正定#linebreak() 
  (2) 求 $A = G G^T$ 的下三角因子 $G$，要求对角元为正#linebreak() 
  (3) 依次解 $G y = b$ 和 $G^T x = y$，并计算 $A x$ 验算。
  #linebreak()
  #strong[解：] $A$ 对称，顺序主子式为 $9 > 0$ 与 $9 times 8 - 6^2 = 36 > 0$，故 $A$ 对称正定。
  $G = mat(3,0; 2,2)$，验得 $G G^T = A$#linebreak() 
  前代得 $y = (1, -2)^T$，回代得 $x = (1, -1)^T$，且 $A x = (3, -2)^T = b$。
]

#example("p83 共轭梯度法（二）")[
  #strong[题目：] 设
  $ A = mat(4,1,0; 1,4,0; 0,0,3), quad b = vec(5,2,3), quad x_0 = vec(1,0,1). $
  (1) 计算初始残差 $r_0 = b - A x_0$，取 $p_0 = r_0$#linebreak() 
  (2) 计算步长 $alpha_0$，再求 $x_1$ 和 $r_1$#linebreak() 
  (3) 根据 $r_1$ 判断能否结束迭代，并计算 $A x_1$ 验算。
  #linebreak()
  #strong[解：] $A x_0 = (4,1,3)^T$，$r_0 = p_0 = (1,1,0)^T$，$A p_0 = (5,5,0)^T$#linebreak() 
  $alpha_0 = (r_0^T r_0)/(p_0^T A p_0) = 2/10 = 1/5$，$x_1 = (6/5, 1/5, 1)^T$，$r_1 = r_0 - alpha_0 A p_0 = 0$。
  一步终止，验得 $A x_1 = (5,2,3)^T = b$。
]

#example("p84 最小二乘（二）")[
  #strong[题目：] 给定三个数据点 $(0,1), (1,1), (2,4)$，用直线 $y = a + c t$ 拟合。
  (1) 写出设计矩阵 $A$ 和观测向量 $b$#linebreak() 
  (2) 计算 $A^T A$ 和 $A^T b$，解正规方程，求 $a$ 和 $c$#linebreak() 
  (3) 求残差向量和残差平方和，并验证残差与设计矩阵的两列正交。
  #linebreak()
  #strong[解：] $ A = mat(1,0; 1,1; 1,2)$，$b = (1,1,4)^T$，$A^T A = mat(3,3; 3,5)$，$A^T b = (6,9)^T$。
  正规方程两式相减得 $2c = 3$，$c = 3/2$，回代 $a = 1/2$，拟合直线 $y = 1/2 + (3/2) t$。
  $r = (1/2, -1, 1/2)^T$，验得 $A^T r = 0$，$r^T r = 3/2$。
]

#example("p85 Householder 变换与 QR 分解（二）")[
  #strong[题目：] 设
  $ A = mat(3,-3,-3; 4,1,-4; 0,4,5). $
  (1) 构造 $H_1$，使 $H_1 A$ 的第一列为 $(-5,0,0)^T$#linebreak() 
  (2) 构造只作用于最后两个坐标的 $H_2$，使 $H_2 H_1 A$ 为上三角矩阵，并使第二个对角元为 $-5$#linebreak() 
  (3) 写出 $Q = H_1 H_2$ 和 $R = H_2 H_1 A$，验证 $Q^T Q = I$ 及 $Q R = A$。
  #linebreak()
  #strong[解：] 第一列范数为 $5$，反射向量可取 $(8,4,0)^T$#linebreak() 记 $K = 1/5 mat(-3,-4; -4,3)$，则 $H_1 = op("diag")(K,1)$，
  $H_1 A = mat(-5,1,5; 0,3,0; 0,4,5)$。
  第二列剩余分量为 $(3,4)^T$，在最后两个坐标上用同一个反射，即 $H_2 = op("diag")(1,K)$，于是
  $ R = H_2 H_1 A = mat(-5,1,5; 0,-5,-4; 0,0,3), quad Q = H_1 H_2 = mat(-3/5,12/25,16/25; -4/5,-9/25,-12/25; 0,-4/5,3/5). $
  由 $K^T K = I_2$ 且 $K^2 = I_2$，得 $Q^T Q = I_3$ 和 $Q R = A$。
]

#example("p86 SVD 与伪逆（二）")[
  #strong[题目：] 设
  $ A = mat(3,4,0; 0,0,2), quad b = vec(5,4). $
  (1) 从 $A A^T$ 出发，求两个非零奇异值及对应的左右单位奇异向量，按奇异值从大到小写出紧致 SVD#linebreak() 
  (2) 由分解求 $A^(dagger)$，再求 $A x = b$ 的最小范数解并代回验证。
  #linebreak()
  #strong[解：] $A A^T = op("diag")(25,4)$，故 $sigma_1 = 5, sigma_2 = 2$，取 $U = I_2$#linebreak() 
  由 $v_i = (A^T u_i)/(sigma_i)$ 得 $V_r = mat(3/5,0; 4/5,0; 0,1)$，$A = U op("diag")(5,2) V_r^T$。
  $ A^(dagger) = mat(3/25,0; 4/25,0; 0,1/2), quad x = A^(dagger) b = (3/5, 4/5, 2)^T, quad A x = (5,4)^T = b. $
  $x$ 与零空间方向 $(-4,3,0)^T$ 正交，故其范数在所有解中最小。
]

#example("p87 牛顿法（二）")[
  #strong[题目：] 设 $f(x) = (x-1)^2$，取 $x_0 = 3$。
  (1) 写出普通牛顿迭代式，求 $x_1, x_2$ 及两步的绝对误差与前一步之比#linebreak() 
  (2) 利用根的重数为 2，将牛顿校正项乘以 2，由同一初值计算一步，并代回方程验算。
  #linebreak()
  #strong[解：] 当 $x_k != 1$ 时，普通迭代 $x_(k+1) = x_k - (x_k - 1)/2 = (x_k + 1)/2$。
  从 $x_0 = 3$ 得 $x_1 = 2, x_2 = 3/2$#linebreak() 绝对误差依次为 $2, 1, 1/2$，两次误差比均为 $1/2$。
  把校正项乘以重数 $2$，同一初值一步得到 $x_1 = 3 - 2 (4/4) = 1$，且 $f(1) = 0$。
]

== 作业题索引与代表题全解（`计算方法与优化作业_1218.pdf`，11 次）

#table(
  columns: (0.5fr, 1.35fr, 1.4fr, 1.4fr),
  align: (center, left, left, left),
  stroke: 0.4pt + rgb("#C9D3E0"),
  fill: (_, y) => if y == 0 { rgb("#F0F4F9") },
  table.header([次], [来源 / 题号], [考点], [本笔记位置]),
  [1], [Page 72 1–5], [范数验证、Cauchy–Schwarz 等号、$||A||_F$ 列分块、Frobenius 相容性、max 范数相容性], [第一章#linebreak() 附录代表题 1],
  [2], [Page 37 7,8,10,11#linebreak() Page 134 1–3], [Gauss 消元保对称 / 对角占优 / 正定 / Schur 补#linebreak() Jacobi vs GS 反例#linebreak() $rho=0$ 有限步终止#linebreak() 3 阶矩阵正定与迭代收敛], [第二、三章],
  [3], [补充题#linebreak() Page 158 5,6], [严格对角占优 + $0<omega<=1$ 时 SOR 收敛#linebreak() A-共轭向量线性无关#linebreak() GS = 逐坐标极小化], [第三、四章#linebreak() 附录代表题 2],
  [4], [Page 158 7,8,9], [Krylov 维数 $<=$ 不同特征值个数#linebreak() CG 至多 $l$ 步#linebreak() CG 的 2-范数误差界], [第四章],
  [5], [Page 97 2,3,4,5,10], [LS 全部解#linebreak() Householder 映射#linebreak() Givens 旋转#linebreak() 复 Givens 酉矩阵#linebreak() $A X A = A$, $(A X)^T = A X$], [第五章#linebreak() 附录代表题 3],
  [6], [两次 Householder QR], [3×3 矩阵 Householder QR 与验证], [第五章#linebreak() 附录代表题 4],
  [7], [迭代法收敛阶两题], [$x - ln x = 2$ 两种格式#linebreak() $2x^3 - x - 1 = 0$ 两种格式], [第六章],
  [8], [差商表 / 插值误差], [Newton 插值 $N_1,N_2,N_3$#linebreak() Taylor 与 Lagrange 误差对比], [第七章#linebreak() 附录代表题 5],
  [9], [凸包#linebreak() 凸函数二阶条件#linebreak() 强凸], [$op("conv") S$ 三性质#linebreak() log-sum-exp、几何平均、$p$-范数#linebreak() 一般范数下强凸定义等价性], [第八章#linebreak() 附录代表题 6],
  [10], [病态 LS / 新 Sigmoid / LP / 最优性 / top-k], [正则化抑制病态#linebreak() 非凸损失#linebreak() LP 转化与求解#linebreak() 等式 / 非负约束最优性#linebreak() top-$k$ 和等价], [第八章#linebreak() 附录代表题 7],
  [11], [习题 5.7 对偶四题], [$||x||_1$、$||A x-b||_1$、$||A x-b||_infinity$、球约束二次目标的对偶], [第八章],
)

#example("代表题 1（作业 1，Page 72 第 3、4 题）")[
  #strong[题目：] (3) 证明：如果 $A = [a_1, a_2, dots, a_n]$ 是按列分块的，那么
  $ ||A||_F^2 = ||a_1||_2^2 + ||a_2||_2^2 + dots + ||a_n||_2^2. $
  (4) 证明：$||A B||_F <= ||A||_2 ||B||_F$ 和 $||A B||_F <= ||A||_F ||B||_2$。
  #linebreak()
  #strong[解：] (3) 设 $A = [a_1, dots, a_n]$ 按列分块，则
  $ ||A||_F^2 = sum_(i=1)^m sum_(j=1)^n |a_(i j)|^2 = sum_(j=1)^n sum_(i=1)^m |a_(i j)|^2 = sum_(j=1)^n ||a_j||_2^2. $
  (4) 设 $B = [b_1, dots, b_p]$，则 $A B = [A b_1, dots, A b_p]$。由 (3) 与 $||A x||_2 <= ||A||_2 ||x||_2$：
  $ ||A B||_F^2 = sum_(j=1)^p ||A b_j||_2^2 <= sum_(j=1)^p ||A||_2^2 ||b_j||_2^2 = ||A||_2^2 ||B||_F^2, $
  故 $||A B||_F <= ||A||_2 ||B||_F$。再利用 $||C^T||_F = ||C||_F$、$||C^T||_2 = ||C||_2$：
  $ ||A B||_F = ||B^T A^T||_F <= ||B^T||_2 ||A^T||_F = ||B||_2 ||A||_F. $
]

#example("代表题 2（作业 3.1：严格对角占优且 0<ω≤1 时 SOR 收敛）")[
  #strong[题目：] 若矩阵 $A$ 严格对角占优，且 $0 < omega <= 1$，证明 SOR 迭代法收敛。
  #linebreak()
  #strong[解：] 设 $A = D + L + U$ 按行严格对角占优，$0 < omega <= 1$。设 $lambda$ 是 $B_omega$ 的特征值，$x != 0$ 为特征向量：
  $ lambda(D + omega L) x = [(1-omega)D - omega U] x. $
  取 $i$ 使 $|x_i| = max_j |x_j| =: M > 0$，写第 $i$ 个分量：
  $ |lambda| (|a_(i i)| - omega sum_(j<i) |a_(i j)|) M <= ((1-omega)|a_(i i)| + omega sum_(j>i) |a_(i j)|) M. $
  若 $|lambda| >= 1$，则左边 $>= (|a_(i i)| - omega sum_(j<i) |a_(i j)|) M$，与右边比较需要
  $ |a_(i i)| - omega sum_(j<i) |a_(i j)| > (1-omega)|a_(i i)| + omega sum_(j>i) |a_(i j)| $
  $ <==> omega(|a_(i i)| - sum_(j != i) |a_(i j)|) > 0, $
  由严格对角占优与 $omega > 0$ 成立#linebreak() 矛盾。故 $|lambda| < 1$，$rho(B_omega) < 1$，SOR 收敛。
]

#example("代表题 3（作业 5，Page 97 第 2 题）")[
  #strong[题目：] 设
  $ A = mat(1,3,1,1; 2,0,0,0; 1,0,0,0), quad b = vec(1,1,1). $
  求对应的最小二乘（LS）问题的全部解。
  #linebreak()
  #strong[解：] 设 $x = (x_1,x_2,x_3,x_4)^T$：
  $ ||A x - b||_2^2 = (x_1 + 3x_2 + x_3 + x_4 - 1)^2 + (2x_1 - 1)^2 + (x_1 - 1)^2. $
  后两项配方：
  $(2x_1 - 1)^2 + (x_1 - 1)^2 = 5x_1^2 - 6x_1 + 2 = 5(x_1 - 3/5)^2 + 1/5$。
  故最小残差平方为 $1/5$，最优解满足 $x_1 = 3/5$ 且 $x_1 + 3x_2 + x_3 + x_4 = 1$，即 $3x_2 + x_3 + x_4 = 2/5$。
  令 $x_2 = s, x_3 = t$，全部最小二乘解为
  $ x = (3/5, s, t, 2/5 - 3s - t)^T, quad s, t in RR. $
]

#example("代表题 4（作业 6：Householder QR）")[
  #strong[题目：] 设 $A = mat(1,-4,3; 2,2,1; 2,3,2)$，利用 Householder 变换完成 QR 分解，并验证结果。
  #linebreak()
  #strong[解：] 第一列 $x_1 = (1,2,2)^T$，$||x_1|| = 3$，取 $u_1 = 1/sqrt(3)(1,-1,-1)^T$（等价于 $v_1 = x_1 + 3 e_1 = (4,2,2)^T$ 归一化），
  $ H_1 = mat(1/3, 2/3, 2/3; 2/3, 1/3, -2/3; 2/3, -2/3, 1/3), quad H_1 A = mat(3,2,3; 0,-4,1; 0,-3,2). $
  再对 $( -4, -3)^T$ 取 $u_2 = 1/sqrt(10)(1,-3)^T$，嵌入得
  $ H_2 = mat(1,0,0; 0,4/5,3/5; 0,3/5,-4/5), quad R = H_2 H_1 A = mat(3,2,3; 0,-5,2; 0,0,-1). $
  $Q = H_1 H_2 = mat(1/3, 14/15, -2/15; 2/3, -2/15, 11/15; 2/3, -1/3, -2/3)$，且 $Q^T Q = I_3$，$Q R = A$。
]

#example("代表题 5（作业 8：差商与 Taylor / Lagrange 误差）")[
  #strong[题目：] (1) 已知 $f(x)$ 满足
  #table(
    columns: (1.1fr, 1fr, 1fr, 1fr, 1fr),
    align: center,
    stroke: 0.4pt + rgb("#C9D3E0"),
    [$x_i$], [$-2$], [$0$], [$1$], [$2$],
    [$f(x_i)$], [$17$], [$1$], [$2$], [$17$],
  )
  写出 $f(x)$ 的差商表，并求：(a) 节点 $x_0, x_1$ 的一次插值多项式#linebreak() (b) 节点 $x_0, x_1, x_2$ 的二次插值多项式#linebreak() (c) 全部四个节点的三次插值多项式。
  #linebreak()
  (2) 设 $f(x) = x^4$，求：(a) 在 $x = 0$ 处的三阶 Taylor 多项式，并计算其在 $[-1,1]$ 上的无穷范数误差#linebreak() (b) 任取 $f(x)$ 上的四个点，构造三次 Lagrange 插值多项式，并计算其在 $[-1,1]$ 上的无穷范数误差。
  #linebreak()
  #strong[解：] 见第七章例 8.1、例 8.2：差商表给出 $N_1 = 1 - 8x$，$N_2 = 3x^2 - 2x + 1$，$N_3 = x^3 + 4x^2 - 4x + 1$#linebreak() 
  $f = x^4$ 时 $T_3 = 0$，在 $[-1,1]$ 上误差 $1$#linebreak() 取节点 $-2,-1,1,2$ 得 $L_3 = 5x^2 - 4$，在 $[-1,1]$ 上误差 $4$。
]

#example("代表题 6（作业 9.2：log-sum-exp 凸、几何平均凹）")[
  #strong[题目：] 利用凸函数的二阶条件证明下列结论：
  (1) $f(x) = ln(sum_k e^(x_k))$ 是凸函数#linebreak() 
  (2) $f(x) = (product_k x_k)^(1/n)$，$x > 0$，是凹函数#linebreak() 
  (3) $f(x) = (sum_i x_i^p)^(1/p)$，$p in (0, 1)$，$x > 0$，是凹函数。
  #linebreak()
  #strong[解：] (1) $f(x) = ln(sum_k e^(x_k))$：令 $z_k = e^(x_k)$，$s = sum z_k$，
  $ v^T nabla^2 f(x) v = 1/s^2 [(sum_k z_k)(sum_k z_k v_k^2) - (sum_k z_k v_k)^2] >= 0 $
  由 Cauchy–Schwarz，故 $nabla^2 f >= 0$，$f$ 凸。
  #linebreak()
  (2) $f(x) = (product_k x_k)^(1/n)$，$x > 0$：$partial f / partial x_i = f/(n x_i)$，$partial^2 f / partial x_i partial x_j = f/(n^2 x_i x_j) - delta_(i j) f/(n x_i^2)$，
  $ v^T nabla^2 f v = f/n^2 [(sum_i v_i/x_i)^2 - n sum_i (v_i/x_i)^2] <= 0 $（Cauchy–Schwarz），故 $f$ 凹。
  #linebreak()
  (3) 令 $s = sum_i x_i^p$，$f = s^(1/p)$，$partial^2 f / partial x_i partial x_j = (1-p) s^(1/p - 2) x_i^(p-1) x_j^(p-1) + (p-1) s^(1/p - 1) delta_(i j) x_i^(p-2)$，
  $ v^T nabla^2 f v = (1-p) s^(1/p - 2)[(sum_i x_i^(p-1) v_i)^2 - s sum_i x_i^(p-2) v_i^2] <= 0 $（Cauchy–Schwarz），且 $1-p > 0$，故 $f$ 凹。
]

#example("代表题 7（作业 10.1：病态最小二乘与正则化）")[
  #strong[题目：] 给定正交矩阵
  $ U = mat(1,0,0; 0,1/2,-sqrt(3)/2; 0,sqrt(3)/2,1/2), quad A = U op("diag")(10^(-6), 2, 3) U^T, $
  分别计算 $b = (0,0,0)^T$ 和 $b = (10^(-4), 0, 0)^T$ 时模型
  $ min_x 1/2 ||A x - b||_2^2 quad "与" quad min_x 1/2 ||A x - b||_2^2 + mu ||x||_2^2, quad mu > 0 $
  的解，并分析结果。
  #linebreak()
  #strong[解：] 模型一 $min 1/2||A x - b||^2$ 的解 $x^* = A^(-1) b$#linebreak() 模型二 $min 1/2||A x - b||^2 + mu ||x||^2$ 的解 $x_mu^* = (A^T A + 2 mu I)^(-1) A^T b$。
  令 $D = op("diag")(10^(-6), 2, 3)$，则
  $ x^* = U D^(-1) U^T b, quad x_mu^* = U (D^2 + 2 mu I)^(-1) D U^T b. $
  当 $b = (0,0,0)^T$ 时，$x^* = x_mu^* = 0$#linebreak() 当 $b = (10^(-4), 0, 0)^T$ 时（$U^T b = b$）：
  $ x^* = (100, 0, 0)^T, quad x_mu^* = ((10^(-10))/(10^(-12) + 2 mu), 0, 0)^T. $
  例如 $mu = 10^(-6)$ 时 $x_mu^* approx (5 times 10^(-5), 0, 0)^T$。$kappa_2(A) = 3 times 10^6$，
  正则化后 $kappa_2(A^T A + 2 mu I) = (9 + 2 mu)/(10^(-12) + 2 mu) < 9 times 10^12 = kappa_2(A^T A)$，抑制小特征值方向的噪声放大。
]

== 优化部分补充习题全解（`review_优化部分_习题版.pptx` / `优化部分复习（含参考答案）.pdf`）

#block(fill: rgb("#F3F6FA"), stroke: (left: 3pt + navy), inset: 0.9em, radius: (right: 3pt))[
  #set par(first-line-indent: 0em)
  #text(size: 9.2pt)[
    老师新发的优化复习题共 20 题（配 `优化部分习题及参考答案.pdf`，ppt 页码 5–56）。
    下面先给索引，再逐题给完整题干、关键步骤与结论#linebreak() 题目中的“题面信号”与正文第 8 章各节一一对应。
    #linebreak()
    新发的 `优化部分复习（含参考答案）.pdf`（76 页）是完整复习课件（理论 + 例题 + 练习 + 参考答案），其中 20 题与本节逐题对应#linebreak() 
    课件新增的例题（投资组合、下确界、低秩补全、机器学习损失与正则化、严格凸与边界最优）已补入第 8 章，见附录 9.5 对照表。
  ]
]

#table(
  columns: (0.5fr, 1.45fr, 1.5fr, 1.5fr),
  align: (center, left, left, left),
  inset: (x: 5pt, y: 3pt),
  stroke: 0.4pt + rgb("#C9D3E0"),
  fill: (_, y) => if y == 0 { rgb("#F0F4F9") },
  table.header([页], [题目], [考点], [答案摘要]),
  [5], [收敛速度], [Q-线性 / 超线性 / 次线性 / 二次#linebreak() 复杂度], [$1/2, 0, 1$#linebreak() 二次#linebreak() $k=400$],
  [7], [稀疏优化], [$||x||_0, ||x||_1, ||x||_2$ 最小], [ $(2,0), (0,1)$#linebreak() $(0,1)$#linebreak() $(2/5,4/5)$],
  [13], [凸集与凸包], [线性不等式表示、凸组合、圆盘], [$x_1+2x_2 <= 2$#linebreak() 权重 $0,1/2,1/2$#linebreak() 单位圆非凸，闭圆盘凸],
  [15], [分离与支撑超平面], [两圆盘严格分离、支撑线], [$x_1 in [-1,1],[3,5]$#linebreak() $1<b<3$#linebreak() $x_1=1$],
  [18], [下水平集与 Jensen], [上方图、下水平集、反例], [$g=x^3$ 下水平集均凸但 $g$ 不凸#linebreak() $1<11/3$],
  [22], [二次函数的凸性], [梯度 / Hessian / 特征值], [$nabla^2 f = mat(2, 2a; 2a, 2)$#linebreak() $lambda = 2 plus.minus 2a$#linebreak() 凸 $<=> |a| <= 1$],
  [23], [二阶条件的应用], [$x^2/y$ 的 Hessian], [$v^T nabla^2 f v = 2(y u - x w)^2/y^3$#linebreak() $y>0$ 凸、不严格#linebreak() $y<0$ 凹],
  [25], [强凸函数], [一范数下两定义是否等价], [反例 $f=1/2||x||_1^2$#linebreak() 定义 1 成立、定义 2 不成立],
  [28], [凸优化标准形式], [约束化简、唯一最优解], [等价于 $x_1 <= 0, x_1+x_2=0$#linebreak() $(0,0)$，唯一],
  [31], [数据拟合与线性规划], [L1 / L∞ / L2 拟合常数], [$x=2$，值 5#linebreak() $x=7/2$，值 $5/2$#linebreak() $x=3$，值 14],
  [33], [切比雪夫中心], [最大内切圆 LP], [$r <= 1$#linebreak() 圆心 $(1,1)$，三边距离均为 1],
  [35], [分式线性规划], [Charnes–Cooper 变换], [$z in [1/4,1]$#linebreak() $x=3$，值 $11/4$#linebreak() 去掉 $x <= 3$ 无最小值],
  [39], [二次锥与半定规划], [$x^2 <= t$ 的两种等价形式], [$||(2x,t-1)||_2 <= t+1$#linebreak() $mat(t,x;x,1)>=0$#linebreak() $x=-2$ 时 $t=4$],
  [41], [半定规划松弛], [二元二次 / 秩松弛], [原最优 $-1$#linebreak() 松弛最优 $-3/2$，$M$ 特征值 $0,3/2,3/2$],
  [44], [驻点与二阶条件], [ $(x^2-4)^2$、幅值测量], [驻点 $0,plus.minus 2$#linebreak() $0$ 极大，$plus.minus 2$ 极小#linebreak() $x^4$ 时二阶判据失效],
  [45], [最小二乘与下降方向], [梯度、下降方向、Hessian], [$d=(1,0)$ 下降#linebreak() $x=(7/6,1/2)$#linebreak() $nabla^2 f=A^T A>0$ 唯一],
  [48], [线性规划对偶], [供应商采购、弱对偶], [$max 3y$ s.t. $y <= 1$#linebreak() $y^*=1$，值 3#linebreak() $(3,0)$ 达到下界],
  [51], [一范数正则化对偶], [LASSO 对偶、对偶下界], [$g(lambda)=3lambda - lambda^2/2$（$|lambda| <= 1$）#linebreak() $lambda^*=1$，值 $5/2$#linebreak() $x=2$ 最优],
  [54], [一维凸优化的 KKT], [投影到区间、互补松弛], [$x^*=1$，$lambda_1=0, lambda_2=2$#linebreak() 目标中心改为 1 时 $lambda_1=lambda_2=0$],
  [56], [仿射空间投影], [直线投影、加非负约束], [$x^*=(1,0)$，$nu=2$#linebreak() 距离 $2 sqrt(2)$#linebreak() 加约束后投影与乘子不变],
)

#note("新增题与正文对应")[
  + 收敛速度 → 第 8 章 8.1#linebreak() 稀疏优化 → 8.1 / 8.3（$||x||_0$、$||x||_1$、$||x||_2$ 的对比）#linebreak() 
  + 凸集与凸包、分离与支撑超平面 → 8.2#linebreak() 下水平集与 Jensen、二次函数凸性、二阶条件、强凸 → 8.2#linebreak() 
  + 凸优化标准形式、数据拟合 LP、切比雪夫中心、分式线性、二次锥与 SDP、SDP 松弛 → 8.3#linebreak() 
  + 驻点与二阶条件、最小二乘与下降方向 → 8.4 / 8.5#linebreak() LP 对偶、一范数正则化对偶、KKT、仿射空间投影 → 8.4。
]

#example("补充 1｜收敛速度（p5）")[
  #strong[题目：] 设 $e_k$ 为第 $k$ 步的误差，$k >= 1$。
  (1) 分别计算下列三组误差的比值 $e_(k+1) / e_k$，判断收敛速度：
  $ e_k = 2^(-k), quad e_k = 2^(-2^k), quad e_k = 1/k. $
  (2) 对第二组误差，计算 $e_(k+1) / e_k^2$，说明它是否二次收敛#linebreak() 
  (3) 若 $f(x_k) - f^* <= 2/sqrt(k)$，按此上界，要保证目标值误差不超过 $0.1$，至少应取多大的 $k$？
  #linebreak()
  #strong[解：] (1) 三组误差之比分别为
  $ (2^(-(k+1)))/(2^(-k)) = 1/2, quad (2^(-2^(k+1)))/(2^(-2^k)) = 2^(-2^k) -> 0, quad (1/(k+1))/(1/k) = k/(k+1) -> 1. $
  故依次为 Q-线性、Q-超线性和 Q-次线性收敛。
  #linebreak()
  (2) 第二组满足 $e_(k+1) = (2^(-2^k))^2 = e_k^2$，故 $e_(k+1)/e_k^2 = 1$，为 #strong[Q-二次收敛]。
  #linebreak()
  (3) 由 $2/sqrt(k) <= 0.1$ 得 $sqrt(k) >= 20$，即 $k >= 400$，按此上界至少取 $k = 400$。
]

#example("补充 2｜稀疏优化（p7）")[
  #strong[题目：] 设 $x = (x_1, x_2)^T$ 满足 $x_1 + 2 x_2 = 2$。
  (1) 求使 $||x||_0$ 最小的全部解#linebreak() 
  (2) 由 $2 <= |x_1| + 2|x_2| <= 2||x||_1$，求一范数最小的解#linebreak() 
  (3) 利用柯西不等式，求二范数最小的解#linebreak() 
  (4) 比较三种模型所得解的非零分量个数。
  #linebreak()
  #strong[解：] (1) 零向量不可行#linebreak() 取 $x_2 = 0$ 得 $(2,0)$，取 $x_1 = 0$ 得 $(0,1)$，均只有一个非零分量，
  故 $min ||x||_0 = 1$，全部最优解为 $(2,0)^T, (0,1)^T$。
  #linebreak()
  (2) 由 $2 = |x_1 + 2x_2| <= |x_1| + 2|x_2| = 2||x||_1 - |x_1| <= 2||x||_1$，得 $||x||_1 >= 1$。
  取等需 $x_1 = 0$，代入得 $x_2 = 1$，唯一最小解 $(0,1)^T$，最小值 1。
  #linebreak()
  (3) 由 Cauchy–Schwarz，$2 = (1,2)^T x <= sqrt(5) ||x||_2$，故 $||x||_2 >= 2/sqrt(5)$#linebreak() 
  取等时 $x = t(1,2)^T$，$5t = 2$，$t = 2/5$，最优解 $(2/5, 4/5)^T$，最小值 $2/sqrt(5)$。
  #linebreak()
  (4) 非零分量个数依次为 1、1、2：$||x||_0$ 与 $||x||_1$ 给出稀疏解，$||x||_2$ 解不稀疏。
]

#example("补充 3｜凸集与凸包（p13）")[
  #strong[题目：] 设 $S = {(0,0), (2,0), (0,1)}$。
  (1) 用线性不等式表示 $op("conv") S$，判断 $(1, 1/2)$ 是否在其中#linebreak() 
  (2) 把 $(1, 1/2)$ 写成这三个点的凸组合#linebreak() 
  (3) 判断 $C = {x in RR^2 | ||x||_2 = 1}$ 是否为凸集，并说明理由#linebreak() 
  (4) 若将上式中的等号改为小于等于号，结论如何变化？
  #linebreak()
  #strong[解：] (1) 点 $x$ 的权为 $1 - x_1/2 - x_2$，$x_1/2$，$x_2$。三者非负给出
  $ op("conv") S = {x | x_1 >= 0, x_2 >= 0, x_1 + 2 x_2 <= 2}. $
  点 $(1, 1/2)$ 满足 $1 + 2(1/2) = 2$，在斜边上，属于凸包。
  #linebreak()
  (2) $(1, 1/2) = 0*(0,0) + 1/2*(2,0) + 1/2*(0,1)$。
  #linebreak()
  (3) $C$ 不是凸集：$(1,0), (-1,0) in C$，但中点 $(0,0) in.not C$。
  #linebreak()
  (4) 改为 $||x||_2 <= 1$ 后是闭圆盘。任取 $u, v$ 与 $theta in [0,1]$，
  $ ||theta u + (1-theta)v||_2 <= theta||u||_2 + (1-theta)||v||_2 <= 1, $ 故闭圆盘为凸集。
]

#example("补充 4｜分离与支撑超平面（p15）")[
  #strong[题目：] 平面上给定两个闭圆盘
  $ C = {x | ||x||_2 <= 1}, quad D = {x | ||x - (4,0)^T||_2 <= 1}. $
  (1) 分别求 $C$ 和 $D$ 中第一坐标 $x_1$ 的取值范围#linebreak() 
  (2) 求出所有能严格分离两个圆盘的直线 $x_1 = b$#linebreak() 
  (3) 写出 $C$ 在边界点 $(1,0)^T$ 处的支撑直线。
  #linebreak()
  #strong[解：] (1) $C$：$-1 <= x_1 <= 1$#linebreak() $D$：$3 <= x_1 <= 5$（在 $x_2 = 0$ 时均可取到）。
  #linebreak()
  (2) 直线 $x_1 = b$ 严格分离需 $max_(x in C) x_1 < b < min_(x in D) x_1$，即 $1 < b < 3$。
  $b = 1$ 或 $3$ 时与圆盘相切，不是严格分离。
  #linebreak()
  (3) 对任意 $x in C$ 有 $x_1 <= 1$，在 $(1,0)^T$ 处取等，故支撑直线为 $x_1 = 1$。
]

#example("补充 5｜下水平集与 Jensen 不等式（p18）")[
  #strong[题目：] 设 $f(x) = x^2$，$g(x) = x^3$，定义域均为 $RR$。
  (1) 写出 $f$ 的上方图，分别求 $alpha = -1, 0, 4$ 时的下水平集#linebreak() 
  (2) 对任意实数 $alpha$，写出 $g$ 的下水平集，并判断它是否为凸集#linebreak() 
  (3) 取 $x = -2$ 和 $y = 0$，比较 $g$ 在中点处的函数值与两端函数值的平均数。能否由下水平集均为凸集推出函数凸？
  (4) 设随机变量 $X$ 以相同概率取 $-1, 1, 3$ 三个值，分别计算 $f(E[X])$ 和 $E[f(X)]$，验证 Jensen 不等式。
  #linebreak()
  #strong[解：] (1) $op("epi") f = {(x,t) | t >= x^2}$#linebreak() $f$ 的下水平集：$alpha = -1$ 时为 $emptyset$，$alpha = 0$ 时为 ${0}$，$alpha = 4$ 时为 $[-2, 2]$。
  #linebreak()
  (2) $g$ 严格递增，$x^3 <= alpha <=> x <= root(3, alpha)$，下水平集为 $(-infinity, root(3, alpha)]$，对任意 $alpha$ 都是凸集。
  #linebreak()
  (3) 取 $x = -2, y = 0$：中点为 $-1$，$g(-1) = -1$，而 $(g(-2)+g(0))/2 = (-8+0)/2 = -4$，有 $-1 > -4$，违反凸性不等式。
  故 #key[下水平集均为凸集不能推出函数凸]。
  #linebreak()
  (4) $E X = (-1+1+3)/3 = 1$，$f(E X) = 1$#linebreak() $E f(X) = (1+1+9)/3 = 11/3$，满足 $1 < 11/3$。
]

#example("补充 6｜二次函数的凸性（p22）")[
  #strong[题目：] 给定实数 $a$，设
  $ f(x_1, x_2) = x_1^2 + 2 a x_1 x_2 + x_2^2 - 2 x_1. $
  (1) 求 $f$ 的梯度和 Hessian#linebreak() 
  (2) 求 Hessian 的两个特征值，确定使 $f$ 为凸函数的 $a$ 的范围#linebreak() 
  (3) 取 $a = 1$，将 $f$ 限制在直线 $(x_1, x_2) = (t, -t)$ 上。写出所得的一元函数，判断原函数是否严格凸#linebreak() 
  (4) 取 $a = 2$，仍沿上述直线考察。用中点处的函数值与两端函数值的平均数比较，证明 $f$ 非凸。
  #linebreak()
  #strong[解：] (1) $nabla f(x) = (2x_1 + 2a x_2 - 2, 2a x_1 + 2x_2)^T$，$nabla^2 f = mat(2, 2a; 2a, 2)$。
  #linebreak()
  (2) 特征方程 $(2-lambda)^2 - 4a^2 = 0$，特征值 $lambda = 2 plus.minus 2a$。$H >= 0$ 当且仅当 $2 - 2|a| >= 0$，即 #hl[$-1 <= a <= 1$]#linebreak() 此时 $f$ 凸。
  #linebreak()
  (3) 限制在 $(t,-t)$ 上：$g(t) = f(t,-t) = 2(1-a)t^2 - 2t$。$a = 1$ 时 $g(t) = -2t$ 为线性函数，取等号（不严格）#linebreak() 故 $a = 1$ 时 $f$ 不严格凸（$H$ 有零特征值）。
  #linebreak()
  (4) $a = 2$ 时 $g(t) = -2t^2 - 2t$，$g(-1) = 0$，$g(1) = -4$，$g(0) = 0 > (0-4)/2 = -2$，违反凸性，故 $f$ 非凸。
]

#example("补充 7｜二阶条件的应用（p23）")[
  #strong[题目：] 在开半平面 $D = {(x,y) | y > 0}$ 上定义 $f(x,y) = x^2/y$。
  (1) 求 $f$ 的两个一阶偏导数及 Hessian#linebreak() 
  (2) 对任意方向 $v = (u,w)^T$，将二次型 $v^T nabla^2 f(x,y) v$ 写成一个完全平方项与正数的乘积，判断函数的凸性#linebreak() 
  (3) 取 $x = y = t$，其中 $t > 0$。求 $f(t,t)$ 并判断 $f$ 是否严格凸#linebreak() 
  (4) 若将定义域改为 $y < 0$，Hessian 的符号有何变化？
  #linebreak()
  #strong[解：] (1) $f_x = 2x/y$，$f_y = -x^2/y^2$，$f_(x x) = 2/y$，$f_(x y) = -2x/y^2$，$f_(y y) = 2x^2/y^3$，
  $ nabla^2 f(x,y) = 2/y^3 mat(y^2, -x y; -x y, x^2). $
  (2) 对 $v = (u,w)^T$：
  $ v^T nabla^2 f v = 2/y^3 (y^2 u^2 - 2 x y u w + x^2 w^2) = 2/y^3 (y u - x w)^2 >= 0 quad (y > 0), $
  故 $H >= 0$，$f$ 在 $y > 0$ 上凸。
  #linebreak()
  (3) $f(t,t) = t$，$f(2,2) = 2 = (f(1,1)+f(3,3))/2$，沿该直线取等号，故 $f$ 不严格凸（$H$ 有非零核方向）。
  #linebreak()
  (4) $y < 0$ 时 $y^3 < 0$，$v^T nabla^2 f v <= 0$，$H$ 半负定，$f$ 在 $y < 0$ 上为凹函数（取 $v = (x,y)^T$ 时二次型为 0）。
]

#example("补充 8｜强凸函数（p25）")[
  #strong[题目：] 将强凸函数两个定义中的二范数都换成一范数，二者仍等价吗？
  设 $x in RR^2$，取 $m = 1$，考虑函数 $f(x) = 1/2 ||x||_1^2$。
  (1) 判断 $g(x) = f(x) - 1/2 ||x||_1^2$ 是否为凸函数#linebreak() 
  (2) 取 $x = (1,0)^T$，$y = (0,1)^T$，计算 $f(x)$、$f(y)$、中点处的函数值及 $||x-y||_1$#linebreak() 
  (3) 取 $theta = 1/2$，判断不等式
  $ f((x+y)/2) <= (f(x)+f(y))/2 - 1/8 ||x-y||_1^2 $
  是否成立，并回答开头的问题。
  #linebreak()
  #strong[解：] (1) 取 $m = 1$：$g(x) = f(x) - 1/2 ||x||_1^2 = 0$ 为凸函数，故定义 1 成立。
  #linebreak()
  (2) $f(x) = f(y) = 1/2$#linebreak() 中点 $z = (1/2,1/2)^T$，$||z||_1 = 1$，$f(z) = 1/2$#linebreak() $||x - y||_1 = 2$。
  #linebreak()
  (3) 取 $theta = 1/2$，定义 2 的右端为
  $ (f(x)+f(y))/2 - m/8 ||x-y||_1^2 = 1/2 - m/8 * 4 = 1/2 - m/2 < 1/2 = f(z), $
  对任意 $m > 0$ 都不成立。故换用 1-范数后两个定义不等价（对由内积诱导的范数仍等价）。
]

#example("补充 9｜凸优化标准形式（p28）")[
  #strong[题目：] 考虑下列优化问题
  $ min_(x_1,x_2) x_1^2 + x_2^2 quad "s.t." quad x_1/(1+x_2^2) <= 0, quad (x_1+x_2)^2 = 0. $
  (1) 给出的等式约束是否为仿射等式？原式是否符合凸优化标准形式？
  (2) 分别化简两个约束，写出等价的凸优化问题#linebreak() 
  (3) 求全局最优解和最优值，并说明解是否唯一。
  #linebreak()
  #strong[解：] (1) 等式约束 $(x_1+x_2)^2 = 0$ 是二次等式，不是仿射等式#linebreak() 原式不符合凸优化标准形式（且 $f_1 = x_1/(1+x_2^2)$ 非凸）。
  #linebreak()
  (2) 因 $1 + x_2^2 > 0$，第一个约束等价于 $x_1 <= 0$#linebreak() 实数的平方为零等价于其本身为零，故 $(x_1+x_2)^2 = 0 <=> x_1 + x_2 = 0$。等价凸问题：
  $ min x_1^2 + x_2^2 quad "s.t." quad x_1 <= 0, quad x_1 + x_2 = 0. $
  #linebreak()
  (3) 代入 $x_2 = -x_1$，目标 $= 2x_1^2 >= 0$，当且仅当 $x_1 = 0$ 取等#linebreak() 唯一全局最优解 $(0,0)^T$，最优值 0（目标严格凸）。
]

#example("补充 10｜数据拟合与线性规划（p31）")[
  #strong[题目：] 用一个常数 $x$ 拟合三个观测值 $b_1 = 1, b_2 = 2, b_3 = 6$。
  (1) 以绝对误差之和为目标，写出线性规划，并求最优的 $x$#linebreak() 
  (2) 改用最大绝对误差，写出线性规划，并求最优的 $x$#linebreak() 
  (3) 若以误差平方和为目标，最优的 $x$ 又是多少？
  (4) 分别给出三种模型在各自最优点处的目标函数值。
  #linebreak()
  #strong[解：] (1) $L_1$：$min sum u_i$ s.t. $-u_i <= x - b_i <= u_i$（$u_i >= 0$）。最优 $x$ 是数据的中位数，$x = 2$#linebreak() 目标值 $|2-1| + 0 + |2-6| = 5$。
  #linebreak()
  (2) $L_infinity$：$min t$ s.t. $-t <= x - b_i <= t$，即 $b_i - t <= x <= b_i + t$。需 $6 - t <= 1 + t$，$t >= 5/2$#linebreak() 取 $x = 7/2$ 时三个误差均 $<= 5/2$。目标值 $5/2$。
  #linebreak()
  (3) $L_2$：$sum (x-b_i)^2 = 3x^2 - 18x + 41 = 3(x-3)^2 + 14$，故 $x = 3$，目标值 14。
  #linebreak()
  (4) 三种模型目标值依次为 5，$5/2$，14。
]

#example("补充 11｜切比雪夫中心（p33）")[
  #strong[题目：] 设三角形 $P$ 由下列三个半空间的交给出
  $ x_1 >= 0, quad x_2 >= 0, quad 3 x_1 + 4 x_2 <= 12. $
  (1) 以 $(u,v)$ 为圆心、$r$ 为半径，写出最大内切圆的线性规划#linebreak() 
  (2) 利用前两个约束，推导出半径 $r$ 的上界#linebreak() 
  (3) 给出达到上界的圆心，求该圆心到三条边所在直线的距离。
  #linebreak()
  #strong[解：] (1) 圆心 $(u,v)$ 到三边距离分别 $u$，$v$，$(12 - 3u - 4v)/5$（斜边法向量二范数为 5）#linebreak() 都 $>= r$ 得 LP
  $ max_(u,v,r) r quad "s.t." quad u >= r, quad v >= r, quad 3u + 4v + 5r <= 12, quad r >= 0. $
  (2) 由 $u >= r, v >= r$ 得 $12r <= 3u + 4v + 5r <= 12$，故 $r <= 1$。
  #linebreak()
  (3) 取 $u = v = r = 1$，满足约束#linebreak() 圆心 $(1,1)$ 到三条直线的距离依次为 $1, 1, (12-3-4)/5 = 1$，最大半径 $r^* = 1$。
]

#example("补充 12｜分式线性规划（p35）")[
  #strong[题目：] 考虑一元问题
  $ min_(0 <= x <= 3) (2x+5)/(x+1). $
  (1) 令 $z = 1/(x+1)$，$y = z x$，写出变换后的线性规划#linebreak() 
  (2) 利用 $y + z = 1$ 消去 $y$，求 $z$ 的范围与最优值#linebreak() 
  (3) 还原原问题的最优解，并代回目标函数验算#linebreak() 
  (4) 若去掉约束 $x <= 3$，原问题能否取得最小值？
  #linebreak()
  #strong[解：] (1) $z = 1/(x+1) > 0$，$y = z x$，则 $y + z = 1$，$0 <= x <= 3 <=> 0 <= y <= 3z$。LP：
  $ min 2y + 5z quad "s.t." quad y + z = 1, quad 0 <= y <= 3z, quad z >= 0. $
  (2) 代入 $y = 1 - z$：$0 <= 1 - z <= 3z$ 得 $1/4 <= z <= 1$#linebreak() 目标 $2 + 3z$ 递增，故 $z = 1/4$，$y = 3/4$，最优值 $11/4$。
  #linebreak()
  (3) $x = y/z = 3$，代回原式 $(2*3+5)/(3+1) = 11/4$。
  #linebreak()
  (4) 去掉 $x <= 3$ 后，$x >= 0$ 时 $(2x+5)/(x+1) = 2 + 3/(x+1) > 2$，且 $x -> +infinity$ 时趋于 2#linebreak() 下确界为 2，不能取到最小值。
]

#example("补充 13｜二次锥与半定规划（p39）")[
  #strong[题目：] 设 $x, t in RR$，考虑约束 $x^2 <= t$。
  (1) 证明该约束等价于 $||(2x, t-1)^T||_2 <= t + 1$#linebreak() 
  (2) 证明该约束还等价于矩阵 $mat(t,x; x,1)$ 半正定#linebreak() 
  (3) 取 $x = -2$，求最小可行的 $t$，并用两种形式分别验证。
  #linebreak()
  #strong[解：] (1) 若 $x^2 <= t$，则 $t >= 0$，$t + 1 > 0$，且
  $ (t+1)^2 - (4x^2 + (t-1)^2) = 4(t - x^2) >= 0, $ 故 $||(2x, t-1)^T||_2 <= t + 1$。反之两边平方即得 $x^2 <= t$。
  #linebreak()
  (2) 对任意 $u, v in RR$，$t u^2 + 2 x u v + v^2 = (v + x u)^2 + (t - x^2) u^2$。若 $t >= x^2$ 则恒非负，故 $mat(t,x;x,1) >= 0$#linebreak() 反之取 $u = 1, v = -x$ 得 $t - x^2 >= 0$。
  #linebreak()
  (3) $x = -2$ 时最小可行 $t = 4$。验证：$||(-4,3)^T||_2 = 5 = t + 1$#linebreak() $mat(4,-2;-2,1) = (-2,1)^T(-2,1) >= 0$。
]

#example("补充 14｜半定规划松弛（p41）")[
  #strong[题目：] 考虑两个变量 $x_1, x_2 in {-1, 1}$，求 $x_1 x_2 + x_1 + x_2$ 的最小值。
  (1) 枚举全部可行点，求出原问题的最小值#linebreak() 
  (2) 令 $X = x x^T$，将 $x_i^2 = 1$ 写成 $X_(i i) = 1$，去掉秩约束后得到
  $ min X_(1 2) + x_1 + x_2 quad "s.t." quad M = mat(1, X_(1 2), x_1; X_(1 2), 1, x_2; x_1, x_2, 1) >= 0. $
  取 $x_1 = x_2 = X_(1 2) = -1/2$，求 $M$ 的特征值，验证该点可行#linebreak() 
  (3) 取 $v = (1,1,1)^T$，由 $v^T M v >= 0$ 求出松弛目标的下界#linebreak() 
  (4) 求松弛问题的最优值，并与原问题的最优值比较。
  #linebreak()
  #strong[解：] (1) 枚举：$(1,1)$ 目标 3#linebreak() $(1,-1)$，$(-1,1)$，$(-1,-1)$ 目标均为 $-1$。原最优值 $-1$。
  #linebreak()
  (2) 取 $x_1 = x_2 = X_(1 2) = -1/2$：$M = 3/2 I - 1/2 bold(1) bold(1)^T$（$bold(1) = (1,1,1)^T$）。因为 $M bold(1) = 0$，且对 $w perp bold(1)$ 有 $M w = 3/2 w$，特征值为 $0, 3/2, 3/2$，半正定，可行。
  #linebreak()
  (3) 取 $v = (1,1,1)^T$，$0 <= v^T M v = 3 + 2(X_(1 2)+x_1+x_2)$，故目标 $>= -3/2$。
  #linebreak()
  (4) 上述可行点达到下界 $-3/2$，故松弛最优值为 $-3/2$，比原最优值 $-1$ 低 $1/2$（对偶间隙）#linebreak() 此时 $M$ 秩为 2，不满足秩 1，不能恢复原解。
]

#example("补充 15｜驻点与二阶条件（p44）")[
  #strong[题目：] 测量仪器只记录信号 $x$ 的幅值。已知测得的幅值为 $2$，将预测幅值的平方与观测幅值的平方相减，再把差值平方，得到
  $ f(x) = (x^2 - 4)^2, quad x in RR. $
  (1) 求 $f'(x)$ 和 $f''(x)$，列出全部驻点#linebreak() 
  (2) 用二阶条件判断每个驻点是局部极小点还是局部极大点#linebreak() 
  (3) 求出全部全局极小点，说明为什么有两个不同的解#linebreak() 
  (4) 若将测得的幅值改为 $0$，二阶条件还能判定极小点吗？
  #linebreak()
  #strong[解：] (1) $f'(x) = 4x(x^2-4)$，$f''(x) = 12x^2 - 16$#linebreak() 驻点 $0, plus.minus 2$。
  #linebreak()
  (2) $f''(0) = -16 < 0$，$x = 0$ 严格局部极大#linebreak() $f''(plus.minus 2) = 32 > 0$，$plus.minus 2$ 严格局部极小。
  #linebreak()
  (3) $f(x) >= 0$，等号当且仅当 $x^2 = 4$，故全局极小点为 $plus.minus 2$#linebreak() 测量幅值无法区分正负号。
  #linebreak()
  (4) 测得幅值改为 0 时 $f(x) = x^4$，$f'(0) = f''(0) = 0$，二阶条件无法判定#linebreak() 但 $x^4 >= 0$ 且仅在 0 取等，故 0 是唯一全局极小点。
]

#example("补充 16｜最小二乘与下降方向（p45）")[
  #strong[题目：] 用直线 $y = x_1 + x_2 t$ 拟合三个数据点 $(0,1), (1,2), (2,2)$。
  设 $x = (x_1, x_2)^T$，取残差平方和的一半作为目标函数 $f(x) = 1/2 ||A x - b||_2^2$。
  (1) 根据数据写出矩阵 $A$ 和向量 $b$#linebreak() 
  (2) 求梯度，判断 $d = (1,0)^T$ 是否为原点处的下降方向#linebreak() 
  (3) 令梯度为零，求拟合直线的截距和斜率#linebreak() 
  (4) 用 Hessian 说明最优解是否唯一。
  #linebreak()
  #strong[解：] (1) $A = mat(1,0; 1,1; 1,2)$，$b = (1,2,2)^T$#linebreak() $A^T A = mat(3,3; 3,5)$，$A^T b = (5,6)^T$。
  #linebreak()
  (2) $nabla f(x) = A^T(A x - b)$#linebreak() $nabla f(0) = -A^T b = (-5,-6)^T$，$nabla f(0)^T d = -5 < 0$（$d = (1,0)^T$），故 $d$ 是下降方向。
  #linebreak()
  (3) 令 $nabla f = 0$：$3x_1 + 3x_2 = 5$，$3x_1 + 5x_2 = 6$，相减得 $2x_2 = 1$，$x_2 = 1/2$，$x_1 = 7/6$#linebreak() 拟合直线 $y = 7/6 + t/2$。
  #linebreak()
  (4) $nabla^2 f = A^T A$，顺序主子式 $3 > 0$，$det = 15 - 9 = 6 > 0$，正定，目标严格凸，最优解唯一。
]

#example("补充 17｜线性规划对偶（p48）")[
  #strong[题目：] 某订单需要 $3$ 吨原料。两家供应商的单价分别为每吨 $1$ 万元和 $2$ 万元，采购量分别为 $x_1, x_2$ 吨。最低采购成本由下式给出
  $ min x_1 + 2x_2 quad "s.t." quad x_1 + x_2 = 3, quad x_1, x_2 >= 0. $
  (1) 写出对偶问题，说明对偶变量的符号是否受限#linebreak() 
  (2) 求对偶最优解和对偶最优值#linebreak() 
  (3) 找出一组采购量，使其成本等于对偶最优值#linebreak() 
  (4) 只用弱对偶性说明这组采购量最优。
  #linebreak()
  #strong[解：] (1) 对等式 $3 - x_1 - x_2 = 0$ 引入自由乘子 $y$：
  $ L = x_1 + 2x_2 + y(3 - x_1 - x_2) = 3y + (1-y)x_1 + (2-y)x_2. $
  在 $x_1, x_2 >= 0$ 上下确界有限需 $1 - y >= 0$ 且 $2 - y >= 0$，即 $y <= 1$#linebreak() 此时下确界为 $3y$。对偶问题 $max 3y$ s.t. $y <= 1$，$y <= 2$#linebreak() $y$ 自由（等式乘子）。
  #linebreak()
  (2) $3y$ 递增，$y^* = 1$，对偶最优值 3 万元。
  #linebreak()
  (3) 取 $(x_1,x_2) = (3,0)$，总量 3 吨，成本 3 万元。
  #linebreak()
  (4) 对任意原可行 $x >= 0$ 与 $y = 1$，由 $L = x_1 + 2x_2 >= 3y = 3$（等价弱对偶下界），故任意可行成本 $>= 3$#linebreak() $(3,0)$ 达到下界，最优。
]

#example("补充 18｜一范数正则化对偶（p51）")[
  #strong[题目：] 用一个实数 $x$ 拟合观测值 $3$，考虑一范数正则化问题
  $ min_(x in RR) 1/2 (x-3)^2 + |x|. $
  (1) 令 $r = x - 3$，对等式 $r - x + 3 = 0$ 引入乘子 $lambda$，写出拉格朗日函数#linebreak() 
  (2) 分别对 $r$ 和 $x$ 取下确界，求对偶函数及其有效定义域#linebreak() 
  (3) 求对偶最优解与最优值#linebreak() 
  (4) 利用对偶下界验证 $x = 2$ 是原问题的全局最优解。
  #linebreak()
  #strong[解：] (1) $L(x,r,lambda) = 1/2 r^2 + |x| + lambda(r - x + 3)$，$lambda in RR$。
  (2) 对 $r$ 配方：$1/2 r^2 + lambda r = 1/2(r + lambda)^2 - 1/2 lambda^2$，最小在 $r = -lambda$。
  对 $x$：$inf_x(|x| - lambda x) = 0$（$|lambda| <= 1$），否则 $-infinity$。故
  $ g(lambda) = cases(3 lambda - 1/2 lambda^2 & |lambda| <= 1, -infinity & |lambda| > 1), quad dom g = [-1,1]. $
  (3) 区间内 $g'(lambda) = 3 - lambda > 0$，故 $lambda^* = 1$，$g(1) = 3 - 1/2 = 5/2$。
  #linebreak()
  (4) $f(2) = 1/2(2-3)^2 + 2 = 5/2 = g(1)$，达到对偶下界，故 $x = 2$ 是全局最优解（强对偶）。
]

#example("补充 19｜一维凸优化的 KKT（p54）")[
  #strong[题目：] 把数 $3$ 投影到区间 $[0,1]$，即求区间中离它最近的数。
  $ min_x 1/2 (x-3)^2 quad "s.t." quad -x <= 0, quad x - 1 <= 0. $
  (1) 给出满足 Slater 条件的点#linebreak() 
  (2) 依次用 $lambda_1, lambda_2$ 表示两个不等式的乘子，写出 KKT 条件#linebreak() 
  (3) 分别考察 $x = 0$、$0 < x < 1$ 和 $x = 1$，求最优解和乘子#linebreak() 
  (4) 若把目标中的 $3$ 换成 $1$，重新求解。比较两次结果，约束取等时对应的乘子一定为正吗？
  #linebreak()
  #strong[解：] (1) Slater 条件：取 $bar(x) = 1/2$，$-bar(x) = bar(x) - 1 = -1/2 < 0$。
  #linebreak()
  (2) $L = 1/2(x-3)^2 - lambda_1 x + lambda_2(x - 1)$，KKT：
  $ x - 3 - lambda_1 + lambda_2 = 0, quad 0 <= x <= 1, quad lambda_1, lambda_2 >= 0, quad lambda_1(-x) = 0, quad lambda_2(x-1) = 0. $
  (3) 分情况：$x = 0$ 时 $lambda_2 = 0$，$lambda_1 = -3 < 0$ 不可行#linebreak() $0 < x < 1$ 时 $lambda_1 = lambda_2 = 0$，驻点给 $x = 3$ 不可行#linebreak() $x = 1$ 时 $lambda_1 = 0$，$lambda_2 = 2 >= 0$。故 $x^* = 1$，乘子 $(0,2)$。
  #linebreak()
  (4) 目标换成 $1/2(x-1)^2$：无约束最优就是 $x = 1$，可行#linebreak() $x^* = 1$，$lambda_1 = lambda_2 = 0$。可见 #key[约束取等（有效）时乘子不一定为正，可以为 0]。
]

#example("补充 20｜仿射空间投影（p56）")[
  #strong[题目：] 给定平面上的点 $y = (3,2)^T$ 和直线 $x_1 + x_2 = 1$，求直线上离 $y$ 最近的点 $x^*$。
  (1) 以距离平方的一半为目标函数，写出拉格朗日函数#linebreak() 
  (2) 列出驻点条件和等式约束，求出乘子和投影点#linebreak() 
  (3) 求点到直线的距离，并验证 $y - x^*$ 与直线方向垂直#linebreak() 
  (4) 若再加约束 $x_1 >= 0, x_2 >= 0$，投影点是否改变？求出两个非负约束对应的乘子。
  #linebreak()
  #strong[解：] (1) $L(x,nu) = 1/2[(x_1-3)^2 + (x_2-2)^2] + nu(x_1 + x_2 - 1)$。
  #linebreak()
  (2) 驻点：$x_1 - 3 + nu = 0$，$x_2 - 2 + nu = 0$，故 $x_1 = 3 - nu$，$x_2 = 2 - nu$。代入约束 $5 - 2nu = 1$，得 $nu^* = 2$，$x^* = (1,0)^T$。
  #linebreak()
  (3) $y - x^* = (2,2)^T$，距离 $||y - x^*||_2 = 2 sqrt(2)$#linebreak() 直线方向 $d = (1,-1)^T$，$(y-x^*)^T d = 2 - 2 = 0$，垂直。
  #linebreak()
  (4) 再加 $-x_1 <= 0, -x_2 <= 0$，乘子 $lambda_1, lambda_2 >= 0$：原投影点 $(1,0)^T$ 仍可行，故投影点不变。KKT 驻点：
  $ x_1 - 3 + nu - lambda_1 = 0, quad x_2 - 2 + nu - lambda_2 = 0, $ 代入 $x^* = (1,0), nu = 2$ 得 $lambda_1 = 0$，$lambda_2 = 0$。
]

== 新发复习 PDF 对照与补充例题（数值 / 优化，2026-12-20）

#block(fill: rgb("#F3F6FA"), stroke: (left: 3pt + navy), inset: 0.9em, radius: (right: 3pt))[
  #set par(first-line-indent: 0em)
  #text(size: 9.2pt)[
    新发两份《复习（含参考答案）》PDF 均为完整复习课件（理论 + 例题 + 练习 + 参考答案）：
    `数值部分复习（含参考答案）.pdf`（PDF 110 页，课件页码 1–87）与 `优化部分复习（含参考答案）.pdf`（PDF 76 页，课件页码 1–56）。
    两份课件的#strong[练习题]与本附录 9.2（数值，p6–p87）和 9.4（优化，p5–p56）逐题对应，不再重复#linebreak() 
    下面只列两份 PDF 中相对旧资料#strong[新增的例题 / 结论 / 修正]，以及它们在正文中的落点。
  ]
]

#table(
  columns: (0.75fr, 2.1fr, 1.35fr),
  align: (left, left, left),
  stroke: 0.4pt + rgb("#C9D3E0"),
  fill: (_, y) => if y == 0 { rgb("#F0F4F9") },
  table.header([来源页], [新增内容 / 修正], [本笔记位置]),
  [数值 p9], [任意相容矩阵范数可构造相容向量范数 $||x||_v = ||x a^T||_m$#linebreak() Frobenius 与 2-范数相容], [第 1 章“算子范数的性质”后],
  [数值 p48], [GS 例子矩阵第 3 行为 $(-1,-2,5)$#linebreak() $B_(G S)$ 第 3 行第 2 列精确值 $0.056$（课件印 $0.058$）#linebreak() 解 $x^*=(1,2,3)^T$], [第 3 章“写迭代矩阵与小例子”],
  [数值 p65], [练习 1：$A = mat(1,1,0; 0,1,1)$，$b=(1,1)^T$，全部最小二乘解与 $x_min=(1/3,2/3,1/3)^T$], [第 5 章最小范数解一节],
  [数值 p67], [练习 3：$C = mat(2,1; 1,2)$ 的 SVD 与单位圆像（椭圆 $5y_1^2 - 8y_1y_2 + 5y_2^2 = 9$，半轴 $3,1$，焦点 $plus.minus(2,2)$，面积 $3 pi$）], [第 5 章 SVD 一节],
  [优化 p2], [投资组合：收益约束下最小化方差，最优各投 $1/2$，方差 $0.0125$], [8.3 QP 定义后],
  [优化 p3], [下确界不取到：$f(x)=x$ 在 $(0,1]$ 上 $p^*=0$ 但无最优解], [8.1 一般形式后],
  [优化 p8], [低秩矩阵补全与核范数松弛#linebreak() $mat(4,2; 2,t)$ 最小秩 $t=1$], [8.2 建模注记后],
  [优化 p9], [机器学习损失与正则化：线性回归平方损失、逻辑回归 $log(1+e^(-b_i a_i^T x))$、$L_1$/$L_2$ 正则], [8.2 建模注记后],
  [优化 p34–35], [严格凸目标最优解至多一个#linebreak() 边界最优点梯度可非零（$min_(0<=x<=1)(x-3)^2$ 在 $x^*=1$）], [8.3 可微最优性条件后],
)

#note("对照结论")[
  + 数值复习 PDF 的 21 组练习（含“（二）”）全部在 9.2 有索引与关键步骤#linebreak() 优化复习 PDF 的 20 题全部在 9.4 有逐题全解。
  + 旧资料与新 PDF 的数值题题面一致#linebreak() 本附录页码沿用原复习 PPT 编号，新 PDF 中按标题检索即可。若时间紧，按 9.2 / 9.4 索引刷题即可，理论部分回各章正文。
  + 本轮同时修正了 `1/||A||` 等范数分式在 Typst 中被错误分式的排版问题（分母加括号）。
]

== 高频易错点总清单（考前 10 分钟）

#block(fill: rgb("#FBF0EE"), stroke: (left: 3pt + red), inset: 0.9em, radius: (right: 3pt))[
  #set par(first-line-indent: 0em)
  #text(size: 9.2pt)[
  #strong[A 误差 / 范数]
  + 有效数字位数从第一个非零数字起#linebreak() 末尾 0 要保留#linebreak() $n$ 位 $<=> |x-x^*| <= 0.5 times 10^(m-n)$。
  + 相对误差分母用真值 / 近似值分清#linebreak() 函数条件数 $|x f'/f|$。
  + $||A||_1$ 列和最大、$||A||_infinity$ 行和最大#linebreak() $||A||_2 = sqrt(lambda_max(A^T A))$#linebreak() $||A||_F^2 = sum sigma_i^2$。
  + 条件数依赖范数#linebreak() 谱条件数才是 $sigma_max/sigma_min$#linebreak() 行列式小不等于病态。
  #linebreak()
  #strong[B 直接法]
  + Doolittle：$L$ 单位下三角#linebreak() $u_(k j) = a_(k j) - sum_(s<k) l_(k s) u_(s j)$#linebreak() $l_(i k) = (a_(i k) - sum_(s<k) l_(i s) u_(s k))/u_(k k)$。
  + 列主元要换 $b$，且 $P A = L U$ 解 $L y = P b$#linebreak() $L$ 已算列不随换行改变。
  + Cholesky 只对 SPD，$g_(i i) > 0$#linebreak() $L D L^T$ 的 $D$ 是 $d_j$ 不是 $sqrt(d_j)$。
  + 追赶法 $U$ 单位上三角，最后 $x_n = y_n$，$gamma_n$ 不算。
  #linebreak()
  #strong[C 迭代法]
  + $rho(B) < 1$ 是充要条件（对任意初值）#linebreak() $||B|| < 1$ 只是充分。
  + 复特征值取模#linebreak() $B_J = -D^(-1)(L+U)$，$B_(G S) = -(D+L)^(-1) U$，$B_omega = (D+omega L)^(-1)[(1-omega)D - omega U]$。
  + SOR 收敛 $=> 0<omega<2$#linebreak() SPD + $0<omega<2$ $=>$ SOR 收敛（不是必要条件）。
  + Jacobi 与 GS 收敛性互不蕴含。
  #linebreak()
  #strong[D 梯度 / CG]
  + $r_k = b - A x_k$#linebreak() $nabla phi = -r_k$#linebreak() $alpha_k = (r_k^T r_k)/(p_k^T A p_k)$#linebreak() $beta_k = (r_(k+1)^T r_(k+1))/(r_k^T r_k)$。
  + $r_(k+1) = 0$ 立即停#linebreak() $A$ 必须 SPD#linebreak() 共轭是 $p_i^T A p_j = 0$，残差才是 $r_i^T r_j = 0$。
  + 最速下降 $O(kappa log(1/epsilon))$，CG $O(sqrt(kappa) log(1/epsilon))$。
  #linebreak()
  #strong[E 最小二乘 / QR / SVD / 伪逆]
  + 正规方程 $A^T r = 0$ 不是 $r = 0$#linebreak() $A^T A$ 可能奇异#linebreak() $kappa(A^T A) = kappa_2(A)^2$。
  + $Q^T b = (c_1; c_2)$，解 $R x = c_1$，最小残差 $||c_2||$#linebreak() $Q^T$ 作用顺序 $H_1, H_2, dots$。
  + Householder 选 $alpha = -op("sgn")_+(a_1)||a||$#linebreak() $Q = H_1 H_2 dots H_n$ 一般不对称。
  + 奇异值降序#linebreak() $u_i = A v_i / sigma_i$#linebreak() $A^(dagger) = V_r Sigma_r^(-1) U_r^T$#linebreak() 最小范数解 $x_min in op("range")(A^T)$。
  + 最小二乘解唯一 $<=>$ 列满秩，不是行满秩#linebreak() 伪逆不是逆。
  #linebreak()
  #strong[F 非线性方程]
  + 二分法误差 $(b-a)/2^(k+1)$#linebreak() 全局不动点必须同时验证自映射与压缩。
  + $|g'(x^*)| < 1$ 局部收敛#linebreak() $|g'(x^*)| > 1$ 局部排斥（未必整体发散）。
  + 收敛阶看 $g$ 在 $x^*$ 的导数：$g' != 0$ 一阶#linebreak() $g'=0, g'' != 0$ 二阶#linebreak() 一般第一个非零 $g^((p))$。
  + 重根：普通牛顿线性，比值 $(m-1)/m$#linebreak() 修正牛顿 $x - m f/f'$ 恢复二阶#linebreak() 割线法阶 1.618。
  #linebreak()
  #strong[G 插值 / 积分]
  + 余项 $(f^((n+1))(xi))/((n+1)!) omega_(n+1)(x)$#linebreak() 差商分母 $x_k - x_0$#linebreak() $N_n = L_n$。
  + 分段线性误差 $M_2 h^2/8$#linebreak() Runge 现象#linebreak() Hermite $C^1$、样条 $C^2$。
  + 梯形精度 1、Simpson 3、Cotes 5#linebreak() $n$ 偶 NC 至少 $n+1$ 次#linebreak() $n>=8$ 不稳定。
  + 复化梯形 $O(h^2)$，复化 Simpson $O(h^4)$#linebreak() Romberg 系数 $4^j - 1$。
  #linebreak()
  #strong[H 优化]
  + 凸集 $theta in [0,1]$#linebreak() 凸函数 $nabla^2 f >= 0$ 对所有 $x$#linebreak() 凹函数 $nabla^2 f <= 0$。
  + 强凸定义 1/2 仅对 2-范数等价#linebreak() 凸问题局部最优 = 全局#linebreak() 最优性条件 $nabla f(x)^T(y-x) >= 0$。
  + LP 对偶符号（$max -b^T nu$ s.t. $A^T nu + c >= 0$ 或 $max b^T y$ s.t. $A^T y <= c$）。
  + 弱对偶总成立#linebreak() 强对偶需条件（LP 可行 / Slater）#linebreak() KKT 在凸 + Slater 下充要#linebreak() 互补松弛 $lambda_i c_i = 0$。
  + SDP 松弛 $X = x x^T -> X >= 0$（加 $tilde(X)_(n+1,n+1)=1$）#linebreak() $"LP" subset "QP / QCQP" subset "SOCP" subset "SDP"$。
  + Armijo 只限制步长不太大#linebreak() $L$-光滑 $alpha <= 1/L$#linebreak() 凸 $O(1/k)$，强凸 $O(kappa log(1/epsilon))$#linebreak() $kappa = L/m$。
  ]
]

== 考前 30 分钟速记卡

#block(fill: rgb("#F3F6FA"), stroke: (left: 3pt + navy), inset: 1em, radius: (right: 3pt))[
  #set par(first-line-indent: 0em)
  #text(size: 9.8pt)[
  - #strong[拿到卷子先写]：$kappa(A) = ||A|| ||A^(-1)||$#linebreak() $P A = L U$#linebreak() $A = G G^T$#linebreak() $rho(B)<1$#linebreak() $p^T A p$#linebreak() $A^T A x = A^T b$#linebreak() $A^(dagger) = V_r Sigma_r^(-1) U_r^T$#linebreak() $(|e_(k+1)|)/(|e_k|^p)$#linebreak() $f^((n+1))(xi)/((n+1)!) omega_(n+1)$#linebreak() $nabla f(x)^T(y-x)>=0$#linebreak() KKT 四条件#linebreak() $f(x- alpha nabla f) <= f(x) - alpha/2 ||nabla f||^2$。
  #linebreak()
  - #strong[手算顺序]：LU 行→列交替#linebreak() Cholesky 列→列#linebreak() CG 五件套#linebreak() Householder 取活动列→$alpha$→$v$→$H$→更新#linebreak() GS 减投影#linebreak() SVD 先算 $A^T A$ 特征值开方再求 $v_i, u_i$#linebreak() 二分表中点符号#linebreak() 牛顿 $x - f/f'$。
  #linebreak()
  - #strong[证明套路]：范数 / 条件数 → Cauchy–Schwarz + 相容性#linebreak() 收敛性 → $e_k = B^k e_0$ 或压缩映射#linebreak() CG → 左乘 $p_j^T A$ / 归纳#linebreak() 最小二乘 → 展开平方 + 正交分解#linebreak() 凸性 → 二阶条件 / 定义 / 一阶下界#linebreak() 对偶 → $inf_x L$#linebreak() KKT → 弱对偶 + Slater。
  #linebreak()
  - #strong[交卷前检查]：$A x = b$ 验算#linebreak() $Q^T Q=I$#linebreak() $r^T A=0$#linebreak() $g(x^*)=x^*$#linebreak() 权重和 $= b-a$#linebreak() $f(x)$ 单调#linebreak() $P A = L U$#linebreak() 特征值 / 奇异值排序#linebreak() $x_min perp ker A$#linebreak() $lambda_i c_i = 0$。
  ]
]

== 12 天复习路线（按 12/14–12/24，可按实际调整）

#table(
  columns: (0.7fr, 2.0fr, 1.9fr),
  align: (center, left, left),
  stroke: 0.4pt + rgb("#C9D3E0"),
  fill: (_, y) => if y == 0 { rgb("#E8EEF6") },
  table.header([日期], [主任务], [配套 / 检查]),
  [12/14], [A 基础 + B 直接法：背范数 / 条件数 / LU / Cholesky], [review p3–24#linebreak() 做 p6/9/21/24/80/81/82],
  [12/15], [C 迭代法 + D 梯度法：推 $B_J, B_(G S), B_omega$ 与 CG 递推], [review p25–56#linebreak() 做 p51/56/83],
  [12/16], [E 最小二乘 / QR / SVD / 伪逆], [review p57–64#linebreak() 做 p59/61/63/64/84/85/86],
  [12/17], [F 非线性方程：收敛定理 + 收敛阶 + 重根牛顿], [review p65–79#linebreak() 做 p66/73/79/87#linebreak() 读 `收敛性定理证明.pdf`],
  [12/18], [A–F 第一轮复盘：闭卷做 review 全部习题], [遮住 `习题答案.md` 校对],
  [12/19], [G 插值与数值积分：余项 / 差商 / 代数精度 / NC / 复化 / Romberg], [重做第 7 章例题与 Romberg 表],
  [12/20], [H 优化①②：凸集、保凸、分离超平面、凸函数判定], [第 8 章 8.1–8.2#linebreak() 作业 9 精选],
  [12/21], [H 优化③④：LP/QP/QCQP/SOCP/SDP、对偶、KKT], [第 8 章 8.3–8.4#linebreak() 作业 10/11],
  [12/22], [H 优化⑤：梯度下降、Armijo、光滑强凸、LASSO], [第 8 章 8.5#linebreak() 推导 $O(1/k)$ 与 $O(kappa log(1/epsilon))$],
  [12/23], [全真模拟：限时 2h 做 `模拟考题` A/B 卷], [对照详解，错题回到对应章节],
  [12/24], [只过公式速查 + 易错清单 + 错题本，早睡], [附录“考前 30 分钟速记卡”],
)
