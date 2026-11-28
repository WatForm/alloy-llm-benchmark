```alloy
sig Target {
    addr : Name
    name : Name
}

sig Book {
    addr : Name
}

sig Addr {
    val : Name
}

sig Name {
    alias : Alias
    group : Group
}

sig Alias {
    aliasName : Name
}

sig Group {
    groupName : Name
}

pred disjoint {
    forall x : Target+
    forall y : Target+
    x != y
    x.addr != y.addr
}

pred allAddrAreTarget {
    forall addr : Addr
    addr in Target
}

pred addrAndNameDisjoint {
    forall addr : Addr
    forall name : Name
    addr != name
}

pred addrAndNameContainAllTarget {
    forall addr : Addr
    forall name : Name
    addr in Target implies name in Target
}

pred twoSets {
    let T := Target+
    let A := Alias+
    let G := Group+
    let N := Name+
    T.size = 2
    A.size = 2
    G.size = 2
    N.size = 4
}

pred bookAndName {
    forall book : Book
    forall name : Name
    book.addr = name
}

pred noSelfReach {
    forall book : Book
    forall name : Name
    name != book.addr
    not (exists x : Name
            (book.addr.alias in A and x = book.addr)
            (x = name))
}

pred aliasToAtMostOneTarget {
    forall alias : Alias
    forall book : Book
    alias.aliasName != book.addr
    book.addr in Target
}
```