enum Fruit { apple, orange }
enum Color { RED, ORANGE }
enum Quality { Ripe, Juicy, Moldy, Brown, Organic }
enum Size { Large, Medium, Small }

one sig FruitBowl {}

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

    FruitBowl.contains = {apple, orange}
}