#import "@preview/fletcher:0.5.8" as fletcher: diagram, node, edge
#import fletcher.shapes: house, diamond, hexagon, trapezium, chevron, parallelogram, rect
#set page(width: auto, height: auto, margin: 5mm, fill: white)
#set text(font: "New Computer Modern")
Legend

#let blob(pos, label, tint: white, ..args) = node(
	pos, align(center, label),
	width: 28mm,
	fill: tint.lighten(60%),
	stroke: 1pt + tint.darken(20%),
	corner-radius: 5pt,
	..args,
)

#diagram(
	spacing: 8pt,
	cell-size: (8mm, 10mm),
	edge-stroke: 1pt,
	edge-corner-radius: 5pt,
	mark-scale: 70%,

  //LEGEND
  blob((1, 0), [Node], tint: green),
  blob((2, 0), [Script], tint: yellow, shape: hexagon),
  blob((3, 0), [Topic], tint: blue, shape: trapezium),
  blob((4, 0), [Action], tint: purple, shape: chevron),
  blob((5, 0), [Service], tint: red, shape: parallelogram),

  blob((5, 6), [Maestro], tint: green),

  blob((5, 4), [/glueckspilz/move_to_target], tint: purple, shape: chevron),
  blob((4, 4), [/glueckspilz/nudge_to_target], tint: purple, shape: chevron),
  blob((3, 4), [/glueckspilz/look_at_aruco], tint: purple, shape: chevron),
  edge((5, 4), "u,u", "<->"),
  edge((5, 4), "d,d", "<->"),
  edge((4, 4), "u,u,r", "<->"),
  edge((4, 4), "d,r,d", "<->"),
  edge((3, 4), "d,r,r,d", "<->"),
  edge((3, 4), "u,u,r,r", "<->"),

  blob((5, 2), [Mover], tint: green),

  blob((7, 6), [Pathfinder], tint: yellow, shape: hexagon),
  edge((7, 6), "l,l", "<->"),

  blob((7, 5), [Report Sender], tint: yellow, shape: hexagon),
  edge((7, 5), "l,dl", "<-"),

  blob((7, 7), [/mission/get_checkpoints], tint: red, shape: parallelogram),
  edge((7, 7), "l,ul", ">->"),

  blob((5, 8), [/glueckspilz/aruco], tint: blue, shape: trapezium),
  edge((5, 8), "u,u", ">->"),
  edge((5, 8), "d,d", "<-<"),
  edge((5, 8), "r,r,r,u,u,u,u,u,u,l,l,l", ">->"),
  blob((5, 10), [Observer], tint: green),
  edge((5, 10), "d,d", "<-<"),
  blob((5, 12), [#text("/camera_main/image_raw", size: 9.5pt)], tint: blue, shape: trapezium),

  edge((5, 10), "d,l,d", "<-<"),
  blob((4, 12), [#text("/camera_main/camera_info", size: 9.5pt)], tint: blue, shape: trapezium),



)
