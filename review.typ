#import "template.typ": *

#let jump(id) = context {
  let dest = label(id)
  link(dest, text(fill: blue)[第 #counter(page).at(dest).first() 页])
}

#let sheet(..cells) = table(
  columns: (1fr, 4.7fr), inset: 6pt, stroke: 0.45pt + rgb("#D6E0ED"),
  fill: (x, y) => if x == 0 { rgb("#EDF3FA") }, ..cells.pos(),
)

#let start(id, question, chain, prerequisite, calc, proof, idea) = block(width: 100%, breakable: false)[
  #set par(first-line-indent: 0em, justify: false)
  #text(fill: navy, weight: "bold", size: 12pt)[#id · #question]
  #h(1fr) #jump("end" + id) 自测
  #v(4pt)
  #chain
  #v(3pt)
  #text(fill: blue)[前置]　#prerequisite
  #v(4pt)
  #grid(columns: (1fr, 1fr, 1fr), gutter: 6pt,
    ..(("必算", calc, green), ("必证", proof, purple), ("理解", idea, navy)).map(item => block(width: 100%, inset: 6pt, fill: rgb("#F4F7FB"), stroke: (top: 1pt + item.at(2)))[
      #text(fill: item.at(2), weight: "bold")[#item.first()] #linebreak() #item.at(1)
    ]))
]

#let recap(id, topic, ref, decision, steps, check, proof, trap, questions, answers) = block(width: 100%, breakable: false)[
  #set par(justify: false, first-line-indent: 0pt, leading: 0.7em)
  #text(size: 14pt, fill: navy, weight: "bold")[#id　#topic · 一页速记] #h(1fr) #jump("begin" + id) 回章首
  #sheet([题型索引], [《习题精讲》#ref], [第一反应], decision, [必算], steps, [验算], check, [必证], proof, [#text(fill: red)[易错]], trap)
  #v(5pt)
  #text(fill: green, weight: "bold")[闭卷自测　先写再核对，第 5 题换一个条件]
  #enum(spacing: 4pt, ..questions)
  #block(width: 100%, fill: rgb("#F4F7FB"), inset: 7pt)[
    #set text(size: 9.2pt)
    #text(fill: blue)[核对答案]　#answers
  ]
]
