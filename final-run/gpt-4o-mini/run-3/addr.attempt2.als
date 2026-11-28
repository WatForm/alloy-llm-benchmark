sig Listing {}

sig Address extends Listing {}

sig Name extends Listing {}

sig Book {
    entry: set Name,
    listed: Name -> lone set Listing
}

fact {
    all l: Listing | l in Address implies l !in Name
    all l: Listing | l in Name implies l !in Address

    all b: Book, n: b.entry | lone b.listed[n]

    all b: Book, n: Name | 
        (n in (b.listed[n])) implies (n in b.entry)

    all b: Book | 
        no (b.entry & (b.listed[n] for n: b.entry))
}