sig Person {
  spouse: one Person,
  shaken: set Person
}

one sig Jocelyn extends Person {}
one sig Hilary extends Person {}

fact noSelfOrSpouseShaken {
  all p: Person |
    (p not in p.shaken) and ((p.spouse) not in p.shaken)
}

fact handshakingSymmetric {
  all p, q: Person |
    (p in q.shaken) implies (q in p.shaken)
}

fact spouseSymmetric {
  all disj p, q: Person |
    (p.spouse = q) implies (q.spouse = p)
}

fact spousesDistinct {
  all disj p, q: Person |
    p.spouse != q.spouse
}

fact spouseInvolution {
  all p: Person |
    p.spouse.spouse = p
}

fact noSelfSpouse {
  all p: Person |
    p.spouse != p
}

fact hilarySpouseJocelyn {
  Hilary.spouse = Jocelyn
}

fact distinctShakenCountsExceptJocelyn {
  all disj p, q: Person |
    ((p != Jocelyn) and (q != Jocelyn)) implies (#(p.shaken) != #(q.shaken))
}