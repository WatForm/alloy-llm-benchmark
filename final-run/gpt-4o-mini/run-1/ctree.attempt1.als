abstract sig Color {}  
one sig Red extends Color {}  
one sig Blue extends Color {}  

sig Node {  
    neighbors: set Node,  
    color: Color  
}  

fact {  
    // Each Node has exactly one color  
    all n: Node | one n.color  
    
    // The relation neighbors is symmetric  
    all n1, n2: Node | (n1 in n2.neighbors iff n2 in n1.neighbors)  

    // No Node is in its own neighbors set  
    all n: Node | n not in n.neighbors  
    
    // The graph formed by neighbors is connected and acyclic  
    // This property needs to be ensured through additional constraints (omitted for simplicity)  
}  

fact {  
    let N = Node | #N > 1 // To ensure there are multiple Nodes for connection  
}