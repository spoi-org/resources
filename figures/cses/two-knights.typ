#import "@preview/board-n-pieces:0.7.0": *

#set page(width: auto, height: auto, margin: 8pt, fill: white)
#set text(font: "New Computer Modern")

#grid(
  columns: 2,
  align: center,
  column-gutter: 2cm,
  board(
    position(
      "N.n",
      "n.N"
    )
  ),
  board(
    position(
      "Nn",
      "..",
      "nN"
    )
  ),
)
