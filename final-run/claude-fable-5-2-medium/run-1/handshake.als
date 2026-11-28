sig Person {
  spouse: one Person,
  shaken: set Person
}

one sig Jocelyn, Hilary extends Person {}

fact ShakingProtocol {
  all p: Person | no (p + p.spouse) & p.shaken
  all p, q: Person | p in q.shaken => q in p.shaken
}

fact Spouses {
  all disj p, q: Person {
    p.spouse = q => q.spouse = p
    p.spouse != q.spouse
  }
  all p: Person {
    p.spouse.spouse = p
    p != p.spouse
  }
}

fact HilaryAndJocelyn {
  Hilary.spouse = Jocelyn
}

fact DistinctHandshakeCounts {
  all disj p, q: Person - Jocelyn | #p.shaken != #q.shaken
}

fact NoSameNumberOfShakes {
  no disj p, q: Person - Jocelyn | #p.shaken = #q.shaken
}