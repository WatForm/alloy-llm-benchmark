```alloy
sig Fruit {
    apple : String
    orange : String
}

sig Color {
    RED : String
    ORANGE : String
}

sig Quality {
    Ripe : String
    Juicy : String
    Moldy : String
    Brown : String
    Organic : String
}

sig Size {
    Large : String
    Medium : String
    Small : String
}

sig FruitBowl {
    contains : set Fruit
}

fact {
    Fruit.apple != Fruit.orange
    Color.RED != Color.ORANGE
    Quality.Ripe != Quality.Juicy != Quality.Moldy != Quality.Brown != Quality.Organic
    Size.Large != Size.Medium != Size.Small
}

pred {
    inv Fruit.apple != null /\ Fruit.orange != null
    inv Color.RED != null /\ Color.ORANGE != null
    inv Quality.Ripe != null /\ Quality.Juicy != null /\ Quality.Moldy != null /\ Quality.Brown != null /\ Quality.Organic != null
    inv Size.Large != null /\ Size.Medium != null /\ Size.Small != null
}

fact {
    FruitBowl.contains.size() = 2
}

fact {
    FruitBowl.contains.elements.bv_all(f -> f.apple != null && f.orange != null)
}

fact {
    FruitBowl.contains.elements.bv_all(f -> f.apple != f.orange)
}

fact {
    FruitBowl.contains.elements.bv_all(f -> f.apple.color = Color.RED)
    FruitBowl.contains.elements.bv_all(f -> f.orange.color = Color.ORANGE)
    FruitBowl.contains.elements.bv_all(f -> f.apple.quality = Quality.Ripe)
    FruitBowl.contains.elements.bv_all(f -> f.orange.quality = Quality.Juicy)
    FruitBowl.contains.elements.bv_all(f -> f.apple.size = Size.Large)
    FruitBowl.contains.elements.bv_all(f -> f.orange.size = Size.Medium)
}
```