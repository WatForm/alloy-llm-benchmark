sig Person {
  spouse: one Person,
  shaken: set Person
}

one sig Jocelyn, Hilary extends Person {}

fact NeitherSelfNorSpouseShaken {
  all p: Person | p not in p.shaken and p.spouse not in p.shaken
}

fact ShakenSymmetric {
  all p, q: Person | q in p.shaken implies p in q.shaken
}

fact SpouseSymmetric {
  all p, q: Person | (p != q and q = p.spouse) implies p = q.spouse
}

fact SpouseDistinct {
  all p, q: Person | p != q implies p.spouse != q.spouse
}

fact SpouseInvolution {
  all p: Person | p.spouse.spouse = p
}

fact NoSelfSpouse {
  all p: Person | p.spouse != p
}

fact HilarySpouseJocelyn {
  Hilary.spouse = Jocelyn
}

fact ShakenCountsDistinctExceptJocelyn {
  all p, q: Person - Jocelyn | p != q implies #p.shaken != #q.shaken
}