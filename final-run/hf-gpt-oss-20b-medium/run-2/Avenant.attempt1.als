module AmendmentModel

disj Amendment, Modification, ModifiedEntity, Date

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
    some Modification
    all m: Modification | m in Amendment.modifications
    all me: ModifiedEntity | some m: Modification | me = m.modified_entity
    all d: Date | some m: Modification | d = m.application_date
}