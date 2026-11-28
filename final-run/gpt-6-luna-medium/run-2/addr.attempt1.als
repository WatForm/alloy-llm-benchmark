abstract sig Listing {}
sig Address, Name extends Listing {}

sig Book {
  entry: set Name,
  listed: Name -> lone Listing
}

fact ListedDomain {
  all b: Book | b.listed in (b.entry -> Listing)
}

fun lookup[b: Book, n: Name]: set Listing {
  n.(^(b.listed))
}

fact LookupConstraints {
  all b: Book, n: b.entry |
    (lookup[b, n] & Name) in b.entry

  all b: Book, n: b.entry |
    no (b.entry & lookup[b, n])
}