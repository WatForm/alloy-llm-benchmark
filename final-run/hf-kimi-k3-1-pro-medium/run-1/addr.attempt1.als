abstract sig Listing {}
sig Address, Name extends Listing {}

sig Book {
  entry: set Name,
  listed: entry -> set Listing
} {
  all n: entry | lone listed[n]
}

fun lookup[b: Book, n: Name]: set Listing {
  n.^(b.listed)
}

fact {
  all b: Book, n: Name |
    n in lookup[b, n] implies n in b.entry
}

fact {
  all b: Book, n: b.entry |
    n not in lookup[b, n]
}