```alloy
sig Field {
    where : Field
}

sig Game {
    where : Field
    when : Date
    schedule : set Field
}

sig Date {}

sig FieldComplex {
    schedule : set Game
}

pred disjoint {
    f1 : Field, f2 : Field
    -> f1 != f2 and f1.where != f2.where
}

pred oneWhereOneWhen {
    g : Game
    -> g.where != none and g.when != none
}

pred someNotInSchedule {
    fc : FieldComplex
    -> exists g : Game
        g.schedule.contains(fc)
}

pred someWithWhereAndWhen {
    fc : FieldComplex
    -> exists g : Game
        g.schedule.contains(fc) and g.where != none and g.when != none
}

pred distinctWhere {
    g1 : Game, g2 : Game
    -> g1.where != g2.where
}
```