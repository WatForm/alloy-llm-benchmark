```alloy
sig Card {
    suit : Suit
}

sig Suit {
}

sig Hand {
    cards : set Card
}

property {
    disjoint(Card, Suit)
    all h : Hand {
        size(h) == 3
        let s : Suit = h.cards.fold(Suit(), \acc, c -> acc | c.suit)
        s != null
    }
    all c : Card {
        c.suit != null
    }
}
```