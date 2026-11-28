```alloy
sig Address {
    var id : down {
    }
}

sig Name {
    var id : down {
    }
}

sig Listing extends Address, Name {
    var id : down {
    }
}

sig Book {
    var id : down {
    }
    oentry : set Name
    olisted : map Name -> Listing
}

reexports {Address, Name, Listing, Book}

fact {
    all Listing in Listing | Listing in {Address, Name}
}

fact {
    all Book | Book.oentry.() is Listing or Book.oentry.() is Name
}

fact {
    all Book | Book.olisted.() is Listing
}

fact {
    all Book, Name | (Book.olisted.Name) <= 1
}

fact {
    all Book, Name | if Book.oentry.contains(Name) then (lookup(Book, Name).() is Listing) else false
}

fact {
    all Book, Name | if (lookup(Book, Name).() in Listing) then (Name in Book.oentry) else false
}
```