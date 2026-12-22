// 公共样式与组件
#let dom = math.op("dom")
#let epi = math.op("epi")
#let conv = math.op("conv")
#let affine = math.op("affine")
#let det = math.op("det")
#let diag = math.op("diag")
#let tr = math.op("tr")
#let rank = math.op("rank")
#let ker = math.op("ker")
#let range = math.op("range")
#let span = math.op("span")
#let sgn = math.op("sgn")
#let dist = math.op("dist")
#let argmin = math.op("argmin")
#let argmax = math.op("argmax")
#let lasso = math.op("LASSO")

// ---------- 颜色 ----------
#let navy = rgb("#1F3864")
#let blue = rgb("#2E5C8A")
#let purple = rgb("#5B3A8E")
#let green = rgb("#2F6B4F")
#let red = rgb("#A33A2E")
#let amber = rgb("#8A5A00")
#let teal = rgb("#1F6F6B")

// ---------- 提示框 ----------
#let defn(title, body) = block(
  width: 100%, breakable: true, above: 0.75em, below: 0.75em,
  stroke: (left: 3pt + blue), fill: rgb("#EDF3FA"),
  inset: (x: 0.9em, y: 0.6em), radius: (right: 3pt),
)[#text(fill: navy, weight: "bold", font: ("Microsoft YaHei", "SimHei"))[定义｜#title]#h(0.5em)#body]

#let thm(title, body) = block(
  width: 100%, breakable: true, above: 0.75em, below: 0.75em,
  stroke: (left: 3pt + purple), fill: rgb("#F4F0FA"),
  inset: (x: 0.9em, y: 0.6em), radius: (right: 3pt),
)[#text(fill: purple, weight: "bold", font: ("Microsoft YaHei", "SimHei"))[定理｜#title]#h(0.5em)#body]

#let proofidea(title, body, core: false) = block(
  width: 100%, breakable: true, above: 0.6em, below: 0.6em,
  stroke: (left: 2pt + rgb("#8E7BB5")), fill: rgb("#F8F5FC"),
  inset: (x: 0.85em, y: 0.5em), radius: (right: 3pt),
)[#text(fill: purple, weight: "bold", font: ("Microsoft YaHei", "SimHei"))[#if core [必证] else [理解]｜#title]#h(0.5em)#body]

#let example(title, body, question: none) = {
  let heading = [#text(fill: green, weight: "bold", font: ("Microsoft YaHei", "SimHei"))[例｜#title]#h(0.5em)]
  block(
  width: 100%, breakable: true, above: 0.75em, below: 0.75em,
  stroke: (left: 3pt + green), fill: rgb("#F0F7F2"),
  inset: (x: 0.9em, y: 0.6em), radius: (right: 3pt),
)[#if question == none { heading } else { block(breakable: false, below: 3pt)[#heading#question] }#body]
}

#let note(title, body) = block(
  width: 100%, breakable: true, above: 0.7em, below: 0.7em,
  stroke: (left: 3pt + amber), fill: rgb("#FBF6EC"),
  inset: (x: 0.9em, y: 0.55em), radius: (right: 3pt),
)[#text(fill: amber, weight: "bold", font: ("Microsoft YaHei", "SimHei"))[注｜#title]#h(0.5em)#body]

#let warn(title, body) = block(
  width: 100%, breakable: true, above: 0.7em, below: 0.7em,
  stroke: (left: 3pt + red), fill: rgb("#FBF0EE"),
  inset: (x: 0.9em, y: 0.55em), radius: (right: 3pt),
)[#text(fill: red, weight: "bold", font: ("Microsoft YaHei", "SimHei"))[易错｜#title]#h(0.5em)#body]

#let insight(title, body) = block(
  width: 100%, breakable: true, above: 0.7em, below: 0.7em,
  stroke: (left: 3pt + teal), fill: rgb("#EEF8F6"),
  inset: (x: 0.9em, y: 0.55em), radius: (right: 3pt),
)[#text(fill: teal, weight: "bold", font: ("Microsoft YaHei", "SimHei"))[理解｜#title]#h(0.5em)#body]

#let method(title, body) = block(
  width: 100%, breakable: true, above: 0.7em, below: 0.7em,
  stroke: (left: 3pt + navy), fill: rgb("#EDF3FA"),
  inset: (x: 0.9em, y: 0.55em), radius: (right: 3pt),
)[#text(fill: navy, weight: "bold", font: ("Microsoft YaHei", "SimHei"))[方法｜#title]#h(0.5em)#body]

#let algo(title, body) = block(
  width: 100%, breakable: true, above: 0.7em, below: 0.7em,
  stroke: (left: 3pt + rgb("#3A6EA5")), fill: rgb("#F2F7FB"),
  inset: (x: 0.9em, y: 0.55em), radius: (right: 3pt),
)[#text(fill: blue, weight: "bold", font: ("Microsoft YaHei", "SimHei"))[算法｜#title]#h(0.5em)#body]

#let extend(title, body) = block(
  width: 100%, breakable: true, above: 0.7em, below: 0.7em,
  stroke: (left: 3pt + purple), fill: rgb("#F6F1FB"),
  inset: (x: 0.9em, y: 0.55em), radius: (right: 3pt),
)[#text(fill: purple, weight: "bold", font: ("Microsoft YaHei", "SimHei"))[扩展｜#title]#h(0.5em)#body]

#let summary(title, body) = block(
  width: 100%, breakable: true, above: 0.8em, below: 0.8em,
  stroke: (top: 0.5pt + rgb("#C9D3E0"), bottom: 0.5pt + rgb("#C9D3E0")),
  fill: rgb("#F7F9FC"), inset: (x: 0.95em, y: 0.7em), radius: 3pt,
)[#text(fill: navy, weight: "bold", font: ("Microsoft YaHei", "SimHei"), size: 11pt)[章末总结｜#title]#h(0.5em)#body]

#let exam(title, body) = block(
  width: 100%, breakable: true, above: 0.7em, below: 0.7em,
  stroke: (2pt + red), fill: rgb("#FDF3F0"),
  inset: (x: 0.9em, y: 0.6em), radius: 3pt,
)[#text(fill: red, weight: "bold", font: ("Microsoft YaHei", "SimHei"))[重点｜#title]#h(0.5em)#body]

#let lvl(s) = box(
  fill: rgb("#FDE9D9"), inset: (x: 0.5em, y: 0.15em), radius: 2pt,
  text(size: 8.5pt, fill: red, weight: "bold")[#s],
)

#let tag(t) = box(
  fill: rgb("#FDE9D9"), inset: (x: 0.45em, y: 0.12em), radius: 2pt,
  text(size: 8.5pt, fill: red, weight: "bold")[#t],
)

#let keyeq(body) = block(
  width: 100%, above: 0.55em, below: 0.55em, inset: (x: 0.8em, y: 0.45em),
  fill: rgb("#F7F9FC"), stroke: (top: 0.4pt + rgb("#C9D3E0"), bottom: 0.4pt + rgb("#C9D3E0")),
)[#body]
#let hl(body) = highlight(fill: rgb("#FFE066"), extent: 2pt, body)
#let key(body) = text(fill: rgb("#C00000"), weight: "bold")[#body]
#let ul(body) = underline(stroke: 1pt + rgb("#C00000"), body)
