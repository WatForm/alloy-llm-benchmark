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
    let s : Suit = c.suit
    s != null
}

inv each h : Hand {
    h.cards.size == 3
}

inv each h : Hand {
    let s : Suit = h.cards.first.suit
    h.cards.size == 1
}
```