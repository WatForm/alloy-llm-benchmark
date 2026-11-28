sig Field {}
sig Game {
    where: one Field,
    when: one Date
}
sig Date {}

fact DisjointSets {
    no Field & Game
    no Field & Date
    no Game & Date
}

one sig FieldComplex {
    schedule: set Game
}

fact SomeScheduledOrWithoutWhereAndWhen {
    some g: Game | g in FieldComplex.schedule or (no g.where and no g.when)
}

fact SomeUnscheduledOrWithWhereAndWhen {
    some g: Game | g not in FieldComplex.schedule or (one g.where and one g.when)
}

fact SameFieldDifferentDates {
    all disj g1, g2: Game |
        g1.where = g2.where implies g1.when != g2.when
}

fact SomeGameNotScheduled {
    some g: Game | g not in FieldComplex.schedule
}