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
    for g1 in Game, g2 in Game {
        if g1.where == g2.where then
            g1.when != g2.when
    }
}

run DistinctWhere

sig FieldComplex {
    games : set Game
}

inv FieldComplex.games.size >= 0
inv FieldComplex.games.size <= 100

run FieldComplex.games.size >= 1
run FieldComplex.games.size <= 100

rule FieldComplexSchedule {
    f : FieldComplex
    g : Game
    requires g in f.games
    ensures f.games = g :: {g}
}
```