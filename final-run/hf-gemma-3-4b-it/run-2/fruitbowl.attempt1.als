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
    contents : set Fruit
}

connect Fruit to Color {
    hasColor : Fruit -> Color
}

connect Fruit to Quality {
    hasQuality : Fruit -> Quality
}

connect Fruit to Size {
    hasSize : Fruit -> Size
}

connect FruitBowl to Fruit {
    contains : FruitBowl -> Fruit
}

var apples : Fruit
var oranges : Fruit
var fruitBowls : FruitBowl

lemma apples_count : count(apples) = 2

lemma oranges_count : count(oranges) = 2

lemma fruit_bowl_contents : contents(fruitBowls) = {apples, oranges}

lemma apple_color : each apple in apples implies apples.hasColor = Color.RED

lemma orange_color : each orange in oranges implies oranges.hasColor = Color.ORANGE

lemma apple_quality : each apple in apples implies apples.hasQuality in Quality

lemma orange_quality : each orange in oranges implies oranges.hasQuality in Quality

lemma apple_size : each apple in apples implies apples.hasSize in Size

lemma orange_size : each orange in oranges implies oranges.hasSize in Size
```