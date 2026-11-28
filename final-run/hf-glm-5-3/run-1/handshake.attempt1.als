// Alloy specification for the handshake puzzle

sig Person {
  spouse: one Person,
  shaken: set Person
}

one sig Jocelyn, Hilary extends Person {}

fact {
  // Neither a person nor a person's spouse is in that person's shaken set
  all p: Person {
    p not in p.shaken
    p.spouse not in p.shaken
  }

  // Handshaking is symmetric
  all p, q: Person | q in p.shaken implies p in q.shaken

  // Spouse relation is symmetric for distinct persons
  all p, q: Person | (p != q and p.spouse = q) implies q.spouse = p

  // Distinct persons have distinct spouses
  all p, q: Person | p != q implies p.spouse != q.spouse

  // The spouse of a person's spouse is themselves
  all p: Person | p.spouse.spouse = p

  // No person is their own spouse
  all p: Person | p != p.spouse

  // Hilary's spouse is Jocelyn
  Hilary.spouse = Jocelyn

  // Other than Jocelyn, no two distinct people have shaken the same number of times
  all p, q: Person - Jocelyn | (p != q) implies #p.shaken != #q.shaken
}