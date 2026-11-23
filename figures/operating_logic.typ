#import "@preview/fletcher:0.5.8" as fletcher: diagram, node, edge
#import fletcher.shapes: diamond
#set page(width: auto, height: auto, margin: 5mm, fill: white)


#set text(black, font: "New Computer Modern")

#diagram(
  node-stroke: 1pt,
	edge-stroke: 1pt,
  node((0,0), [Mission start], corner-radius: 1pt, extrude: (0, 2)),
  edge("-|>", [i = 0]),

  node((0,1), align(center)[Read \ Checkpoints \ from API], shape: diamond),
  edge("d", "-|>", [Success], label-pos: 0.1),
  edge("r", "-|>", [Failed \ i++], label-pos: 0.3),
  node((1,1), align(center)[$i #sym.lt.eq 5$], shape: diamond),
  edge((1,1), (0,1), bend: 45deg, "-|>", [True], label-pos: 0.1),
  edge("r", "-|>", [False], label-pos: 0.2),
  node((2,1), [Abort Mission], corner-radius: 1pt),

  node((2,0), [Received \ global stop ], corner-radius: 1pt, extrude: (0, 2)),
  edge("d", "-|>"),

  node((0,2), [Solve TSP], corner-radius: 1pt),
  edge("d", "-|>"),

  node((0,3), [Get next Checkpoint \ from path], corner-radius: 1pt),
  edge("d", "-|>", []),
  node((0,4), align(center)[Move to \ Checkpoint], shape: diamond),
  edge("d", "-|>", [Success]),
  edge("r", "-|>", [Failed]),
  node((1,4), [Stop \ Movement], corner-radius: 1pt),
  edge("r,u,l", "-", []),

  node((0,5), align(center)[Look at \ ArUco], shape: diamond),
  edge("d,d", "-|>", [Success \ i = 0], label-pos: 0.2),
  edge("r", "-|>", [Failed]),
  node((1,5), [Stop \ Movement], corner-radius: 1pt),
  edge("d,l,d", "-|>", [i = 0], label-pos: 0.1),

  node((0,7), [Wait 1 s], corner-radius: 1pt),
  edge("d", "-|>"),

  node((0,8), align(center)[Pass \ Checkpoint], shape: diamond),
  edge("d", "-|>", [Success]),
  edge("r", "-|>", [Failed \ i++]),
  node((1,8), align(center)[$i #sym.lt.eq 5$], shape: diamond),
  edge((1,8), (0,8), bend: 45deg, "-|>", [True], label-pos: 0.1),
  edge("r,u", "-", [False], label-pos: 0.1),

  node((0,9), align(center)[Reached \ Goal], shape: diamond),
  edge("d", "-|>", [True]),
  edge("r,r,u,u,u,u,u,u,l,l", "-|>", [False], label-pos: 0.05),
  node((0,10), [Send final \ mission report], corner-radius: 1pt),
)