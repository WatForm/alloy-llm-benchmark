sig Card { suit: one Suit }

sig Suit {}

sig hand {
  cards: set Card
}

fact handConstraints {
  all h: hand | #(h.cards) = 3
  all h: hand | #(h.cards.suit) = 1
}