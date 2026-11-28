module AmendmentModel

disjoint Amendment, Modification, ModifiedEntity, Date

sig Amendment {
    modifications: set Modification
}

sig Modification {
    modified_entity: lone ModifiedEntity,
    application_date: lone Date
}

sig ModifiedEntity {}

sig Date {}

fact {
    one Amendment
    some Modification
    all m: Modification | m in Amendment.modifications
    all me: ModifiedEntity | some m: Modification | me = m.modified_entity
    all d: Date | some m: Modification | d = m.application_date
    all m: Amendment.modifications | one m.modified_entity and one m.application_date
}