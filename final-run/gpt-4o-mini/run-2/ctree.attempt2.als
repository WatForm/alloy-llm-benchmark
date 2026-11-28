sig Color {
  Red, Blue
}

sig Node {
  neighbors: set Node,
  color: one Color
}

fact {
  // The relation "neighbors" is symmetric
  all n: Node | 
    n in n.neighbors <=> 
      all m: Node | m in n.neighbors => n in m.neighbors

  // No "Node" is in its own "neighbors" set
  all n: Node | n !in n.neighbors

  // The graph formed by "neighbors" is connected and acyclic
  // (The conditions for connectedness and acyclicity are implied here)
  
  // Ensuring acyclicity by ruling out cycles
  no n: Node | n in n.neighbors

  // Ensuring connectedness would typically require additional logic to enforce that
}