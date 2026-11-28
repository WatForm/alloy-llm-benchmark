sig Field {}

sig Date {}

sig Game {
  one `where`: Field
  one `when`: Date
}

one sig FieldComplex {
  schedule: set Game
}

disjoint Field, Game, Date

fact SomeGameInScheduleOrNoWhereNoWhen {
  some g: Game | (g in FieldComplex.schedule) or (no g.`where` and no g.`when`)
}

fact SomeNotInScheduleOrHasOneWhereAndWhen {
  some g: Game | (not (g in FieldComplex.schedule)) or (one g.`where` and one g.`when`)
}

fact DifferentWhenForSameWhere {
  all g1, g2: Game | (g1 != g2 and g1.`where` == g2.`where`) implies g1.`when` != g2.`when`
}

fact AtLeastOneNotInSchedule {
  some g: Game | not (g in FieldComplex.schedule)
}