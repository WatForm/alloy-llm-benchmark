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
    all Book | (Book.oentry.() in Listing) and (Book.olisted.() in Listing)
}

fact {
    all Book, Name | (Book.olisted.Name) <= 1
}

fact {
    all Book, Name | if (Name in Book.oentry) then (Name in lookup(Book, Name)) else false
}

fact {
    all Book, Name | not (Name in lookup(Book, Name) and Name in Book.oentry)
}

sig lookup(Book, Name) where Name in Book.oentry {
    var listings : set Listing
    for listing in listings | listing in Book.olisted.Name
}
```