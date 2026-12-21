#import "template.typ": *

= 附录

== 公式速查（按 A–H 分块） <formula>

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
  [Householder QR], [$H_n dots H_1 A = mat(R; 0)$，$Q = H_1 dots H_n$#linebreak() $Q^T b = vec(c_1,c_2)$，解 $R x = c_1$，$min F = 1/2||c_2||^2$#linebreak() 运算量约 $2 m n^2 - 2/3 n^3$],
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
  [NC 性质], [$n$ 偶至少 $n+1$ 次，$n$ 奇至少 $n$ 次#linebreak() 权重非负时绝对权重和为 $b-a$#linebreak() $n=8$ 已出现负权，$n=9$ 是例外],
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
  [强凸], [$f(y) >= f(x) + nabla f(x)^T(y-x) + m/2||y-x||^2$#linebreak() $nabla^2 f >= m I$#linebreak() 两定义对内积范数等价#linebreak() 极小点唯一],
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

== 高频易错点总清单（考前 10 分钟） <errors>

#table(columns: (0.65fr, 1.9fr, 3.7fr), inset: 6pt, stroke: 0.4pt + rgb("#CED9E6"),
  fill: (_, y) => if y == 0 { rgb("#EDF3FA") },
  table.header([板块], [先问自己], [纠错动作 · 公式见 9.1 同字母分块]),
  [A], [误差相对于谁？], [真值、近似值、扰动后的解不能混作分母。相对误差要求分母非零。有效位从首个非零数字开始，末尾零也计数。],
  [A], [列和还是行和？], [一范数先按列求绝对和，无穷范数按行。谱范数取最大奇异值，Frobenius 范数取全部奇异值的平方和再开方。],
  [B], [换行只动当前列？], [第 $k$ 步换活动行，同步换右端和 $L$ 前 $k-1$ 列对应乘子。检查 $P A=L U$，再解 $L y=P b$。],
  [B], [哪个因子对角为 1？], [Doolittle 是 $L$，Crout 是 $U$。平方根法 $G$ 对角取正，改写为 $L D L^T$ 时对角元要平方。追赶法按单位上三角形式从 $x_n=y_n$ 回代。],
  [C], [范数大于 1 就发散？], [不一定。求谱半径，复数取模。Jacobi 与 GS 不能互推。SOR 的必要区间在 SPD 下才可直接作为充要判据使用。],
  [D], [残差还是方向？], [$r=b-A x$ 是负梯度。CG 步长分母是 $p^T A p$，残差正交、方向共轭。若新残差为零，立即停。],
  [E], [残差必须为零？], [最小二乘只要求 $A^T r=0$。列满秩保证唯一，秩亏时再查最短解与核正交。列满秩时正规方程把谱条件数平方。],
  [E], [反射顺序写反了？], [按 $H_1,H_2$ 顺序作用得到 $Q^T=H_2 H_1$。反射各自对称，乘积未必对称。伪逆交换左右奇异向量，仅对非零奇异值取倒数。],
  [F], [二分误差多除一次 2？], [做完 $k$ 次更新后再取中点，界为 $(b-a)/2^(k+1)$。压缩定理还要自映。导数模等于 1 时不能直接判。],
  [F], [牛顿一定二阶？], [光滑单根附近至少二阶，重根通常为线性，误差比 $(m-1)/m$。已知重数再修正。割线法在通常非退化条件下约 1.618 阶。],
  [G], [节点数等于代数精度？], [逐次验矩。梯形、Simpson、五点 Cotes 精度依次为 1、3、5。复化步长减半时，光滑且主误差项非零时前两者误差约缩至原来的 $1/4,1/16$。],
  [H], [梯度零就够吗？], [一般驻点未必最优，边界最优梯度未必为零。先查凸性及可行性。强凸的两种写法对内积范数等价，不能任意换为一范数。],
  [H], [有效约束乘子必正？], [只可从正乘子推出约束取等。对偶给下界，原对偶可行且等值即可证最优。凸问题 KKT 充分，满足 Slater 时也必要。],
  [H], [松弛等于等价变换？], [提升矩阵半正定后去掉秩一条件，极小化只保证下界。Armijo 检验充分下降，回溯步长下界还依赖光滑性和首次接受。],
)

== 考前 30 分钟速记卡 <short>

#block(fill: rgb("#F3F6FA"), stroke: (left: 3pt + navy), inset: 1em, radius: (right: 3pt))[
  #set par(first-line-indent: 0em)
  #text(size: 9.8pt)[
  - #strong[闭卷默写]：$kappa(A) = ||A|| ||A^(-1)||$#linebreak() $P A = L U$#linebreak() $A = G G^T$#linebreak() $rho(B)<1$#linebreak() $p^T A p$#linebreak() $A^T A x = A^T b$#linebreak() $A^(dagger) = V_r Sigma_r^(-1) U_r^T$#linebreak() $(|e_(k+1)|)/(|e_k|^p)$#linebreak() $f^((n+1))(xi)/((n+1)!) omega_(n+1)$#linebreak() $nabla f(x)^T(y-x)>=0$#linebreak() KKT 四条件#linebreak() $f(x- alpha nabla f) <= f(x) - alpha/2 ||nabla f||^2$。
  #linebreak()
  - #strong[手算顺序]：Doolittle 行→列交替#linebreak() Cholesky 列→列#linebreak() CG 五件套#linebreak() Householder 取活动列→$alpha$→$v$→$H$→更新#linebreak() Gram–Schmidt 减投影#linebreak() SVD 先算 $A^T A$ 特征值开方再求 $v_i, u_i$#linebreak() 二分表中点符号#linebreak() 牛顿 $x - f/f'$。
  #linebreak()
  - #strong[证明套路]：范数 / 条件数 → Cauchy–Schwarz + 相容性#linebreak() 收敛性 → $e_k = B^k e_0$ 或压缩映射#linebreak() CG → 左乘 $p_j^T A$ / 归纳#linebreak() 最小二乘 → 展开平方 + 正交分解#linebreak() 凸性 → 二阶条件 / 定义 / 一阶下界#linebreak() 对偶 → $inf_x L$#linebreak() KKT 充分性 → 凸性 + 互补松弛。
  #linebreak()
  - #strong[交卷前检查]：$A x = b$ 验算#linebreak() $Q^T Q=I$#linebreak() $r^T A=0$#linebreak() $g(x^*)=x^*$#linebreak() 权重和 $= b-a$#linebreak() $f(x)$ 单调#linebreak() $P A = L U$#linebreak() 特征值 / 奇异值排序#linebreak() $x_min perp ker A$#linebreak() $lambda_i c_i = 0$。
  ]
]

== 11 天复习路线（按 12/14–12/24，可按实际调整）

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
  [12/23], [全真模拟：限时 2h 做 A 或 B 一卷], [对照详解，错题回到对应章节],
  [12/24], [只过公式速查 + 易错清单 + 错题本，早睡], [附录“考前 30 分钟速记卡”],
)
