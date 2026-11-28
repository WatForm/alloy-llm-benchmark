sig Card {
    suit: Suit
}

sig Suit {}

sig hand {
    cards: set Card
}

fact {
    all c: Card | one c.suit
    all h: hand | #h.cards = 3
    all h: hand | one h.cards.suit
}

fact {
    Card disj Suit
}