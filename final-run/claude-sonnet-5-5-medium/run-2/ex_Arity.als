abstract sig Object {}
sig A extends Object {
	r: B -> C
}
sig B extends Object {}
sig C extends Object {}

fact {
	all a: A | one a.r
}