sig Color {}  

one sig Red, Blue extends Color {}  

sig Node {  
    neighbors: set Node,  
    color: Color  
}  

fact {  
    no n: Node | n in n.neighbors  
    all n: Node | one n.color  
    all n1, n2: Node | n1 in n2.neighbors <=> n2 in n1.neighbors  
}  

fact {  
    #Color = 2  
}  

fact {  
    all n: Node | some n.neighbors  
}  

fact ConnectedAndAcyclic {  
    // This must be addressed through additional facts or constraints  
    // ensuring that the graph is connected and acyclic.  
}