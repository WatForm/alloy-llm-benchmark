```alloy
sig Field {
    schedule : set Game
}

sig Game {
    where : Field
    when : Date
}

sig Date {}

pred DistinctWhere {
    g1 : Game, g2 : Game
    -> where(g1) != where(g2)
}

pred ScheduleExists {
    fc : Field
    -> exists g : Game
        g.schedule.contains(fc)
}

pred NoWhereNoWhen {
    g : Game
    -> !where(g) and !when(g)
}

pred SomeGameNotInSchedule {
    -> exists g : Game
        !g.schedule.contains(FieldComplex)
}

pred SomeGameWithWhereAndWhen {
    -> exists g : Game
        g.schedule.contains(FieldComplex) and where(g) and when(g)
}

sig FieldComplex {}
```