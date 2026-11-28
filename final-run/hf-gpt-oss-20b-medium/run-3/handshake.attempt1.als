sig Person {
    spouse: one Person,
    shaken: set Person
}

one sig Jocelyn extends Person {}
one sig Hilary extends Person {}

fact SpouseProperties {
    // Distinct spouses
    all p, q: Person | p != q implies p.spouse != q.spouse
    // Mutual spousal relationship
    all p, q: Person | p.spouse = q implies q.spouse = p
    // No self-spouse
    all p: Person | p != p.spouse
    // Spouse of spouse is self
    all p: Person | p.spouse.spouse = p
    // Hilary’s spouse
    Hilary.spouse = Jocelyn
}

fact Shaking {
    // No person or spouse in own shaken set
    all p: Person | p not in p.shaken and p.spouse not in p.shaken
    // Symmetric shaking
    all p, q: Person | p in q.shaken implies q in p.shaken
    // Distinct shaking counts among non-Jocelyn persons
    all p, q: Person | p != q and p != Jocelyn and q != Jocelyn implies #(p.shaken) != #(q.shaken)
}