sig Person {
  spouse: one Person,
  shaken: set Person
}

one sig Jocelyn extends Person {}
one sig Hilary extends Person {}

fact {
  all p: Person | p != p.spouse
  all p: Person | p.spouse.spouse = p
  all p, q: Person | p != q => p.spouse != q.spouse
  Hilary.spouse = Jocelyn
  all p: Person | p !in p.shaken && p.spouse !in p.shaken
  all p, q: Person | (p in q.shaken) => (q in p.shaken)
  all p, q: Person |
    p != q && p != Jocelyn && q != Jocelyn => #p.shaken != #q.shaken
}