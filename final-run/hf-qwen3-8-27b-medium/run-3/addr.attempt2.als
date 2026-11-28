sig Listing {}
sig Address extends Listing {}
sig Name extends Listing {}

fact {
    Listing = Address + Name
}

sig Book {
    entry: Name,
    listed: Name -> Listing
}

fun lookup(b: Book, n: Name): Listing {
    n . (b.listed) . (b.listed)*
}

fact {
    all b: Book | dom b.listed <= b.entry
    all b: Book, n: Name | n in b.entry implies #(b.listed[n]) <= 1
    all b: Book, n: Name | lookup[b, n] & Name <= b.entry
    all b: Book, n: Name | n in b.entry implies n !in lookup[b, n]
}