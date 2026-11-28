sig A {}
sig B {}
sig C {}

r: A -> B -> C

fact total {
	all a: A | some b: B, c: C | r[a,b,c]
}