sig Card { suit: one Suit }
sig Suit {}

fact {
    disjoint Card, Suit
}

pred hand[h: set Card] {
    #h = 3
    one s: Suit | all c: h | c.suit = s
}