sig Field {}
sig Date {}
sig Game { where: lone Field, when: lone Date }
one sig FieldComplex { schedule: Game }

fact {
  some g: Game | g in FieldComplex.schedule || (g.where = none && g.when = none)

  some g: Game | g !in FieldComplex.schedule || (g.where = one Field && g.when = one Date)

  all g1, g2: Game | g1 != g2 && g1.where = g2.where => g1.when != g2.when

  some g: Game | g !in FieldComplex.schedule
}