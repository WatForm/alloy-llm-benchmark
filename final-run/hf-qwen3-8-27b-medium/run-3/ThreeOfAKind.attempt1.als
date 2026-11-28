sig Card { suit: one Suit } sig Suit {}
sig hand subset Card
fact {
    #hand = 3
    #hand.suit = 1
}