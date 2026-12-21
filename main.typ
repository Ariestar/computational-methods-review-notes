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
  margin: (x: 1.85cm, y: 2.05cm),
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
  leading: 0.69em,
  spacing: 0.87em,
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
#import "review.typ": jump, sheet
#set table(inset: (x: 5pt, y: 3.4pt))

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
#[
  #set par(leading: 0.54em, spacing: 0.58em)
  #set text(size: 10pt)
  #outline(title: [目 录], depth: 2, indent: auto)
]

#pagebreak(weak: true)
#text(size: 19pt, weight: "bold", fill: navy)[如何使用本笔记]
#set par(first-line-indent: 0pt, justify: false)
#v(6pt)
#strong[第一层 · 会选]　读章首与“先看”句，写出方法所需的条件。#linebreak()
#strong[第二层 · 会算]　盖住答案做章末第 1–4 题，算完用独立等式核对。#linebreak()
#strong[第三层 · 会证]　复述证明主干，再做第 5 题，解释条件改变后哪一步失效。
#sheet([15 分钟], [3 分钟扫下表，8 分钟逐章口答第一反应，4 分钟查易错清单 #jump("errors")],
[2 小时], [A–D 各 12 分钟，E 用 20 分钟，F、G 各 10 分钟，H 用 22 分钟，最后 10 分钟订正。每章先做自测再回看正文。],
[半天 · 4 小时], [90 分钟按下表复述证明并做变式，120 分钟限时做一套模拟卷，30 分钟按错因重算。],
[考前 30 分钟], [10 分钟看速记卡 #jump("short")，10 分钟默写错过的公式 #jump("formula")，10 分钟只查成立条件与符号。])
#text(size: 13pt, fill: navy, weight: "bold")[题型索引　蓝色页码可跳转]
#table(columns: (1.45fr, .8fr, .8fr, 3fr), stroke: 0.45pt + rgb("#D6E0ED"), inset: 5pt,
  table.header([板块], [章首], [速记], [《习题精讲》题号]),
  [A　误差与条件数], [#jump("beginA")], [#jump("endA")], [数值 p6、9、80，作业代表题 1],
  [B　直接法], [#jump("beginB")], [#jump("endB")], [数值 p21、24、81、82],
  [C　平稳迭代], [#jump("beginC")], [#jump("endC")], [数值 p51，作业代表题 2],
  [D　最速下降与 CG], [#jump("beginD")], [#jump("endD")], [数值 p56、83，作业第 3、4 次],
  [E　最小二乘], [#jump("beginE")], [#jump("endE")], [数值 p59、61、63、64、84–86，作业代表题 3、4],
  [F　非线性方程], [#jump("beginF")], [#jump("endF")], [数值 p66、73、79、87，作业第 7 次],
  [G　插值与求积], [#jump("beginG")], [#jump("endG")], [作业代表题 5，模拟卷中插值与积分题],
  [H　优化], [#jump("beginH")], [#jump("endH")], [优化 1–8 判定、9–14 建模、15–20 最优性，作业代表题 6、7],
)
#text(size: 9pt)[题号 p 指原数值复习 PPT 页码，不是新 PDF 页码。模拟卷第 1 题综合，第 2–5 题对应 A–D，第 6–7 题对应 E，第 8 题对应 F，第 9–10 题对应 G，第 11–12 题对应 H。]
#pagebreak()
#text(size: 18pt, fill: navy, weight: "bold")[考前 3 小时公式默写清单]
#v(6pt)
#sheet([0–45 分], [A–D：不看书写矩阵分裂、扰动界和 CG 五步。每个等号旁写出所用条件。], [45–90 分], [E–H：写 QR、伪逆、收敛阶、积分余项与 KKT。用下表第三列检查。], [90–150 分], [从最弱的三个板块各抽一道题，每题 20 分钟。只翻题干，不看索引答案。], [150–180 分], [按公式速查 #jump("formula") 订正，再闭卷重写错行。分别标出选法、符号、计算错误。])
#table(columns: (1.35fr, 1.6fr, 3fr), inset: 6pt, stroke: 0.45pt + rgb("#D6E0ED"), table.header([板块], [闭卷写出], [写完怎么查]),
  [A　误差与条件数], [列和、行和与谱范数], [谱范数不超过 Frobenius 范数。要证达到上界，给单位向量并乘回去],
  [B　直接法], [列主元 LU、平方根法], [先乘回 $L U=P A$，最后用原始行序算 $A x-b$。平方根法查 $G$ 对角全正],
  [C　平稳迭代], [Jacobi、GS、SOR], [将精确解代入不动点式。SOR 取 $omega=1$ 应退化为 GS],
  [D　最速下降与 CG], [两步 CG、精确步长], [检查 $r=b-A x$ 和 $r_(k+1)^T r_k=0$。CG 还要查 $p_(k+1)^T A p_k=0$],
  [E　最小二乘], [薄 QR、反射、紧致 SVD], [先查 $A^T(b-A x)=0$。要求最小范数时还要查 $x perp ker A$，单看残差不够],
  [F　非线性方程], [二分、迭代、修正牛顿], [二分记录保留区间两端符号。最终中点误差最多为新区间长度的一半],
  [G　插值与求积], [差商表、配权、复化], [插值逐点代回。积分权重和应为区间长。对称区间的奇次项可能自动通过],
  [H　优化], [Hessian、LP、对偶、KKT], [代回原约束，不要只验变换后的模型。检查乘子符号和目标值，说明用了什么充分条件],
)
#note("符号检查")[扰动 $delta A,delta b$ 与 Kronecker 符号 $delta_(i j)$ 用小写。直接法的顺序主子式 $Delta_k$ 与优化的函数值间隙 $Delta_k=f(x_k)-f^*$ 用大写。平稳迭代按 $A=D+L+U$ 保留原符号。]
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

#set par(first-line-indent: (amount: 2em, all: false), justify: true)
#include "ch1.typ"
#include "ch2.typ"
#include "ch3.typ"
#include "ch4.typ"
#include "ch5.typ"
#include "ch6.typ"
#include "ch7.typ"
#include "ch8.typ"
#include "appendix.typ"
