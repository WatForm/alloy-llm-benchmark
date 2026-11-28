sig Fruit {}
sig Color {}
sig Quality {}
sig Size {}

one apple, orange: Fruit {}
one RED, ORANGE: Color {}
one Ripe, Juicy, Moldy, Brown, Organic: Quality {}
one Large, Medium, Small: Size {}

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