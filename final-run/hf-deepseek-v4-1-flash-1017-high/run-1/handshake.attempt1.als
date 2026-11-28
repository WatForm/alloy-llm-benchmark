sig Person {
  spouse: one Person,
  shaken: set Person
}

one sig Jocelyn extends Person {}
one sig Hilary extends Person {}

fact NoSelfOrSpouseInShaken {
  all p: Person | p not in p.shaken and p.spouse not in p.shaken
}

fact ShakenSymmetric {
  all p, q: Person | p in q.shaken implies q in p.shaken
}

fact MutualSpouse {
  all p, q: Person | (p != q and p.spouse = q) implies q.spouse = p
}

fact SpouseInjective {
  all p, q: Person | p != q implies p.spouse != q.spouse
}

fact SpouseInvolution {
  all p: Person | p.spouse.spouse = p
}

fact NoSelfSpouse {
  all p: Person | p != p.spouse
}

fact HilarySpouseJocelyn {
  Hilary.spouse = Jocelyn
}

fact ShakenCardinalitiesExceptJocelyn {
  all p, q: Person | (p != q and p != Jocelyn and q != Jocelyn) implies #(p.shaken) != #(q.shaken)
}