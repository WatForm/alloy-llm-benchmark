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

fact AtMostOneListing {
    all b: Book, n: b.entry | lone n.(b.listed)
}

fact LookupNameInEntry {
    all b: Book, n: Name | all x: Name | x in lookup[b, n] implies x in b.entry
}

fact NoNameInOwnLookup {
    all b: Book, n: b.entry | n not in lookup[b, n]
}