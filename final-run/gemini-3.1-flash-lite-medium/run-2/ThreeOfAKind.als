sig Card {
  suit: one Suit
}

sig Suit {}

one sig hand {
  elements: set Card
}

fact {
  #hand.elements = 3
  one s: Suit | hand.elements.suit = s
}