module model

sig Person {
    spouse: one Person,
    shaken: set Person
}

one sig Jocelyn extends Person {}
one sig Hilary extends Person {}

fact {
    all p: Person | p !in p.shaken && p.spouse !in p.shaken

    all p, q: Person | q in p.shaken implies p in q.shaken

    all p, q: Person | p != q && p.spouse = q implies q.spouse = p

    all p, q: Person | p != q implies p.spouse != q.spouse

    all p: Person | p.spouse.spouse = p

    all p: Person | p.spouse != p

    Hilary.spouse = Jocelyn

    all p, q: Person - Jocelyn | p != q implies #(p.shaken) != #(q.shaken)
}