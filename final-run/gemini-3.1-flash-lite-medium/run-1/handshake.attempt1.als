sig Person {
  spouse: one Person,
  shaken: set Person
}

one sig Jocelyn, Hilary extends Person {}

fact {
  all p: Person | p not in p.shaken
  all p: Person | p.spouse not in p.shaken
  all p1, p2: Person | p2 in p1.shaken => p1 in p2.shaken
  all p1, p2: Person | p1.spouse = p2 => p2.spouse = p1
  all p1, p2: Person | p1 != p2 => p1.spouse != p2.spouse
  all p: Person | p.spouse.spouse = p
  all p: Person | p.spouse != p
  Hilary.spouse = Jocelyn
  all p1, p2: Person - Jocelyn | p1 != p2 => #p1.shaken != #p2.shaken
}