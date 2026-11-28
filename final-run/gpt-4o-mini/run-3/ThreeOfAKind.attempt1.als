sig Card {
    suit: Suit
}

sig Suit {}

sig hand extends Card {
    suit: Suit
}

fact {
    all c: Card | lone c.suit
    all h: hand | #h = 3
    all h: hand | one h.suit
}

fact {
    Card disj Suit
}