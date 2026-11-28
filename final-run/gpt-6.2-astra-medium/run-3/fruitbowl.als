abstract sig Fruit {
  color: one Color,
  quality: one Quality,
  size: one Size
}

one sig apple extends Fruit {} {
  color = RED
}

one sig orange extends Fruit {} {
  color = ORANGE
}

abstract sig Color {}
one sig RED, ORANGE extends Color {}

abstract sig Quality {}
one sig Ripe, Juicy, Moldy, Brown, Organic extends Quality {}

abstract sig Size {}
one sig Large, Medium, Small extends Size {}

one sig FruitBowl {
  contains: set Fruit
} {
  contains = apple + orange
}