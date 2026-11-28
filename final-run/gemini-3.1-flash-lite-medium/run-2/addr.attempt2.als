abstract sig Listing {}
sig Address extends Listing {}
sig Name extends Listing {}
sig Book {
  entry: set Name,
  listed: Name -> set Listing
}

fact BookConstraints {
  all b: Book, n: b.entry | lone b.listed[n]
  all b: Book, n: b.entry, res: n.^(b.listed) | res in Name implies res in b.entry
  all b: Book, n: b.entry | n not in n.^(b.listed)
}