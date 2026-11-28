sig Card {}
sig Suit {}

sig suit: Card -> Suit {}

sig hand: set Card {}

fact {
    Card & Suit = none
    all c: Card | one c.suit
    #hand = 3
    #hand.suit = 1
}