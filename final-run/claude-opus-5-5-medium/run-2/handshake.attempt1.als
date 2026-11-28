sig Person {
  spouse: one Person,
  shaken: set Person
}

one sig Jocelyn, Hilary extends Person {}

fact ShakingProtocol {
  all p: Person | no (p + p.spouse) & p.shaken
  all p, q: Person | p in q.shaken implies q in p.shaken
}

fact Spouses {
  all disj p, q: Person | p.spouse = q implies q.spouse = p
  all disj p, q: Person | p.spouse != q.spouse
  all p: Person | p.spouse.spouse = p
  no p: Person | p.spouse = p
}

fact Puzzle {
  Hilary.spouse = Jocelyn
  all disj p, q: Person - Jocelyn | #p.shaken != #q.shaken
}

fact Uniqueness {
  all disj p, q: Person - Jocelyn | #p.shaken != #q.shaken
}