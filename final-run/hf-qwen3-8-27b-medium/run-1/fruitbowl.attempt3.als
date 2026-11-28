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

fact { Fruit = apple + orange }
fact { Color = RED + ORANGE }
fact { Quality = Ripe + Juicy + Moldy + Brown + Organic }
fact { Size = Large + Medium + Small }

fact { apple != orange }
fact { RED != ORANGE }
fact { Ripe != Juicy && Ripe != Moldy && Ripe != Brown && Ripe != Organic && Juicy != Moldy && Juicy != Brown && Juicy != Organic && Moldy != Brown && Moldy != Organic && Brown != Organic }
fact { Large != Medium && Large != Small && Medium != Small }

fact { Fruit & Color = none && Fruit & Quality = none && Fruit & Size = none && Color & Quality = none && Color & Size = none && Quality & Size = none }
fact { FruitBowl & Fruit = none && FruitBowl & Color = none && FruitBowl & Quality = none && FruitBowl & Size = none }

fact { apple.color = RED }
fact { orange.color = ORANGE }
fact { #apple.quality = 1 }
fact { #orange.quality = 1 }
fact { #apple.size = 1 }
fact { #orange.size = 1 }
fact { FruitBowl.contains = apple + orange }