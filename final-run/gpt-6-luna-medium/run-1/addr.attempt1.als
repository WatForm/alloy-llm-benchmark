abstract sig Listing {}
sig Address, Name extends Listing {}

sig Book {
  entry: set Name,
  listed: Name -> lone Listing
}

fact {
  all b: Book | b.listed in b.entry -> Listing
  all b: Book, n: b.entry | lone n.(b.listed)
  all b: Book, n: Name, m: Name |
    m in n.^(b.listed) implies m in b.entry
  all b: Book, n: b.entry |
    n not in n.^(b.listed)
}