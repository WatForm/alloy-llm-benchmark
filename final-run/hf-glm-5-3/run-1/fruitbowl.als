sig Fruit {
  color : one Color,
  quality : one Quality,
  size : one Size
}

one sig apple, orange extends Fruit {}

sig Color {}
one sig RED, ORANGE extends Color {}

sig Quality {}
one sig Ripe, Juicy, Moldy, Brown, Organic extends Quality {}

sig Size {}
one sig Large, Medium, Small extends Size {}

sig FruitBowl {
  contains : set Fruit
}

one sig TheFruitBowl extends FruitBowl {}

fact {
  apple.color = RED
  orange.color = ORANGE
  TheFruitBowl.contains = apple + orange
}