sig A, B, C {}
sig r: A -> B -> C {}
assert total_r: all a: A | a.r != none