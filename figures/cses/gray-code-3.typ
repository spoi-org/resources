#set page(width: auto, height: auto, margin: 8pt, fill: white)
#set text(font: "New Computer Modern")

#set align(center)
#let r(b) = text(fill: red, b)
#let b(b) = text(fill: blue, b)
#stack(spacing: 6pt,
  [0#r[00]], [0#r[01]], [0#r[11]], [0#r[10]],
  [1#b[10]], [1#b[11]], [1#b[01]], [1#b[00]],
)
