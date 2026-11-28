```alloy
sig Field {
    value : Field
}

sig Game {
    where : Field
    when : Date
    schedule : set FieldComplex
}

sig Date {}

sig FieldComplex {
    games : set Game
}

run {
    g : Game | g.where != null
}

run {
    g : Game | g.where = null and g.when = null
}

run {
    g1 : Game, g2 : Game | g1.where == g2.where implies g1.when != g2.when
}

run {
    g : Game | g.schedule.size = 0
}

run {
    g : Game | g.schedule.size >= 1
}
```