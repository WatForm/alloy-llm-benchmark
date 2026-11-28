open

abstract sig Fruit {}
abstract sig Color {}
abstract sig Quality {}
abstract sig Size {}
one sig FruitBowl {}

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

sig contains: FruitBowl -> Fruit {}
sig color: Fruit -> Color {}
sig quality: Fruit -> Quality {}
sig size: Fruit -> Size {}

fact {
    apple.color = RED
    #apple.quality = 1
    #apple.size = 1
    orange.color = ORANGE
    #orange.quality = 1
    #orange.size = 1
    FruitBowl.contains = apple + orange
}