```alloy
sig Card {
    suit : Suit
}

sig Suit { }

assert distinct Card.suit

sig Hand of Card {
    elements : set Card
}

sig Instance of Hand {
    hand : Hand
}

property HandSize {
    all h : Hand where h.elements.size == 3
}

property SingleSuit {
    all h : Hand where h.elements.size == 3
        select h.elements.suit'.size == 1
}
```