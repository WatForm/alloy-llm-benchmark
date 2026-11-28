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

fact {
  all b: Book | all n: b.entry | lone n.(b.listed)
}

fact {
  all b: Book, n: Name, l: Name | l in lookup[b, n] implies l in b.entry
}

fact {
  all b: Book | all n: b.entry | n not in lookup[b, n]
}