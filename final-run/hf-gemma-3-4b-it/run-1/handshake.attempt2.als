```alloy
signature Person

sig Person {
    spouse: Person
    shaken: set Person
}

const Jocelyn: Person
const Hilary: Person

pred spouseIsPerson {
    a: Person
    let s = a.spouse
    s is Person
}

pred shakenSetContainsSelf {
    a: Person
    a in a.shaken
}

pred shakenSetContainsSpouse {
    a: Person
    let s = a.spouse
    s in a.shaken
}

pred shakenMutual {
    a1: Person
    a2: Person
    a1.spouse = a2
    a2.spouse = a1
}

pred distinctSpouses {
    a1: Person
    a2: Person
    a1.spouse != a2.spouse
}

pred spouseOfSpouseIsSelf {
    a: Person
    let s = a.spouse
    s.spouse = a
}

pred spouseIsntSelf {
    a: Person
    a.spouse != a
}

pred spouseIsOneOf {
    a: Person
    a.spouse is Person
}

pred neitherPersonNorSpouseInShaken {
    a: Person
    a.spouse != a
    a.spouse in a.shaken == false
}

pred ifInShakenThenOtherInShaken {
    a1: Person
    a2: Person
    a1 in a2.shaken -> a2 in a1.shaken
}

pred spouseValueDifferent {
    a1: Person
    a2: Person
    a1.spouse != a2.spouse
}

pred shakenCountDifferent {
    a1: Person
    a2: Person
    a1 != Jocelyn
    a2 != Jocelyn
    a1 != a2
    length(a1.shaken) != length(a2.shaken)
}

pred uniqueShakenCount {
    a1: Person
    a2: Person
    a1 != Jocelyn
    a2 != Jocelyn
    a1 != a2
    length(a1.shaken) != length(a2.shaken)
}

init {
    Hilary.spouse = Jocelyn
}
```