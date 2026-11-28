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

enum Color { RED, ORANGE }

enum Quality { Ripe, Juicy, Moldy, Brown, Organic }

enum Size { Large, Medium, Small }

one sig FruitBowl {
  contains: set Fruit
} {
  contains = apple + orange
}