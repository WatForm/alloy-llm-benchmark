sig Person {
  spouse: one Person,
  shaken: set Person
}

one sig Jocelyn, Hilary extends Person {}

fact NeitherSelfNorSpouseShaken {
  all p: Person | p not in p.shaken and p.spouse not in p.shaken
}

fact ShakenSymmetric {
  all p, q: Person | p in q.shaken implies q in p.shaken
}

fact SpouseSymmetric {
  all disj p, q: Person | q = p.spouse implies p = q.spouse
}

fact SpouseInjective {
  all disj p, q: Person | p.spouse != q.spouse
}

fact SpouseOfSpouseIsSelf {
  all p: Person | p.spouse.spouse = p
}

fact NoSelfSpouse {
  all p: Person | p != p.spouse
}

fact HilaryJocelynSpouses {
  Hilary.spouse = Jocelyn
}

fact DistinctShakenCountsExceptJocelyn {
  all disj p, q: Person - Jocelyn | #p.shaken != #q.shaken
}

fact NoTwoSameShakenCountExceptJocelyn {
  all disj p, q: Person - Jocelyn | #p.shaken != #q.shaken
}