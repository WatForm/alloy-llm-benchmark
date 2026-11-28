```alloy
sig Fruit {
    apple : String,
    orange : String
}

sig Color {
    RED : String,
    ORANGE : String
}

sig Quality {
    Ripe : String,
    Juicy : String,
    Moldy : String,
    Brown : String,
    Organic : String
}

sig Size {
    Large : String,
    Medium : String,
    Small : String
}

sig FruitBowl {
    contains : set Fruit
}

connectivity Fruit to FruitBowl {
    contains : rel
}

pred succ {
    inv Fruit.apple != null /\ Fruit.orange != null
    inv Color.RED != null /\ Color.ORANGE != null
    inv Quality.Ripe != null /\ Quality.Juicy != null /\ Quality.Moldy != null /\ Quality.Brown != null /\ Quality.Organic != null
    inv Size.Large != null /\ Size.Medium != null /\ Size.Small != null
    inv FruitBowl.contains.size() = 2
    inv FruitBowl.contains.elements.bv_all(f -> f.apple != null && f.orange != null)
    inv FruitBowl.contains.elements.bv_all(f -> f.apple != f.orange)
    inv FruitBowl.contains.elements.bv_all(f -> f.apple.color = Color.RED)
    inv FruitBowl.contains.elements.bv_all(f -> f.orange.color = Color.ORANGE)
    inv FruitBowl.contains.elements.bv_all(f -> f.apple.quality = Quality.Ripe)
    inv FruitBowl.contains.elements.bv_all(f -> f.orange.quality = Quality.Juicy)
    inv FruitBowl.contains.elements.bv_all(f -> f.apple.size = Size.Large)
    inv FruitBowl.contains.elements.bv_all(f -> f.orange.size = Size.Medium)
}
```