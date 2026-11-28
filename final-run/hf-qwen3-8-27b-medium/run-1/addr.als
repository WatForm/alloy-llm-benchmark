sig Listing {}
sig Address extends Listing {}
sig Name extends Listing {}
sig Book {
    entry: Name,
    listed: Name -> Listing
}

fun lookup(b: Book, n: Name): Listing = n . (b.listed . (b.listed) *)

fact {
    Listing = Address + Name
    all b: Book | b.listed: b.entry -> Listing
    all b: Book, n: b.entry | #b.listed[n] <= 1
    all b: Book, n: Name, m: Name | m in lookup(b, n) implies m in b.entry
    all b: Book, n: b.entry | n not in lookup(b, n)
}