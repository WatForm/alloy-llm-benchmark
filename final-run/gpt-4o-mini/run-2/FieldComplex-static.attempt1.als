sig Field {}

sig Game {
    where: lone Field,
    when: lone Date
}

sig Date {}

sig FieldComplex {
    schedule: set Game
}

fact {
    // Each element of "Game" has exactly one "where" value
    all g: Game | one g.where

    // Each element of "Game" has exactly one "when" value
    all g: Game | one g.when

    // There is exactly one element named "FieldComplex"
    lone FieldComplex

    // "FieldComplex" has a relation named "schedule" 
    // that matches "FieldComplex"es with "Game"s
    all fc: FieldComplex | some fc.schedule

    // There is some "Game" that is in the "schedule" of "FieldComplex"
    // or has no "where" value and no "when" value
    some g: Game | g in FieldComplex.schedule or (no g.where and no g.when)
    
    // There is some element of "Game" that is not in the "schedule" of "FieldComplex"
    some g: Game | g not in FieldComplex.schedule

    // For any two distinct elements of "Game",
    // if they have the same "where" value, 
    // then they have different "when" values
    all g1, g2: Game | g1 != g2 and g1.where = g2.where implies g1.when != g2.when
}