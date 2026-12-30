#import "@preview/theorion:0.6.0": *
#import cosmos.fancy: *
#import "utils/utils.typ": note-cover
#show: show-theorion

#set heading(numbering: "1.1")
#show regex("\\p{Han}+"): it => text(font: "LXGW WenKai Mono", it)
#show link: set text(fill: blue)
#set text(lang: "zh")

// #set par(first-line-indent: 1em, justify: true) // 自然段空格
#show math.equation.where(block: true): eq => block(
    width: 100%,
    align(center, eq),
)

#set-qed-symbol[#math.qed]

// 笔记内容
//// 封面
#note-cover(
    title: "测度概率论笔记",
    subtitle: "Note to 《Measure-Theoretic Probability With Applications to Statistics, Finance, and Engineering》by Kenneth Shum",
    author: "zdWang04",
    date: [2026年12月30日],
)

//// 目录
#outline(title: "目录")
#pagebreak()

//// 正文
#include "contents/chapters/chapter01.typ"


//// 附录
#include "contents/appendix/appendixA.typ"
#include "contents/appendix/appendixB.typ"
