abstract sig Color {}
one sig RED, ORANGE extends Color {}

abstract sig Quality {}
one sig Ripe, Juicy, Moldy, Brown, Organic extends Quality {}

abstract sig Size {}
one sig Large, Medium, Small extends Size {}

abstract sig Fruit {}

one sig apple extends Fruit {
    color: one Color,
    quality: one Quality,
    size: one Size
} {
    color = RED
}

one sig orange extends Fruit {
    color: one Color,
    quality: one Quality,
    size: one Size
} {
    color = ORANGE
}

one sig FruitBowl {
    contains: set Fruit
}

fact {
    FruitBowl.contains = apple + orange
}