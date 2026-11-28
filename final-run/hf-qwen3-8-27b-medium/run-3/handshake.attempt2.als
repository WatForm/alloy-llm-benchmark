sig Person {
    spouse: Person,
    shaken: set Person
}

one sig Jocelyn extends Person {}
one sig Hilary extends Person {}

fact {
    Person = {Jocelyn, Hilary}
}

fact {
    all p: Person | p !in p.shaken && p.spouse !in p.shaken
}

fact {
    all p, q: Person | p in q.shaken implies q in p.shaken
}

fact {
    all p, q: Person | p != q && p.spouse = q implies q.spouse = p
}

fact {
    all p, q: Person | p != q implies p.spouse != q.spouse
}

fact {
    all p: Person | p.spouse.spouse = p
}

fact {
    all p: Person | p.spouse != p
}

fact {
    Hilary.spouse = Jocelyn
}

fact {
    all p, q: Person | p != q && p != Jocelyn && q != Jocelyn implies #(p.shaken) != #(q.shaken)
}