sig Person {
  spouse: one Person,
  shaken: set Person
}

one sig Jocelyn extends Person {}
one sig Hilary extends Person {}

fact {
  all p: Person | p != p.spouse
  all p,q: Person | p != q implies p.spouse != q.spouse
  all p: Person | p.spouse.spouse = p
  Hilary.spouse = Jocelyn
  Jocelyn.spouse = Hilary
  all p: Person | no p in p.shaken && no p.spouse in p.shaken
  all p,q: Person | p in q.shaken implies q in p.shaken
  all p,q: Person | p != q && p != Jocelyn && q != Jocelyn implies #p.shaken != #q.shaken
}