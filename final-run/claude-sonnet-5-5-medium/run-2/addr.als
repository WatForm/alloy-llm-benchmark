abstract sig Listing {}
sig Address extends Listing {}
sig Name extends Listing {}

sig Book {
    entry: set Name,
    listed: entry -> set Listing
}

fun lookup[b: Book, n: Name]: set Listing {
    n.^(b.listed)
}

fact AtMostOneListing {
    all b: Book, n: b.entry | lone b.listed[n]
}

fact NameInLookupIsEntry {
    all b: Book, n: Name, m: Name | m in lookup[b, n] implies m in b.entry
}

fact NoNameInOwnLookup {
    all b: Book, n: b.entry | n not in lookup[b, n]
}