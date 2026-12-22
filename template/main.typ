#set text(font: "Noto Serif CJK JP", size: 12pt, lang: "ja")
#set par(spacing: 0.65em, first-line-indent: (amount: 1em, all: true))
#show heading: set text(font: "Noto Sans CJK JP", size: 12pt)
#show heading: set block(above: 3.0em, below: 2.5em)
#set page(
  paper: "a4",
  margin: (x: 25mm, y: 25mm),
  footer: context [
    #set align(center)
    #counter(page).display()
  ],
)
#show cite: it => super(it)

#align(center)[
  #text(size: 12pt, weight: "bold")[物理学実験 T○ レポート]
]

#v(0.6em)

= 1. （指導書の考察課題をそのまま書く）

[未記入]

= 2. 感想

[未記入]

#bibliography(
  "refs.yaml",
  title: [参考文献],
  style: "refs.csl",
)
