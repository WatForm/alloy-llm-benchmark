abstract sig Suit {}

sig Card {
    suit: Suit
}

sig hand {
    cards: set Card
} {
    #cards = 3 and one su: Suit | all c: cards | c.suit = su
}