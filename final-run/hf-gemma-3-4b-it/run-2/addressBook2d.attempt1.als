```alloy
sig Target {
    addr : Name
    name : Name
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
    for x : Addr & y : Name in Target {
        x.val = y
    }
    for x : Addr & y : Name in Target {
        x.val != y
    }
}

pred all_addr_are_target {
    all addr : Addr | addr.val in Target
}

pred addr_and_name_disjoint {
    for x : Addr & y : Name in Target {
        x.val != y
    }
}

pred all_addr_and_name_in_target {
    for x : Addr & y : Name in Target {
        x.val = y
    }
}

pred alias_and_group_partition_name {
    all n : Name | n in (n.alias.alias_target as n.group.group_target)
}

pred book_has_addr {
    all b : Book | b.addr in Target
}

pred no_name_reaches_itself {
    all b : Book | all n : Name | b.addr != n -> ! (b.addr == b.addr.addr)
}

pred alias_maps_to_at_most_one_target {
    all a : Alias | all b : Book | a.alias_target = b.addr.val | count (a.alias_target) <= 1
}
```