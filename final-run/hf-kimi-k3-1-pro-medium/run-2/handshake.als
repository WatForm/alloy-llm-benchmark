sig Person {
    spouse: one Person,
    shaken: set Person
}

one sig Jocelyn, Hilary in Person {}

fact {
    all p: Person | p !in p.shaken and p.spouse !in p.shaken

    all p, q: Person | p in q.shaken implies q in p.shaken

    all disj p, q: Person | p.spouse = q implies q.spouse = p

    all disj p, q: Person | p.spouse != q.spouse

    all p: Person | p.spouse.spouse = p

    all p: Person | p.spouse != p

    Hilary.spouse = Jocelyn

    all disj p, q: Person |
        p != Jocelyn and q != Jocelyn implies #p.shaken != #q.shaken
}