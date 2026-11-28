abstract sig Fruit {
    color: one Color
    quality: one Quality
    size: one Size
}

one sig FruitBowl {
    contains: set Fruit
}

sig apple extends Fruit {}
sig orange extends Fruit {}

sig Color {}
sig RED extends Color {}
sig ORANGE extends Color {}

sig Quality {}
sig Ripe extends Quality {}
sig Juicy extends Quality {}
sig Moldy extends Quality {}
sig Brown extends Quality {}
sig Organic extends Quality {}

sig Size {}
sig Large extends Size {}
sig Medium extends Size {}
sig Small extends Size {}

fact {
    disjoint Fruit, Color, Quality, Size
}

fact appleOrangeColors {
    apple.color = RED
    orange.color = ORANGE
}

fact bowlContents {
    FruitBowl.contains = apple + orange
}