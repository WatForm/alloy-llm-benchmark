sig Person {
  spouse: one Person,
  shaken: set Person
}

one sig Jocelyn extends Person {}
one sig Hilary extends Person {}

fact {
  all p: Person | not (p in p.shaken) and not (p.spouse in p.shaken)
}

fact {
  all p, q: Person | q in p.shaken implies p in q.shaken
}

fact {
  all p, q: Person | (p != q and p.spouse = q) implies q.spouse = p
}

fact {
  all p, q: Person | p != q implies p.spouse != q.spouse
}

fact {
  all p: Person | p.spouse.spouse = p
}

fact {
  all p: Person | p.spouse != p
}

fact {
  Hilary.spouse = Jocelyn
}

fact {
  all p, q: Person |
    (p != q and p != Jocelyn and q != Jocelyn) implies
      #(p.shaken) != #(q.shaken)
}

fact {
  all p, q: Person |
    (p != q and p != Jocelyn and q != Jocelyn) implies
      not (#(p.shaken) = #(q.shaken))
}