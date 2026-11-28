sig Card {}
sig Suit {}

disjoint Card, Suit

sig suit: Card -> Suit {}

sig hand: set Card {}

fact {
    all c: Card | one c.suit
    #hand = 3
    #hand.suit = 1
}