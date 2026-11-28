sig Field {}

sig Date {}

sig Game {
  where: Field,
  when: Date
}

one sig FieldComplex {
  schedule: set Game
}

fact someScheduledOrNoWhereWhen {
  some g: Game |
    g in FieldComplex.schedule or
    (no g.where and no g.when)
}

fact someUnscheduledOrOneWhereWhen {
  some g: Game |
    g not in FieldComplex.schedule or
    (one g.where and one g.when)
}

fact sameWhereImpliesDifferentWhen {
  all disj g1, g2: Game |
    g1.where = g2.where implies g1.when != g2.when
}

fact someGameNotScheduled {
  some g: Game |
    g not in FieldComplex.schedule
}