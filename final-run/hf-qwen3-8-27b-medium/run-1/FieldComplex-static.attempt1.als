sig Field {} {}
sig Date {} {}
sig Game {
  where: one Field,
  when: one Date
} {}

one FieldComplex extends Field {
  schedule: set Game
} {}

fact c1 {
  some g: Game | g in FieldComplex.schedule || (g.where = none && g.when = none)
}

fact c2 {
  some g: Game | g !in FieldComplex.schedule || (#g.where = 1 && #g.when = 1)
}

fact c3 {
  all g1, g2: Game | g1 != g2 && g1.where = g2.where implies g1.when != g2.when
}

fact c4 {
  some g: Game | g !in FieldComplex.schedule
}