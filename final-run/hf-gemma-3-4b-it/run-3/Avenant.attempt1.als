signature Amendment, Modification, ModifiedEntity, Date

relation modifications {
    a : Amendment, m : Modification
}

relation modified_entity {
    m : Modification, e : ModifiedEntity
}

relation application_date {
    m : Modification, d : Date
}

fact {
    Amendment <-> modifications.a
    ModifiedEntity <-> modified_entity.m
    Date <-> application_date.d
    exactly one a
    every m in Modification discharges modified_entity.m
    every m in Modification discharges application_date.d
    every m in Modification in modifications.a
    every m in Modification discharges (modified_entity.m and application_date.d)
}