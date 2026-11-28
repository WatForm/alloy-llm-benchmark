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
    // Each Game has exactly one where value and one when value
    all g: Game | some g.where and some g.when

    // FieldComplex can have multiple Games but each is in schedule
    // At least one Game is in the schedule of FieldComplex or has no where or when
    some g: Game | g in FieldComplex.schedule or (no g.where and no g.when)

    // At least one Game is not in the schedule of FieldComplex
    some g: Game | not g in FieldComplex.schedule

    // Different Games with the same where must have different when values
    all g1, g2: Game | g1 != g2 && g1.where = g2.where implies g1.when != g2.when
}