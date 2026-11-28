sig Person {
    spouse: one Person,
    shaken: set Person
}

sig Jocelyn extends Person {}
sig Hilary extends Person {}

fact SpouseAssignment {
    Hilary.spouse = Jocelyn
}

fact SelfAndSpouseAbsence {
    all p: Person | p not in p.shaken && p.spouse not in p.shaken
}

fact MutualShaking {
    all p, q: Person | p in q.shaken implies q in p.shaken
}

fact Involution {
    all p: Person | p.spouse.spouse = p
}

fact NoSelfSpouse {
    all p: Person | p.spouse != p
}

fact UniqueSpouses {
    all p, q: Person | p != q implies p.spouse != q.spouse
}

fact UniqueShakenCounts {
    all p, q: Person | (p != q && p != Jocelyn && q != Jocelyn) implies #(p.shaken) != #(q.shaken)
}