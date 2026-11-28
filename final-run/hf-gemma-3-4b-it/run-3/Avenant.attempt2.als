```alloy
signature Amendment, Modification, ModifiedEntity, Date

fact {
    # There are four disjoint sets called "Amendment", "Modification", "ModifiedEntity", and "Date".
    Amendment <-> {a : Amendment}
    Modification <-> {m : Modification}
    ModifiedEntity <-> {e : ModifiedEntity}
    Date <-> {d : Date}

    # There is exactly one "Amendment".
    exactly one a : Amendment

    # It is linked to a set of "Modification" elements in a relation called "modifications".
    modifications { a, m : Modification }

    # Every "Modification" is related to at most one "ModifiedEntity" through the relation "modified_entity".
    every m : Modification discharges modified_entity.m

    # Every modification has at most one "application_date".
    every m : Modification discharges application_date.d

    # Every "Modification" is in the set of "modifications" of some "Amendment".
    every m : Modification in modifications.a

    # Every "ModifiedEntity" is in the set of "modified_entity" of some "Modification".
    every m : Modification discharges modified_entity.m

    # Every "Date" is in the set of "application_date"s of some "Modification".
    every m : Modification discharges application_date.d

    # There are some "modifications". Every "Modification" associated with an "Amendment" has exactly one "modified_entity" and exactly one "application_date".
    every m : Modification in modifications discharges (modified_entity.m and application_date.d)
}
```