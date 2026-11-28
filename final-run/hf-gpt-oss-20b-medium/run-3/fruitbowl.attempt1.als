abstract sig Fruit {
    color: one Color,
    quality: one Quality,
    size: one Size
}

abstract sig Color {}
abstract sig Quality {}
abstract sig Size {}

sig apple extends Fruit {}
sig orange extends Fruit {}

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

sig FruitBowl {
    contains: set Fruit
}

fact {
    one apple
    one orange
    disj apple, orange

    one RED
    one ORANGE
    disj RED, ORANGE

    one Ripe
    one Juicy
    one Moldy
    one Brown
    one Organic
    disj Ripe, Juicy, Moldy, Brown, Organic

    one Large
    one Medium
    one Small
    disj Large, Medium, Small

    one FruitBowl

    all b: FruitBowl | b.contains = apple + orange

    apple.color = RED
    orange.color = ORANGE
}