abstract sig Listing {}
sig Address extends Listing {}
sig Name extends Listing {}

sig Book {
  entry: set Name,
  listed: Name -> lone Listing
}

fact {
  all b: Book | b.listed in (b.entry -> Listing)
  all b: Book, n: Name, x: Name |
    (x in n.(^(b.listed))) implies (x in b.entry)
  all b: Book, n: Name |
    (n in b.entry) implies (n not in n.(^(b.listed)))
}