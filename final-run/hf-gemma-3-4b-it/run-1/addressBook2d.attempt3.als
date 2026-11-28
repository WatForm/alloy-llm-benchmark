```alloy
sig Target {
    Addr : set Cadrs,
    Name : set Cadrs
}

sig Cadrs {
    name : string
}

sig Book {
    addr : {Name : Target}
}

sig Alias {
    name : Name,
    target : Target
}

pred disjoint_addr_name {
    for x : Target
    select x in Target & (x.Addr | x.Name) = {}
}

pred all_addr_target {
    for x : Addr
    select x in Target & x in Target.Addr = true
}

pred all_name_target {
    for x : Name
    select x in Target & x in Target.Name = true
}

pred disjoint_addr_name2 {
    for x : Addr
    for y : Name
    x != y & x in Addr & y in Name & x.Name != y.Name
}

pred all_addr_name {
    for x : Addr
    for y : Name
    x.Name = y & x in Addr & y in Name
}

pred alias_partition {
    for a : Alias
    a.name in Name & a.target in Target
}

pred no_alias_self_reach {
    forall b : Book
    forall n : Name
    (b.addr[n] != n)
}

pred alias_one_step {
    forall a : Alias
    forall b : Book
    (b.addr[a.name] != a.target)
}
```