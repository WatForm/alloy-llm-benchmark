sig Card {
    suit: Suit
}

sig Suit {}

fact {
    all c: Card | one c.suit
}

sig hand { 
    cards: set Card 
}

fact {
    #hand.cards = 3
    lone h: hand | #h.cards = 3 implies one h.suit
}