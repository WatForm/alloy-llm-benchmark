sig Card {
  suit: one Suit
}

sig Suit {}

sig hand in Card {}

fact {
  all h: hand | #h = 3 and one h.suit
}