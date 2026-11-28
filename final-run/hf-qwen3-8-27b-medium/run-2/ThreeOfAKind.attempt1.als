sig Card {
    suit: one Suit
}

sig Suit {}

sig hand extends Card {}

fact {
    Card no Suit
    #hand = 3
    #hand.suit = 1
}