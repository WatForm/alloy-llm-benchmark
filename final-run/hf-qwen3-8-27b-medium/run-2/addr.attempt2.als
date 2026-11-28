abstract sig Listing {}
sig Address extends Listing {}
sig Name extends Listing {}

sig Book {
    entry: Name,
    listed: Name -> Listing
}

fact { Listing = Address + Name }

fact { all b: Book | b.listed.this <= b.entry }

fact { all b: Book, n: b.entry | #b.listed.n <= 1 }

fun lookup(b: Book, n: Name): set Listing = n . (b.listed^+)

fact { all b: Book, n: Name | lookup(b, n) & Name <= b.entry }

fact { all b: Book, n: b.entry | n !in lookup(b, n) }