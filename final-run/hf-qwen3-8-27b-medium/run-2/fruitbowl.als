enum Fruit { apple, orange }
enum Color { RED, ORANGE }
enum Quality { Ripe, Juicy, Moldy, Brown, Organic }
enum Size { Large, Medium, Small }

one sig FruitBowl {}

sig contains {}
sig color {}
sig quality {}
sig size {}

fact {
    contains in FruitBowl -> Fruit
    color in Fruit -> Color
    quality in Fruit -> Quality
    size in Fruit -> Size

    apple.color = RED
    #apple.quality = 1
    #apple.size = 1

    orange.color = ORANGE
    #orange.quality = 1
    #orange.size = 1

    contains = FruitBowl.apple + FruitBowl.orange
}