module FruitModel

sig Fruit {
    color: Color,
    quality: Quality,
    size: Size
}

sig Color { }
sig Quality { }
sig Size { }

sig FruitBowl {
    contains: set Fruit
}

one sig apple extends Fruit { }
one sig orange extends Fruit { }

one sig RED extends Color { }
one sig ORANGE extends Color { }

one sig Ripe extends Quality { }
one sig Juicy extends Quality { }
one sig Moldy extends Quality { }
one sig Brown extends Quality { }
one sig Organic extends Quality { }

one sig Large extends Size { }
one sig Medium extends Size { }
one sig Small extends Size { }

fact {
    // Distinct elements
    apple != orange
    RED != ORANGE

    // Qualities of apple and orange
    apple.color = RED
    orange.color = ORANGE

    // Qualities and sizes chosen from Quality and Size
    apple.quality in Ripe + Juicy + Moldy + Brown + Organic
    orange.quality in Ripe + Juicy + Moldy + Brown + Organic

    apple.size in Large + Medium + Small
    orange.size in Large + Medium + Small

    // FruitBowl contains apple and orange
    FruitBowl.contains = apple + orange
}

fact {
    // Exactly one FruitBowl
    lone FruitBowl
}