sig Person {
  spouse: one Person,
  shaken: set Person
}

one sig Jocelyn, Hilary extends Person {}

fact {
  all p: Person | {
    p not in p.shaken
    p.spouse not in p.shaken
    p.spouse.spouse = p
    p.spouse != p
  }

  all p, q: Person |
    q in p.shaken implies p in q.shaken

  all disj p, q: Person | {
    p.spouse = q implies q.spouse = p
    p.spouse != q.spouse
  }

  Hilary.spouse = Jocelyn

  all disj p, q: Person - Jocelyn |
    #(p.shaken) != #(q.shaken)
}