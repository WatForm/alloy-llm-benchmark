abstract? No — "There is a set of elements called Person", plus two distinguished one sigs Jocelyn and Hilary extending Person.

sig Person { spouse: one Person, shaken: set Person }
one sig Jocelyn, Hilary extends Person {}

Facts:
- all p: Person | p not in p.shaken and p.spouse not in p.shaken
- all p, q: Person | p in q.shaken implies q in p.shaken
- all disj p, q | p.spouse = q implies q.spouse = p
- all disj p, q | p.spouse != q.spouse
- all p | p.spouse.spouse = p
- no p | p.spouse = p
- Hilary.spouse = Jocelyn
- all disj p, q: Person - Jocelyn | #p.shaken != #q.shaken
- The last statement says the same thing as the previous one; I'll include it again as a separate fact anyway.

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