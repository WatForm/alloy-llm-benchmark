sig Person {
  spouse: one Person,
  shaken: set Person
}

one sig Jocelyn, Hilary extends Person {}

fact ShakingProtocol {
  all p: Person | p not in p.shaken and p.spouse not in p.shaken
}

fact Symmetric {
  all p, q: Person | p in q.shaken implies q in p.shaken
}

fact SpouseSymmetric {
  all disj p, q: Person | p.spouse = q implies q.spouse = p
}

fact SpouseInjective {
  all disj p, q: Person | p.spouse != q.spouse
}

fact SpouseInvolution {
  all p: Person | p.spouse.spouse = p
}

fact NoSelfSpouse {
  no p: Person | p.spouse = p
}

fact HilarySpouse {
  Hilary.spouse = Jocelyn
}

fact DistinctShakes {
  all disj p, q: Person - Jocelyn | #p.shaken != #q.shaken
}

fact Puzzle {
  all disj p, q: Person - Jocelyn | #p.shaken != #q.shaken
}