sig38 Listing has subclasses Address, Name.
abstract sig Listing {}
sig Address, Name extends Listing {}
sig Book {
    entry: set Name,
    listed: entry -> set Listing
}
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
}

fact {
	all b: Book, n: Name | (Name & lookup[b, n]) in b.entry
}

fact {
	all b: Book, n: b.entry | n not in lookup[b, n]
}