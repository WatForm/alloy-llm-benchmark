sig Suit {}
sig Card { suit: one Suit }
sig hand {}
fact { hand subset Card }
fact { #hand = 3 }
fact { #hand.suit = 1 }