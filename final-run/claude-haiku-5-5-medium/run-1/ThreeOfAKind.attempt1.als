```alloy
sig Card {
  suit: one Suit
}

sig Suit {}

fact disjointCardSuit {
  no Card & Suit
}

sig hand in Card {}

fact handConstraints {
  #hand = 3
  #hand.suit = 1
}
```