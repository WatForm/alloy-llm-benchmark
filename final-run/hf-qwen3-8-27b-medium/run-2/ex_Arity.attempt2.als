sig A, B, C {}
sig r: A -> (B -> C) {}
fact total_r: all a: A | some a.r && #a.r <= 1