sig B {}

sig C {}

sig A {
	r: B -> C
}

fact {
	all a: A | a.r in B -> one C
}