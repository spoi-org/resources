#import "@preview/cetz:0.4.2"

#set page(width: auto, height: auto, margin: 8pt, fill: white)
#set text(font: "New Computer Modern")

#let len = 7
#cetz.canvas(length: 0.7cm, {
  import cetz.draw: *
  for y in range(0, - len, step: -1) {
    for x in range(len) {
      rect((x,y),(x + 1, y - 1))
    }
  }
  let o = line((0.5,-0.5),(0.5,-0.5))
  let l = line((rel: (0, 0)),(rel: (-1,0)))
  let r = line((rel: (0, 0)),(rel: (1,0)))
  let u = line((rel: (0, 0)),(rel: (0,1)))
  let d = line((rel: (0, 0)),(rel: (0,-1)))
  let path = (o,d,d,d,d,d,d,r,r,r,r,r,r,u,l,l,l,l,l,u,u,u,r,r,r,r,d,d)

  for i in range(path.len()) {
    if i == path.len() - 1 {
      set-style(mark: (end: ">"))
    }
    path.at(i)
  }

  rect((2,-3),(5,-5), fill: luma(255, 70%), name: "region1")
  rect((2,-3),(5,-5), fill: rgb(0,0,255, 30%), name: "region1")
  content((name: "region1", anchor: "center"), [*Region 1*])
  rect((1,0),(7,-2), fill: luma(255, 70%), name: "region2")
  rect((1,0),(7,-2), fill: rgb(255,0,0, 30%), name: "region2")
  content((name: "region2", anchor: "center"), [*Region 2*])
  rect((6,-2),(7,-5), fill: luma(255, 70%))
  rect((6,-2),(7,-5), fill: rgb(255,0,0, 30%))
  set-style(mark: none)
  line((6 + 0.02565,-2),(7 - 0.02565,-2), stroke: luma(255, 70%))
  line((6 + 0.02565,-2),(7 - 0.02565,-2), stroke: rgb(255,0,0, 30%))
})
