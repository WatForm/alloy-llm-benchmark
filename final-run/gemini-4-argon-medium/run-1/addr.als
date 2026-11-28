abstract sig Listing {}
sig Address, Name extends Listing {}

sig Book {
    entry: set Name,
    listed: entry -> set Listing
}

fun lookup [b: Book, n: Name] : set Listing {
    n.^(b.listed)
}

fact {
    all b: Book, n: b.entry | lone b.listed[n]
    all b: Book, n: Name | all m: lookup[b, n] & Name | m in b.entry
    all b: Book, n: b.entry | n not in lookup[b, n]
}