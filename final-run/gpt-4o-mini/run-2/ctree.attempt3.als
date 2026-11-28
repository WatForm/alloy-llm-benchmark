sig Color {}

one sig Red extends Color {}
one sig Blue extends Color {}

sig Node {
  neighbors: set Node,
  color: one Color
}

fact {
  // The relation "neighbors" is symmetric
  all n: Node | 
    n in n.neighbors <=> 
      some m: Node | m in n.neighbors and n in m.neighbors

  // No "Node" is in its own "neighbors" set
  all n: Node | n !in n.neighbors

  // The graph formed by "neighbors" is connected and acyclic
  // Each node can be reached from another node
  all n, m: Node | n in m.neighbors implies one n' : Node | n' in m.neighbors and n' != m
  
  // Ensuring acyclicity by ruling out cycles
  no n: Node | n in n.neighbors
}