abstract sig Listing {}

sig Address extends Listing {}

sig Name extends Listing {}

sig Book {
  entry: set Name,
  listed: Name -> Listing
}

fact {
  no (Listing & Book)
  no (Address & Name)
  all b: Book | b.listed in (b.entry -> Listing)
  all b: Book, n: b.entry | lone (n.(b.listed))
  all b: Book, s: Name, x: Name | x in s.^(b.listed) => x in b.entry
  all b: Book, n: b.entry | n not in n.^(b.listed)
}