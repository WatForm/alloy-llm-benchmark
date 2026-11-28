sig Field {}
sig Game {
  where: set Field,
  when: set Date
}
sig Date {}

one sig FieldComplex {
  schedule: set Game
}

fact {
  all g: Game | #g.where = 1
  all g: Game | #g.when = 1
  all g: Game | g.where in Field
  all g: Game | g.when in Date
  no Field & Game
  no Field & Date
  no Game & Date
  some g: Game | g in FieldComplex.schedule or (no g.where and no g.when)
  some g: Game | g not in FieldComplex.schedule or (#g.where = 1 and #g.when = 1)
  all g1, g2: Game | (g1 != g2 and g1.where = g2.where) => g1.when != g2.when
  some g: Game | g not in FieldComplex.schedule
}