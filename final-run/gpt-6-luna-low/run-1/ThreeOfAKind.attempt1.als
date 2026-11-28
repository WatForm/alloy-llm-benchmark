sig Suit {}

sig Card {
  one suit: Suit
}

sig hand in Card {}

fact {
  #hand = 3
  one hand.suit
}