#import "@preview/board-n-pieces:0.7.0": *

#set page(width: auto, height: auto, margin: 8pt, fill: white)
#set text(font: "New Computer Modern")

#board(
  fen("n1n5/2nn4/1n6/3n4/n1n5/8/8/8 w - - 0 1"),

  arrows: ("a8 b6", "a8 c7", "b6 a4", "b6 c4", "b6 d5", "b6 d7", "b6 c8"),
  display-numbers: true,

  white-square-fill: rgb("#e9f3ea"),
  black-square-fill: rgb("#278bc4"),
  white-mark: marks.cross(paint: rgb("#2bcbC6")),
  black-mark: marks.cross(paint: rgb("#2bcbC6")),
  arrow-fill: rgb("#f4a338df"),
  arrow-thickness: 0.25cm,

  stroke: 0.8pt + black,
)
