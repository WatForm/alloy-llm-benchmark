sig Suit {}

sig Card {
    suit: one Suit
}

sig hand extends Card {}

fact {
    #hand = 3
    #(hand.suit) = 1
}