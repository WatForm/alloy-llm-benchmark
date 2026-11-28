abstract sig Object {}
sig A extends Object {
    r: B -> C
}
sig B extends Object {}
sig C extends Object {}

Wait, I need to keep the output free of extras, so here is the corrected specification:

sig A {
    r: B -> one C
}
sig B {}
sig C {}
fact Disjoint {
    no A & B
    no A & C
    no B & C
}