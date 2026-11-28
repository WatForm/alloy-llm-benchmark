signature Person

pred noSelfSpouse {
  instance p: Person
  p.spouse = p
}

pred spouseIsPerson {
  instance p: Person
  instance s: Person
  p.spouse = s
}

pred shakenSetContainsSelf {
  instance p: Person
  p in p.shaken
}

pred shakenSetContainsSpouse {
  instance p: Person
  instance s: Person
  p.spouse in p.shaken
}

pred shakenMutual {
  instance p1: Person
  instance p2: Person
  p1.spouse = p2
  p2.spouse = p1
}

pred distinctSpouses {
  instance p1: Person
  instance p2: Person
  p1.spouse != p2.spouse
}

pred spouseOfSpouseIsSelf {
  instance p: Person
  instance s: Person
  p.spouse.spouse = s
}

pred spouseIsntSelf {
  instance p: Person
  p.spouse != p
}

instance Jocelyn {
  let j: Person = Person(name = "Jocelyn")
}

instance Hilary {
  let h: Person = Person(name = "Hilary")
}

pred shakenCountDifferent {
  instance p1: Person
  instance p2: Person
  p1 != Jocelyn
  p2 != Jocelyn
  p1 != p2
  length(p1.shaken) != length(p2.shaken)
}

pred uniqueShakenCount {
  instance p1: Person
  instance p2: Person
  p1 != Jocelyn
  p2 != Jocelyn
  p1 != p2
  length(p1.shaken) != length(p2.shaken)
}