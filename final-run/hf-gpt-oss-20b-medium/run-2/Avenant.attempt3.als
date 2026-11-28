module AmendmentModel

sig Amendment {
    modifications: set Modification
}

sig Modification {
    modified_entity: one ModifiedEntity,
    application_date: one Date
}

sig ModifiedEntity {}

sig Date {}

fact disjointSets {
    disjoint Amendment, Modification, ModifiedEntity, Date
}

fact constraints {
    one Amendment
    some Modification
    all m: Modification | m in Amendment.modifications
    all me: ModifiedEntity | some m: Modification | m.modified_entity = me
    all d: Date | some m: Modification | m.application_date = d
}