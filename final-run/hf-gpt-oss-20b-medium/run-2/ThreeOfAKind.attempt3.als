sig Card {
    suit: one Suit
}

sig Suit {}

fact DisjointSets {
    disjoint Card, Suit
}

sig hand {
    cards: set Card
}

fact HandConstraints {
    all h: hand | #h.cards = 3
    all h: hand | one h.cards.suit
}