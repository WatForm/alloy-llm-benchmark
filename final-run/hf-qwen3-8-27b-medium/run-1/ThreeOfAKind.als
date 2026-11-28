sig Card { suit: one Suit }
sig Suit {}
sig hand: Card {}

fact {
    Card & Suit = none
    #hand = 3
    #hand.suit = 1
}