#import "@preview/cetz:0.4.2"
#set page(width: auto, height: auto, margin: 8pt, fill: white)
#set text(font: "New Computer Modern")

#cetz.canvas({
    import cetz.draw: *

    // Draw the sorted array
    let arr = (1, 3, 5, 7, 9, 11, 15)
    let target = 16

    // Draw boxes for array elements
    for i in range(arr.len()) {
      rect((i * 0.8, 0), ((i + 1) * 0.8, -0.6), fill: if i == 0 or i == arr.len() - 1 { rgb(200, 225, 255) } else { white })
      content((i * 0.8 + 0.4, -0.3), text(size: 10pt)[#arr.at(i)])
    }

    // Left pointer arrow
    line((0.4, 0.2), (0.4, 0.6), mark: (end: ">"), stroke: blue)
    content((0.4, 0.85), text(fill: blue, size: 8pt)[L])

    // Right pointer arrow
    line((arr.len() * 0.8 - 0.4, 0.2), (arr.len() * 0.8 - 0.4, 0.6), mark: (end: ">"), stroke: red)
    content((arr.len() * 0.8 - 0.4, 0.85), text(fill: red, size: 8pt)[R])

    // Explanation
    content((2.8, -1.2), text(size: 9pt)[Sum = 1 + 15 = 16 ✓ Found!])
  })
