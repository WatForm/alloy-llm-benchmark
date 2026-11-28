```alloy
sig Field {
    schedule : set Game
}

sig Game {
    where : Field
    when : Date
}

sig Date {}

pred disjoint {
    Field != Game /\ Field != Date
}

pred one_where {
    forall g : Game | g.where != {}
}

pred one_when {
    forall g : Game | g.when != {}
}

pred schedule_fieldcomplex {
    select f : Field | some g : Game | f.schedule.contains(g)
}

pred no_where_when {
    exists g : Game | g.where == {} /\ g.when == {}
}

pred some_not_in_schedule {
    exists g : Game | not (schedule_fieldcomplex(g))
}

pred some_in_schedule {
    exists g : Game | schedule_fieldcomplex(g)
}

pred same_where_diff_when {
    forall g1 : Game /\ g2 : Game | g1.where == g2.where => g1.when != g2.when
}

pred at_least_one_not_in_schedule {
    exists g : Game | not (schedule_fieldcomplex(g))
}
```