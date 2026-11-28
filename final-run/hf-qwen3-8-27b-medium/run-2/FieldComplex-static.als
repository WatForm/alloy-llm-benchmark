sig Field {}

sig Game {
    where: one Field,
    when: one Date
}

sig Date {}

sig FieldComplex {
    schedule: Game
}

fact { #FieldComplex = 1 }

fact { some g: Game | g in FieldComplex.schedule or (g.where = none and g.when = none) }

fact { some g: Game | g not in FieldComplex.schedule or (one g.where and one g.when) }

fact { all g1, g2: Game | g1 != g2 => g1.where = g2.where => g1.when != g2.when }

fact { some g: Game | g not in FieldComplex.schedule }