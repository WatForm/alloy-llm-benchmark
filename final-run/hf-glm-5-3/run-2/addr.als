abstract sig Listing { }

sig Address, Name extends Listing { }

sig Book {
  entry: set Name,
  listed: Name -> set Listing
}

fun lookup[b: Book, n: Name]: set Listing {
  n.^(b.listed)
}

fact bookConstraints {
  all b: Book | b.listed in b.entry -> Listing
  all b: Book, n: b.entry | lone b.listed[n]
  all b: Book, n: b.entry | n not in lookup[b, n]
  all b: Book, n: Name, m: Name | m in lookup[b, n] implies m in b.entry
}