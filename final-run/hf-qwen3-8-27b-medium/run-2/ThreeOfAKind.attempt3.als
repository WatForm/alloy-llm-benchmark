sig Card {
    suit: one Suit
}

sig Suit {}

sig hand: set Card {}

fact {
    Card & Suit = none
    #hand = 3
    #hand.suit = 1
}