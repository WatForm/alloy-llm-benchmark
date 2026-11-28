sig Color {}
sig Quality {}
sig Size {}

sig Fruit {
  color: one Color,
  quality: one Quality,
  size: one Size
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

one sig FruitBowl {
  contains: set Fruit
}

fact FruitElements {
  Fruit = apple + orange
}

fact ColorElements {
  Color = RED + ORANGE
}

fact QualityElements {
  Quality = Ripe + Juicy + Moldy + Brown + Organic
}

fact SizeElements {
  Size = Large + Medium + Small
}

fact AppleColor {
  apple.color = RED
}

fact OrangeColor {
  orange.color = ORANGE
}

fact BowlContents {
  all b: FruitBowl | b.contains = apple + orange
}