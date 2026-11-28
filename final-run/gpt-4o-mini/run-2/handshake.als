sig Person {
    spouse: Person,
    shaken: set Person
}

one sig Jocelyn, Hilary extends Person {}

fact {
    // Each person has exactly one spouse
    all p: Person | one p.spouse

    // Define spouse relationships
    Jocelyn.spouse = Hilary
    Hilary.spouse = Jocelyn

    // No person or spouse is in their own shaken set
    all p: Person | p !in p.shaken
    all p: Person | p.spouse !in p.shaken

    // If p1 is in p2's shaken set, then p2 is in p1's shaken set
    all p1, p2: Person | (p1 in p2.shaken) implies (p2 in p1.shaken)

    // For every two distinct persons, if one is spouse of the other, the relation holds
    all p1, p2: Person | (p1 != p2) implies (p1.spouse = p2) iff (p2.spouse = p1)

    // For every two distinct persons, their spousal values are different
    all p1, p2: Person | (p1 != p2) implies (p1.spouse != p2.spouse)

    // Spouse of a spouse is oneself
    all p: Person | p.spouse.spouse = p

    // No person is their own spouse
    all p: Person | p != p.spouse

    // Distinct shaken counts for all except Jocelyn
    all p1, p2: Person | (p1 != p2 and p1 != Jocelyn and p2 != Jocelyn) implies (#p1.shaken != #p2.shaken)

    // Other than Jocelyn, no two distinct people have the same number of shakes
    all p1, p2: Person | (p1 != p2 and p1 != Jocelyn and p2 != Jocelyn) implies (#p1.shaken != #p2.shaken)
}