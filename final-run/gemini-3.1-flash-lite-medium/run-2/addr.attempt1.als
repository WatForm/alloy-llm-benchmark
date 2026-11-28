abstract sig Listing {}
sig Address extends Listing {}
sig Name extends Listing {}
sig Book {
  entry: set Name,
  listed: Name -> set Listing
} {
  all n: Name | n in listed.Listing implies n in entry
}
all b: Book, n: b.entry | lone n.(b.listed)
all b: Book, n: b.entry | all res: n.^(b.listed) | res in Name implies res in b.entry
all b: Book, n: b.entry | n not in n.^(b.listed)