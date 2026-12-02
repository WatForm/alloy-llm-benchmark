sig Suit {}

sig Card {
  suit: one Suit
}

sig hand in Card {}

fact handConstraints {
  all h: hand | #h = 3 and one h.suit
}