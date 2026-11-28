sig Person {
    spouse: Person,
    shaken: Person
}

one sig Jocelyn extends Person {}
one sig Hilary extends Person {}

fact {
    all p: Person | #p.spouse = 1
    all p: Person | p !in p.shaken && p.spouse !in p.shaken
    all p, q: Person | q in p.shaken => p in q.shaken
    all p, q: Person | p != q && p.spouse = q => q.spouse = p
    all p, q: Person | p != q => p.spouse != q.spouse
    all p: Person | p.spouse.spouse = p
    all p: Person | p.spouse != p
    Hilary.spouse = Jocelyn
    all p, q: Person - {Jocelyn} | p != q => #p.shaken != #q.shaken
}