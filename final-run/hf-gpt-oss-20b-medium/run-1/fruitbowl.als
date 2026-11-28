abstract sig Color {}
abstract sig Quality {}
abstract sig Size {}

sig RED extends Color {}
sig ORANGE extends Color {}

sig Ripe extends Quality {}
sig Juicy extends Quality {}
sig Moldy extends Quality {}
sig Brown extends Quality {}
sig Organic extends Quality {}

sig Large extends Size {}
sig Medium extends Size {}
sig Small extends Size {}

abstract sig Fruit {
    color: one Color
    quality: one Quality
    size: one Size
}

sig apple extends Fruit {}
sig orange extends Fruit {}

one sig FruitBowl {
    contains: set Fruit
}

fact disjointSets {
    disjoint Fruit, Color, Quality, Size
}

fact appleOrangeColors {
    apple.color = RED
    orange.color = ORANGE
}

fact bowlContents {
    FruitBowl.contains = apple + orange
}