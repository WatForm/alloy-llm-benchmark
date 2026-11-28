abstract sig Listing {}
sig Address extends Listing {}
sig Name extends Listing {}

sig Book {
	entry: set Name,
	listed: entry -> set Listing
}

fun lookup [b: Book, n: Name] : set Listing {
	n.^(b.listed)
}

fact {
	all b: Book, n: b.entry | lone b.listed[n]
	all b: Book, n: Name, l: lookup[b, n] | l in Name implies l in b.entry
	all b: Book | all n: b.entry | n not in lookup[b, n]
}