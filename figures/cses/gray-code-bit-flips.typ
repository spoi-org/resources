#set page(width: auto, height: auto, margin: 8pt, fill: white)
#set text(font: "New Computer Modern")

#set align(center)
#let r(b) = text(fill: red, b)
#stack(spacing: 6pt,
  text(fill: luma(80))[210],
  [000], [00#r[1]], [0#r[1]1], [01#r[0]],
  [#r[1]10], [11#r[1]], [1#r[0]1], [10#r[0]],
)
