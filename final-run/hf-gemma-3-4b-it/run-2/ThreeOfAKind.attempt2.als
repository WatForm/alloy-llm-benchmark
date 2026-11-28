```alloy
sig Card {
    suit : Suit
}

sig Suit {}

sig Hand {
    cards : set Card
}

sig Relationship {
    hand : Hand
}

inv disjoint {Card, Suit}

inv each c : Card {
    c.suit in Suit
}

inv each h : Hand {
    h.cards.size == 3
}

inv each h : Hand {
    h.cards.size == 1
}
```