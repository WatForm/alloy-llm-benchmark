sig Amendment {
    modifications: set Modification
}

sig Modification {
    modified_entity: one ModifiedEntity,
    application_date: one Date
}

sig ModifiedEntity {}

sig Date {}

fact {
    one Amendment
    all m: Modification | m in Amendment.modifications
    all me: ModifiedEntity | me in Modification.modified_entity
    all d: Date | d in Modification.application_date
    some Modification
    all m: Modification | m in Amendment.modifications implies 
        (one m.modified_entity and one m.application_date)
}