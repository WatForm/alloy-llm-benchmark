abstract sig Listing {}

sig Address extends Listing {}

sig Name extends Listing {}

sig Book {
    entry: set Name,
    listed: entry set -> set Listing
}

fun lookup[b: Book, n: Name]: set Listing {
    n.^(b.listed)
}

fact listedAtMostOne {
    all b: Book, n: b.entry | lone n.(b.listed)
}

fact lookupNameInEntry {
    all b: Book, n: Name, x: Name | x in lookup[b, n] implies x in b.entry
}

fact noNameInOwnLookup {
    all b: Book, n: b.entry | n not in lookup[b, n]
}