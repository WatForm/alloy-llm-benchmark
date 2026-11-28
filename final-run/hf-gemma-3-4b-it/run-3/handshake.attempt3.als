```alloy
sig Person {
    spouse : Person
    shaken : set Person
}

assert NoOwnSpouse {
    forall p : Person | p.spouse != p
}

assert SpouseNotShaken {
    forall p : Person | p.spouse != p.shaken
}

assert SpouseShakenSpouse {
    forall p1, p2 : Person | p1 != p2 & p1.spouse == p2 & p2 in p1.shaken
}

assert SpouseSpouseInverse {
    forall p1, p2 : Person | p1 != p2 & p1.spouse == p2 & p2.spouse == p1
}

assert DifferentSpouses {
    forall p1, p2 : Person | p1 != p2 & p1.spouse != p2.spouse
}

assert SpouseSpouseSpouse {
    forall p : Person | p.spouse.spouse == p
}

assert DistinctShakenSizes {
    forall p1, p2 : Person | p1 != p2 & p1 != "Jocelyn" & p2 != "Jocelyn" |
    length(p1.shaken) != length(p2.shaken)
}

assert DistinctShakenCount {
    forall p1, p2 : Person | p1 != p2 & p1 != "Jocelyn" & p2 != "Jocelyn" |
    length(p1.shaken) != length(p2.shaken)
}

instance {
    "Jocelyn" : Person,
    "Hilary" : Person
}

assert JocelynHilarySpouse {
    "Hilary".spouse == "Jocelyn"
}

assert JocelynSpouseSpouse {
    "Jocelyn".spouse.spouse == "Jocelyn"
}

assert JocelynNotShaken {
    "Jocelyn" not in "Jocelyn".shaken
}

assert HilaryNotShaken {
    "Hilary" not in "Hilary".shaken
}

assert DistinctShakenForOthers {
    forall p1, p2 : Person | p1 != p2 & p1 != "Jocelyn" & p2 != "Jocelyn" |
    length(p1.shaken) != length(p2.shaken)
}
```