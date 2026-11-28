sig Person {
  spouse: one Person,
  shaken: set Person
}

one sig Jocelyn, Hilary extends Person {}

fact {
  // Neither a person nor a person's spouse is in that person's shaken set.
  all p: Person |
    (p not in p.shaken) and (p.spouse not in p.shaken)

  // If a person is in another person's shaken set, then the second person is in the first person's shaken set.
  all p, q: Person |
    q in p.shaken implies p in q.shaken

  // For every two distinct Person elements, if one person's spouse is the other, then the other's spouse is the first.
  all disj p, q: Person |
    p.spouse = q implies q.spouse = p

  // For every two distinct Person elements, their spouse values are different.
  all disj p, q: Person |
    p.spouse != q.spouse

  // The spouse of a person's spouse is themselves.
  all p: Person |
    p.spouse.spouse = p

  // No person is their own spouse.
  all p: Person |
    p.spouse != p

  // Hilary's spouse is Jocelyn.
  Hilary.spouse = Jocelyn

  // For all two distinct Person elements other than Jocelyn, the number of people in first person's shaken set is different from the number of people in the second person's shaken set.
  all disj p, q: Person - Jocelyn |
    #p.shaken != #q.shaken

  // Other than Jocelyn, no two distinct people have shaken the same number of times.
  all disj p, q: Person - Jocelyn |
    #p.shaken != #q.shaken
}