sig Phone {
    requests: set Phone,
    connects: lone Phone,
    forward: lone Phone
}

fact Connectivity {
    all p1, p2: Phone | 
        p1.connects = p2 implies 
            p1.requests != none and 
            p2 in reachable(p1.requests) and 
            no p2.forward 

    no p1: Phone | 
        some p2: Phone | 
            p2 in p1.connects
}

fun reachable(p: Phone): set Phone {
    if p.forward = none then 
        {p} 
    else 
        {p} + reachable(p.forward)
}