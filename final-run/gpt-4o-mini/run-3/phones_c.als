sig Phone {
    requests: set Phone,
    connects: lone Phone,
    forward: lone Phone
}

fact {
    // Constraints for connects
    all p1, p2: Phone |
        p1 in p2.requests implies
            p2 in (p1.forward.*forward) + { p: Phone | no p.forward }
    
    // No phone can be the target of connects from more than one Phone
    all p: Phone | lone p.connects
}