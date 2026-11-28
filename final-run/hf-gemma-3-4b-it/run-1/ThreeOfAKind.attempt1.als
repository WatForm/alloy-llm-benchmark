```alloy
sig Card {
    suit : Suit
}

sig Suit {
}

sig Hand {
    member : Card
}

property {
    all hand : Hand {
        size(hand) == 3
        hand.member.suit != null
    }
}

property {
    all c : Card {
        c.suit != null
    }
}

property {
    all s : Suit {
        
    }
}

property {
    disjoint(Card, Suit)
}
```