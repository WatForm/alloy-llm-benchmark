abstract sig Fruit {}

abstract sig Color {}

abstract sig Quality {}

abstract sig Size {}

one sig apple, orange extends Fruit {}

one sig RED, ORANGE extends Color {}

one sig Ripe, Juicy, Moldy, Brown, Organic extends Quality {}

one sig Large, Medium, Small extends Size {}

one sig FruitBowl {
  contains: set Fruit
}

one sig apple_ extends Fruit {}

sig AppleAttrs {}

one sig Apple {
  color: one Color,
  quality: one Quality,
  size: one Size
}

fact AppleDescription {
  Apple.color = RED
}

one sig Orange {
  color: one Color,
  quality: one Quality,
  size: one Size
}

fact OrangeDescription {
  Orange.color = ORANGE
}

fact FruitBowlContents {
  FruitBowl.contains = apple + orange
}