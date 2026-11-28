sig Card {
    suit: one Suit
}

sig Suit {}

disjoint Card, Suit

sig hand {
    cards: set Card
}

fact handConstraints {
    all h: hand | #h.cards = 3
    all h: hand | one h.cards.suit
}