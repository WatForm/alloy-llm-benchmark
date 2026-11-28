abstract sig Listing {}

sig Address, Name extends Listing {}

sig Book {
  entry: set Name,
  listed: Name -> lone Listing
}

fun lookup[b: Book, n: Name]: set Listing {
  n.^(b.listed)
}

fact {
  all b: Book {
    b.listed.Listing in b.entry
    all n: Name | lookup[b, n] & Name in b.entry
    all n: b.entry | n not in lookup[b, n]
  }
}