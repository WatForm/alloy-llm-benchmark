abstract sig Field {}

abstract sig Game {
    where: Field,
    when: Date
}

abstract sig Date {}

one sig FieldComplex {
    schedule: set Game
}

fact {
    // Each Game has exactly one "where" value
    all g: Game | one g.where

    // Each Game has exactly one "when" value
    all g: Game | one g.when

    // There is some Game in the schedule of FieldComplex or has no where and no when
    some g: Game | (g in FieldComplex.schedule) or (g.where = no Field and g.when = no Date)

    // There is some Game not in the schedule of FieldComplex or has exactly one where and when
    some g: Game | (g not in FieldComplex.schedule) or (one g.where and one g.when)

    // For any two distinct Games, if they have the same where, then they have different when
    all g1, g2: Game | g1 != g2 && g1.where = g2.where implies g1.when != g2.when

    // There exists at least one Game not in the schedule of FieldComplex
    some g: Game | g not in FieldComplex.schedule
}