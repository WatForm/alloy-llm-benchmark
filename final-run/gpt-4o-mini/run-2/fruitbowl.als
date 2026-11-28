module fruitbowl

sig Fruit {
    color: one Color,
    quality: one Quality,
    size: one Size
}

one sig apple extends Fruit {}
one sig orange extends Fruit {}

sig Color {}
one sig RED extends Color {}
one sig ORANGE extends Color {}

sig Quality {}
one sig Ripe extends Quality {}
one sig Juicy extends Quality {}
one sig Moldy extends Quality {}
one sig Brown extends Quality {}
one sig Organic extends Quality {}

sig Size {}
one sig Large extends Size {}
one sig Medium extends Size {}
one sig Small extends Size {}

sig FruitBowl {
    contains: set Fruit
}

one sig fb extends FruitBowl {}

fact {
    fb.contains = apple + orange
    apple.color = RED
    orange.color = ORANGE

    apple.quality in Quality
    orange.quality in Quality

    apple.size in Size
    orange.size in Size
}