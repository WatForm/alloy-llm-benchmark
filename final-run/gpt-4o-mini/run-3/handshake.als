sig Person {
    spouse: lone Person,
    shaken: set Person
}

fact {
    // Each Person has exactly one spouse
    all p: Person | lone p.spouse

    // Neither a person nor a person’s spouse is in that person’s shaken set
    all p: Person | p in p.shaken or p.spouse in p.shaken

    // If a person is in another person’s shaken set, then the second person is in the first person’s shaken set
    all p1, p2: Person | p1 in p2.shaken implies p2 in p1.shaken

    // For every two distinct Person elements, if one person’s spouse is the other, then the other’s spouse is the first
    all p1, p2: Person | p1 != p2 implies (p1.spouse = p2 implies p2.spouse = p1)

    // For every two distinct Person elements, their spouse values are different
    all p1, p2: Person | p1 != p2 implies p1.spouse != p2.spouse

    // The spouse of a person’s spouse is themselves
    all p: Person | p.spouse.spouse = p

    // No person is their own spouse
    all p: Person | p != p.spouse

    // Hilary’s spouse is Jocelyn
    some hilary, jocelyn: Person | hilary.spouse = jocelyn and jocelyn.spouse = hilary
}

// The distinguished Person elements
one sig Jocelyn, Hilary extends Person {} 

// For all two distinct Person elements other than Jocelyn, the number of people in the first person’s shaken set is different from the number of people in the second person’s shaken set
fact {
    all p1, p2: Person | p1 != p2 and p1 != Jocelyn and p2 != Jocelyn implies #p1.shaken != #p2.shaken
}

// Other than Jocelyn, no two distinct people have shaken the same number of times
fact {
    all p1, p2: Person | p1 != p2 and p1 != Jocelyn and p2 != Jocelyn implies #p1.shaken != #p2.shaken
}