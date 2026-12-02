sig Person {
  spouse: one Person,
  shaken: set Person
}

one sig Jocelyn, Hilary extends Person {}

fact SpouseAndShakenConstraints {
  all p: Person | p not in p.shaken and p.spouse not in p.shaken
  all p, q: Person | q in p.shaken implies p in q.shaken
  all disj p, q: Person | q = p.spouse implies p = q.spouse
  all disj p, q: Person | p.spouse != q.spouse
  all p: Person | p.spouse.spouse = p
  all p: Person | p != p.spouse
  Hilary.spouse = Jocelyn
}

fact ShakeCounts {
  all disj p, q: Person - Jocelyn | #p.shaken != #q.shaken
  all disj p, q: Person - Jocelyn | #p.shaken = #q.shaken implies p = q
}