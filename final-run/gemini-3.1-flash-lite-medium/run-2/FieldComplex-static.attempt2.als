sig Field {}
sig Game {}
sig Date {}

fact {
    no (Field & Game)
    no (Field & Date)
    no (Game & Date)
}

sig FieldComplex {
    schedule: set Game
}

fact {
    one FieldComplex
}

var where: Game -> set Field
var when: Game -> set Date

fact {
    all g: Game | (g in FieldComplex.schedule) => (one g.where and one g.when)
    some g: Game | g in FieldComplex.schedule or (no g.where and no g.when)
    some g: Game | g not in FieldComplex.schedule or (one g.where and one g.when)
    all g1, g2: Game | (g1 != g2 and one g1.where and one g2.where and g1.where = g2.where) => (one g1.when and one g2.when and g1.when != g2.when)
    some g: Game | g not in FieldComplex.schedule
}