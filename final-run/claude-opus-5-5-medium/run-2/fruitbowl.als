abstract sig Fruit {}
abstract sig Color {}
abstract sig Quality {}
abstract sig Size {}

one sig RED, ORANGE extends Color {}
one sig Ripe, Juicy, Moldy, Brown, Organic extends Quality {}
one sig Large, Medium, Small extends Size {}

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