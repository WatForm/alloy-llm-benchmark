sig A, B, C {}
sig r {}
fact r_type { r in A -> B.C }
fact r_total { all a: A | some a.r }