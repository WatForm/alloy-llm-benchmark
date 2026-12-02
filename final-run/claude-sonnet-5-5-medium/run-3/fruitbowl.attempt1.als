abstract sig Fruit {}
one sig apple extends Fruit {
    color: one Color,
    quality: one Quality,
    size: one Size
}
one sig orange extends Fruit {
    color: one Color,
    quality: one Quality,
    size: one Size
}

abstract sig Color {}
one sig RED, ORANGE extends Color {}

abstract sig Quality {}
one sig Ripe, Juicy, Moldy, Brown, Organic extends Quality {}

abstract sig Size {}
one sig Large, Medium, Small extends Size {}

one sig FruitBowl {
    contains: set Fruit
}

fact AppleColor {
    apple.color = RED
}

fact OrangeColor {
    orange.color = ORANGE
}

fact BowlContents {
    FruitBowl.contains = apple + orange
}