sig Person {
  spouse: one Person,
  shaken: set Person
}

one sig Jocelyn, Hilary extends Person {}

fact ShakingProtocol {
  all p: Person | no (p + p.spouse) & p.shaken
}

fact Symmetry {
  all p, q: Person | p in q.shaken implies q in p.shaken
}

fact SpouseSymmetry {
  all disj p, q: Person | p.spouse = q implies q.spouse = p
}

fact SpouseDistinct {
  all disj p, q: Person | p.spouse != q.spouse
}

fact SpouseInvolution {
  all p: Person | p.spouse.spouse = p
}

fact NoSelfSpouse {
  all p: Person | p.spouse != p
}

fact HilarySpouse {
  Hilary.spouse = Jocelyn
}

fact Puzzle {
  all disj p, q: Person - Jocelyn | #p.shaken != #q.shaken
}

fact DistinctShakes {
  all disj p, q: Person - Jocelyn | #p.shaken != #q.shaken
}