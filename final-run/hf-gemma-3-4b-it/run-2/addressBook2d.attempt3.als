```alloy
sig Target {
    Addr : Name
    Name : Name
}

sig Book {
    addr : Name
}

sig Addr {
    val : Target
}

sig Name {
    alias : Alias
    group : Group
}

sig Alias {
    alias_target : Target
}

sig Group {
    group_target : Target
}

pred disjoint_addr_name {
    all x : Addr, y : Name | x.val = y implies x != y
}

pred all_addr_are_target {
    all addr : Addr | addr.val in Target
}

pred addr_and_name_disjoint {
    all x : Addr, y : Name | x.val != y
}

pred all_addr_and_name_in_target {
    all x : Addr, y : Name | x.val = y and y in Target
}

pred alias_and_group_partition_name {
    all n : Name | n in (n.alias.alias_target as n.group.group_target)
}

pred book_has_addr {
    all b : Book | b.addr in Target
}

pred no_name_reaches_itself {
    all b : Book | all n : Name | b.addr != n implies b.addr.addr != n
}

pred alias_maps_to_at_most_one_target {
    all a : Alias | all b : Book | a.alias_target = b.addr.val implies count (a.alias_target) <= 1
}
```