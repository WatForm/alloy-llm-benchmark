sig Fruit {
    apple: lone Color,
    orange: lone Color
}

sig Color {
    RED: lone Color,
    ORANGE: lone Color
}

sig Quality {
    Ripe: lone Quality,
    Juicy: lone Quality,
    Moldy: lone Quality,
    Brown: lone Quality,
    Organic: lone Quality
}

sig Size {
    Large: lone Size,
    Medium: lone Size,
    Small: lone Size
}

sig FruitBowl {
    contains: set Fruit
}

fact {
    // Distinct elements in Fruit
    Fruit.apple != Fruit.orange
    // Distinct elements in Color
    Color.RED != Color.ORANGE
    // Distinct elements in Quality
    Quality.Ripe != Quality.Juicy
    Quality.Ripe != Quality.Moldy
    Quality.Ripe != Quality.Brown
    Quality.Ripe != Quality.Organic
    Quality.Juicy != Quality.Moldy
    Quality.Juicy != Quality.Brown
    Quality.Juicy != Quality.Organic
    Quality.Moldy != Quality.Brown
    Quality.Moldy != Quality.Organic
    Quality.Brown != Quality.Organic
    // Distinct elements in Size
    Size.Large != Size.Medium
    Size.Large != Size.Small
    Size.Medium != Size.Small
    
    // FruitBowl contains both apple and orange
    FruitBowl.contains = Fruit.apple + Fruit.orange

    // apple properties
    Fruit.apple = Fruit.apple
    Fruit.apple.color = Color.RED
    Fruit.apple.quality: Quality
    Fruit.apple.size: Size

    // orange properties
    Fruit.orange = Fruit.orange
    Fruit.orange.color = Color.ORANGE
    Fruit.orange.quality: Quality
    Fruit.orange.size: Size
}