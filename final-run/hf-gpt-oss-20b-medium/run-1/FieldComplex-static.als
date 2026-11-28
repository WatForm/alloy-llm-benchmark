sig Field {}
sig Game {
    `where`: one Field
    `when`: one Date
}
sig Date {}
one sig FieldComplex {
    schedule: set Game
}
fact someGameInScheduleOrNoWhereNoWhen {
    some g: Game | g in FieldComplex.schedule or (no g.`where` and no g.`when`)
}
fact someGameNotInScheduleOrHasWhereWhen {
    some g: Game | g !in FieldComplex.schedule or (one g.`where` and one g.`when`)
}
fact uniquenessOfWhenPerWhere {
    all g1, g2: Game | g1 != g2 and g1.`where` = g2.`where` implies g1.`when` != g2.`when`
}
fact existNotInSchedule {
    some g: Game | g !in FieldComplex.schedule
}