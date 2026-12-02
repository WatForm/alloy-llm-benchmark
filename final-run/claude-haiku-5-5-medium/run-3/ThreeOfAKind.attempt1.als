sig Suit {}

sig Card {
  suit: one Suit
}

sig hand in Card {} {
  #this = 3
  one this.suit
}