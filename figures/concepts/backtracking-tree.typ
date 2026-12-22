#import "@preview/cetz:0.4.2"
#import "@preview/board-n-pieces:0.7.0": *
#set page(width: auto, height: auto, margin: 8pt, fill: white)
#set text(font: "New Computer Modern")

#let board1 = board.with(square-size: 0.5cm)(position(
  "....",
  "....",
  "....",
  "....",
))

#let board2 = board.with(square-size: 0.5cm)(position(
  "Q...",
  "....",
  "....",
  "....",
))

#let board3 = board.with(square-size: 0.5cm)(position(
  ".Q..",
  "....",
  "....",
  "....",
))

#let board4 = board.with(square-size: 0.5cm)(position(
  "..Q.",
  "....",
  "....",
  "....",
))

#let board5 = board.with(square-size: 0.5cm)(position(
  "...Q",
  "....",
  "....",
  "....",
))

#let board6 = board.with(square-size: 0.5cm)(position(
  ".Q..",
  "Q...",
  "....",
  "....",
))

#let board7 = board.with(square-size: 0.5cm)(position(
  ".Q..",
  ".Q..",
  "....",
  "....",
))

#let board8 = board.with(square-size: 0.5cm)(position(
  ".Q..",
  "..Q.",
  "....",
  "....",
))

#let board9 = board.with(square-size: 0.5cm)(position(
  ".Q..",
  "...Q",
  "....",
  "....",
))

#let board10 = board.with(square-size: 0.5cm)(position(
  ".Q..",
  "...Q",
  "Q...",
  "....",
))

#let board11 = board.with(square-size: 0.5cm)(position(
  ".Q..",
  "...Q",
  ".Q..",
  "....",
))

#let board12 = board.with(square-size: 0.5cm)(position(
  ".Q..",
  "...Q",
  "..Q.",
  "....",
))

#let board13 = board.with(square-size: 0.5cm)(position(
  ".Q..",
  "...Q",
  "...Q",
  "....",
))

#cetz.canvas({
    import cetz.draw: *
    cetz.tree.tree(
      (
        board1,
        board2,
        (
          board3,
          figure(board6, supplement: none, caption: text(fill: red)[invalid]),
          figure(board7, supplement: none, caption: text(fill: red)[invalid]),
          figure(board8, supplement: none, caption: text(fill: red)[invalid]),
          (
            figure(board9, supplement: none, caption: text(fill: green)[valid]),
            figure(board10, supplement: none, caption: text(fill: green)[valid]),
            figure(board11, supplement: none, caption: text(fill: red)[invalid]),
            figure(board12, supplement: none, caption: text(fill: red)[invalid]),
            figure(board13, supplement: none, caption: text(fill: red)[invalid]),
          ),
        ),
        board4,
        board5,
      ),
    )
  })
