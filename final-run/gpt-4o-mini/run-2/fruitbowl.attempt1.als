module fruitbowl

sig Fruit {
    apple: one Color,
    quality: one Quality,
    size: one Size
}

sig Color {}
sig Quality {}
sig Size {}

sig FruitBowl {
    contains: set Fruit
}

one sig apple extends Fruit {}
one sig orange extends Fruit {}

one sig RED extends Color {}
one sig ORANGE extends Color {}

one sig Ripe extends Quality {}
one sig Juicy extends Quality {}
one sig Moldy extends Quality {}
one sig Brown extends Quality {}
one sig Organic extends Quality {}

one sig Large extends Size {}
one sig Medium extends Size {}
one sig Small extends Size {}

fruitbowl: one FruitBowl {
    contains = apple + orange
}

apple.color = RED
orange.color = ORANGE

apple.quality in Quality
orange.quality in Quality

apple.size in Size
orange.size in Size