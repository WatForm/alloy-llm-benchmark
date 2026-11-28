sig Person {
    spouse: one Person,
    shaken: set Person
}

one sig Jocelyn, Hilary extends Person {}

fact {
    // Each Person has exactly one spouse
    all p: Person | one p.spouse

    // A person's spouse is a Person
    all p: Person | p.spouse in Person

    // A Person's shaken set and their spouse are disjoint
    all p: Person | p in p.shaken implies p.spouse not in p.shaken

    // If a person is in another person's shaken set, reciprocate that
    all p1, p2: Person | p1 in p2.shaken implies p2 in p1.shaken

    // Spouse relationship is mutual
    all p1, p2: Person | p1 != p2 and p1.spouse = p2 implies p2.spouse = p1

    // Distinct spouses
    all p1, p2: Person | p1 != p2 implies p1.spouse != p2.spouse

    // A spouse's spouse is themselves
    all p: Person | p.spouse.spouse = p

    // No person is their own spouse
    all p: Person | p != p.spouse

    // Hilary's spouse is Jocelyn
    Hilary.spouse = Jocelyn

    // Distinct shaken set sizes for persons other than Jocelyn
    all p1, p2: Person | p1 != p2 and p1 != Jocelyn and p2 != Jocelyn implies 
        #p1.shaken != #p2.shaken

    // Other than Jocelyn, no two distinct people have the same number of shakes
    all p1, p2: Person | p1 != p2 and p1 != Jocelyn and p2 != Jocelyn implies 
        #p1.shaken != #p2.shaken
}