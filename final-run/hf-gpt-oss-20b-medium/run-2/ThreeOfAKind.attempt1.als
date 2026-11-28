disjoint sig Card, Suit {}

sig Card {
    suit: one Suit
}

sig hand {
    cards: set Card
}

fact handConstraints {
    all h: hand | #h.cards = 3
    all h: hand | one h.cards.suit
}