sig Field {}
sig Date {}
sig Game { where: lone Field, when: lone Date }
sig FieldComplex { schedule: Game }

{
  #FieldComplex = 1

  some g: Game | g in FieldComplex.schedule || (g.where = none && g.when = none)

  some g: Game | g !in FieldComplex.schedule || (g.where = some Field && g.when = some Date)

  all g1, g2: Game | g1 != g2 && g1.where = g2.where => g1.when != g2.when

  some g: Game | g !in FieldComplex.schedule
}