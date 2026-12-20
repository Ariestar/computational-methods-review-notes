// ============================================================
//  计算方法与优化（2026 秋）期末复习笔记
//  编译：typst compile main.typ
// ============================================================

#set document(
  title: "计算方法与优化 期末复习笔记",
  author: "wolllf (https://github.com/Ariestar)",
  keywords: ("计算方法与优化", "数值分析", "最优化", "复习笔记", "Typst"),
)
#set page(
  paper: "a4",
  margin: (x: 2.05cm, y: 2.35cm),
  numbering: "1",
  header: context {
    set text(size: 8pt, fill: rgb("#7A8699"))
    grid(
      columns: (1fr, auto),
      align: (left, right),
      [计算方法与优化 · 期末复习笔记],
      [武汉大学 · 2026 秋],
    )
    v(-0.35em)
    line(length: 100%, stroke: 0.4pt + rgb("#C9D3E0"))
  },
  footer: context {
    set text(size: 8.5pt, fill: rgb("#7A8699"))
    align(center)[#counter(page).display()]
  },
)
#set text(font: ("Times New Roman", "SimSun"), size: 10.5pt, lang: "zh", region: "cn")
#set par(
  justify: true,
  leading: 0.78em,
  spacing: 1.02em,
  first-line-indent: (amount: 2em, all: false),
)
#set heading(numbering: (..n) => {
  let p = n.pos()
  if p.len() == 1 { none } else { numbering("1.1", ..p) }
})
#show heading.where(level: 1): it => {
  pagebreak(weak: true)
  block(above: 1.6em, below: 0.9em)[
    #line(length: 100%, stroke: 1.2pt + rgb("#1F3864"))
    #v(0.35em)
    #text(size: 19pt, weight: "bold", fill: rgb("#1F3864"), font: ("Microsoft YaHei", "SimHei"))[#it.body]
  ]
}
#show heading.where(level: 2): set text(size: 13pt, weight: "bold", fill: rgb("#1F3864"), font: ("Microsoft YaHei", "SimHei"))
#show heading.where(level: 3): set text(size: 11pt, weight: "bold", fill: rgb("#2E5C8A"), font: ("Microsoft YaHei", "SimHei"))
#show outline.entry.where(level: 1): set text(weight: "bold", fill: rgb("#1F3864"))

#import "template.typ": *

// ---------- 封面 ----------
#page(header: none, footer: none)[
  #v(2.0cm)
  #align(center)[
    #text(size: 13pt, fill: blue, font: ("Microsoft YaHei", "SimHei"))[武汉大学 · 计算方法与优化]
    #v(1.2em)
    #line(length: 70%, stroke: 1.5pt + navy)
    #v(1.1em)
    #text(size: 28pt, weight: "bold", fill: navy, font: ("Microsoft YaHei", "SimHei"))[期末复习笔记]
    #v(0.7em)
    #text(size: 14pt, fill: blue)[误差与范数 · 线性方程组 · 梯度法 · 最小二乘 / SVD]
    #v(0.35em)
    #text(size: 14pt, fill: blue)[非线性方程 · 插值与数值积分 · 凸优化与梯度下降]
    #v(1.1em)
    #line(length: 70%, stroke: 1.5pt + navy)
  ]
  #v(1.9cm)
  #align(center)[
    #block(
      width: 84%, fill: rgb("#F3F6FA"), stroke: 0.5pt + rgb("#C9D3E0"),
      inset: 1.2em, radius: 4pt,
    )[
      #set par(first-line-indent: 0em)
      #text(size: 10pt)[
        按 2026 秋季学期李绎楠老师课件、讲义、复习课习题（`review_习题_1116.pptx`）与
        作业答案（11 次作业，截至 12 月 18 日）整理。覆盖 A–H 八个板块的全部定义、定理、
        证明思路、算法步骤、典型例题与方法模板。章节编号按知识逻辑重排，与课件小节并非一一对应。
      ]
    ]
  ]
  #v(4.4cm)
  #align(center)[
    #text(size: 10.5pt, fill: rgb("#7A8699"))[2026 年 12 月]
    #v(0.4em)
    #text(size: 10pt, fill: rgb("#7A8699"))[整理：wolllf  ·  GitHub：#link("https://github.com/Ariestar")[github.com/Ariestar]]
  ]
]

// ---------- 目录 ----------
#pagebreak()
#outline(title: [目 录], depth: 2, indent: auto)

// ---------- 总览 ----------
#pagebreak()
#block(above: 1em, below: 1em)[
  #text(size: 20pt, weight: "bold", fill: navy, font: ("Microsoft YaHei", "SimHei"))[总览：八个板块一张图]
  #v(0.3em)
  #line(length: 100%, stroke: 1.2pt + navy)
]

#table(
  columns: (0.55fr, 1.25fr, 2.1fr, 1.65fr),
  align: (center, left, left, left),
  stroke: 0.5pt + rgb("#C9D3E0"),
  fill: (_, y) => if y == 0 { rgb("#E8EEF6") },
  table.header([块], [主题], [核心对象 / 工具], [典型题型]),
  [A], [基础], [误差、有效数字、浮点、向量 / 矩阵范数、条件数], [算子范数计算#linebreak() 扰动与条件数证明],
  [B], [直接法], [Gauss 消元、列主元、Doolittle / Crout、Cholesky、追赶法], [LU 分解并解方程#linebreak() Cholesky#linebreak() PA=LU],
  [C], [迭代法], [Jacobi / GS / SOR、迭代矩阵、谱半径、对角占优], [写迭代矩阵、算 $rho(B)$、判收敛],
  [D], [梯度法], [二次泛函、最速下降、A-共轭、CG、Krylov 子空间], [手算 CG 两步#linebreak() 证明收敛界],
  [E], [最小二乘 / QR / SVD], [正规方程、Householder、薄 QR、紧致 SVD、Moore–Penrose 伪逆], [求最小二乘解 / 伪逆#linebreak() Householder QR],
  [F], [非线性方程], [二分法、不动点迭代、收敛阶、牛顿法、重根、割线法], [判收敛与收敛阶#linebreak() 牛顿迭代#linebreak() 重根改进],
  [G], [插值与数值积分], [Lagrange / Newton 插值、差商、Runge 现象、代数精度、Newton–Cotes、复化、Romberg], [差商表与插值多项式#linebreak() 代数精度#linebreak() 误差阶],
  [H], [优化], [凸集 / 凸函数、凸优化、LP/QP/QCQP/SOCP/SDP、对偶与 KKT、梯度下降、LASSO], [凸性判定#linebreak() 模型转化#linebreak() 对偶 / KKT#linebreak() 梯度法收敛],
)

#method("三条主线（所有题都挂在上面）")[
  + #strong[误差与复杂度主线]：先问“误差从哪来、放大了多少”（条件数 / 稳定性），
    再问“要算多少次”（$O(n^3)$、$O(kappa log(1/epsilon))$、$O(sqrt(kappa) log(1/epsilon))$）。
  + #strong[等价变形主线]：$A x = b <-> min 1/2 x^T A x - b^T x <-> min 1/2 ||A x - b||^2$#linebreak() 
    $A = L U = Q R = U Sigma V^T$#linebreak() 优化中的松弛、变量替换、对偶，都是把不认识的问题化成熟知的形式。
  + #strong[收敛性主线]：离散算法都写成 $x_(k+1) = B x_k + f$ 或 $x_(k+1) = x_k + alpha_k p_k$#linebreak() 
    判收敛看 $rho(B) < 1$、$|g'(x^*)| < 1$、$0 < omega < 2$、步长与光滑性#linebreak() 判速度看 $rho$、收敛阶 $p$、$kappa$。
]

#exam("重点分级说明")[
  #lvl("★★★") #strong[必考 / 高频]：范数与算子范数、条件数、LU 与列主元、Cholesky、Jacobi/GS/SOR 收敛判别、
  CG 递推与两步手算、正规方程与最小二乘、Householder / Gram–Schmidt QR、SVD 与伪逆、二分 / 不动点 / 牛顿、
  差商与 Lagrange / Newton 插值、代数精度与 Newton–Cotes / 复化 / Romberg、凸集与凸函数判定、LP / SOCP / SDP 转化、KKT、梯度下降收敛。
  #linebreak()
  #lvl("★★") #strong[常考]：误差传播与有效数字、浮点模型、追赶法、退化 / 不可约对角占优、收敛阶与误差估计、
  最小范数解、列主元 QR、重根牛顿、分段线性误差、Runge 现象、强凸、对偶函数、Slater、LASSO 光滑化、Armijo / 回溯。
  #linebreak()
  #lvl("★") #strong[理解 / 证明细节]：QR 运算量、Householder 稳定构造的推导、CG 多项式刻画、对偶强对偶证明、投影公式、Wolfe / Zoutendijk、BB 步长、LLM/Lean 形式化。
]

#note("标注约定")[
  #hl[黄色高亮]：必背结论 / 关键句#linebreak() #key[红色加粗]：易错点 / 成立条件#linebreak() #lvl("★★★")：必考，★★：常考，★：理解即可。
]

#method("做题五步")[
  + #strong[识别题型]：这是计算题、证明题还是建模 / 转化题？属于 A–H 哪一块？
  + #strong[写清前提]：$A$ 是否对称正定？是否列满秩？初值区间？凸不凸？正则化参数范围？
  + #strong[套模板]：每章“方法”框给出“识别信号 → 步骤 → 检查”。
  + #strong[手算检查]：$A x = b$ 回代验算#linebreak() $Q^T Q = I$#linebreak() $r^T A = 0$#linebreak() $g(x^*) = x^*$#linebreak() $f(x_k)$ 单调#linebreak() 权重和 $= b-a$。
  + #strong[表述]：证明题先写“要证什么 / 反设什么”，计算题保留关键中间量，避免跳步。
]

#table(
  columns: (1fr, 1fr),
  align: (left, left),
  stroke: 0.5pt + rgb("#C9D3E0"),
  fill: (_, y) => if y == 0 { rgb("#E8EEF6") },
  table.header([课程信息], [复习资料优先级]),
  [任课：李绎楠#linebreak() 总评 = 期末 60% + 平时 40%#linebreak() 期末：12/25 3–5 节],
  [1. 复习课习题 `review_习题_1116.pptx`（题型最接近期末，含（二）补充题）],
  [教材主线：数值线性代数 → 数值逼近 → 优化理论与算法],
  [2. 作业答案 `计算方法与优化作业_1218.pdf`（11 次作业，含优化作业）],
  [本笔记：A–H 全知识点 + 方法套路 + 模拟题 A/B 卷],
  [3. 各章讲义：CG、最小二乘、非线性收敛性、优化五讲],
)

#include "ch1.typ"
#include "ch2.typ"
#include "ch3.typ"
#include "ch4.typ"
#include "ch5.typ"
#include "ch6.typ"
#include "ch7.typ"
#include "ch8.typ"
#include "appendix.typ"
