abstract sig Color {}
one sig Red, Blue extends Color {}

sig Node {
    neighbors: set Node,
    color: one Color
}

fact {
    // The relation "neighbors" is symmetric.
    neighbors = ~neighbors

    // No "Node" is in its own "neighbors" set.
    no iden & neighbors

    // The graph formed by "neighbors" is connected.
    all n1, n2: Node | n1 in n2.*neighbors

    // The graph formed by "neighbors" is acyclic.
    all s: set Node | #s >= 3 implies #(neighbors & (s -> s)) < mul[2, #s]
    // Simpler tree property for finite graphs:
    all disj n1, n2: Node | lone (n1.neighbors & n2.neighbors) or not (n1 in n2.neighbors)
}

// Re-evaluating the acyclic condition in Alloy for undirected graphs:
// A finite connected undirected graph is acyclic (a tree) if and only if removing any edge disconnects it, or equivalently, for any non-empty subset of nodes, it has a node with at most 1 neighbor in the subset.
fact Acyclic {
    all s: set Node | some s implies (some n: s | #(n.neighbors & s) <= 1)
}