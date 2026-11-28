sig Person {
  spouse: one Person,
  shaken: set Person
}

one sig Jocelyn, Hilary in Person {}

fact {
  all p: Person |
    p not in p.shaken and p.spouse not in p.shaken
}

fact {
  all p, q: Person |
    q in p.shaken implies p in q.shaken
}

fact {
  all disj p, q: Person |
    p.spouse = q implies q.spouse = p
}

fact {
  all disj p, q: Person |
    p.spouse != q.spouse
}

fact {
  all p: Person |
    p.spouse.spouse = p
}

fact {
  all p: Person |
    p.spouse != p
}

fact {
  Hilary.spouse = Jocelyn
}

fact {
  all disj p, q: Person |
    (p != Jocelyn and q != Jocelyn) implies
      #p.shaken != #q.shaken
}