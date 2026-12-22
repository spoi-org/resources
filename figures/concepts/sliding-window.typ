#import "@preview/cetz:0.4.2"
#set page(width: auto, height: auto, margin: 8pt, fill: white)
#set text(font: "New Computer Modern")

#cetz.canvas({
    import cetz.draw: *

    // Draw array
    let arr = (2, 1, 5, 1, 3, 2)

    for i in range(arr.len()) {
      let fillColor = if i >= 1 and i <= 3 { rgb(200, 255, 200) } else { white }
      rect((i * 0.8, 0), ((i + 1) * 0.8, -0.6), fill: fillColor)
      content((i * 0.8 + 0.4, -0.3), text(size: 10pt)[#arr.at(i)])
    }

    // Window bracket
    line((0.8, 0.15), (0.8, 0.35), stroke: 1.5pt)
    line((0.8, 0.35), (3.2, 0.35), stroke: 1.5pt)
    line((3.2, 0.15), (3.2, 0.35), stroke: 1.5pt)

    content((2, 0.6), text(size: 9pt)[Window: sum = 7])
  })
