sig Field {}
sig Game {
    where: one Field,
    when: one Date
}
sig Date {}
sig FieldComplex {
    schedule: set Game
}
fact {
    one FieldComplex
}
fact {
    disjoint Field, Game, Date
}
fact {
    some g: Game | (g in FieldComplex.schedule) or (no g.where and no g.when)
}
fact {
    some g: Game | (g not in FieldComplex.schedule) or (one g.where and one g.when)
}
fact {
    all g1, g2: Game | g1 != g2 implies (g1.where = g2.where implies g1.when != g2.when)
}
fact {
    some g: Game | g not in FieldComplex.schedule
}