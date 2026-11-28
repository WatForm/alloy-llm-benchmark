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
    contents : set Fruit
}

relation contains {
    FruitBowl : Fruit
}

fact {
    Fruit.apple = "apple"
    Fruit.orange = "orange"
    Color.RED = "RED"
    Color.ORANGE = "ORANGE"
    Quality.Ripe = "Ripe"
    Quality.Juicy = "Juicy"
    Quality.Moldy = "Moldy"
    Quality.Brown = "Brown"
    Quality.Organic = "Organic"
    Size.Large = "Large"
    Size.Medium = "Medium"
    Size.Small = "Small"
}

fact {
    FruitBowl.contents = {Fruit.apple, Fruit.orange}
}

fact {
    Fruit.apple in Fruit.apple has color Color.RED
    Fruit.apple has quality Quality.Ripe
    Fruit.apple has size Size.Large

    Fruit.orange in Fruit.orange has color Color.ORANGE
    Fruit.orange has quality Quality.Juicy
    Fruit.orange has size Size.Medium
}