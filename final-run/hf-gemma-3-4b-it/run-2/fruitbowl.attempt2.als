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

var apple : Fruit
var orange : Fruit
var fruitBowl : FruitBowl

apple = {x | x.hasColor = Color.RED & x.hasQuality in Quality & x.hasSize in Size}
orange = {x | x.hasColor = Color.ORANGE & x.hasQuality in Quality & x.hasSize in Size}
fruitBowl = {fb | fb.contents = {apple, orange}}
```