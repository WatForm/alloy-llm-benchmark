sig Date {}

sig ModifiedEntity {}

sig Modification {
    modified_entity: lone ModifiedEntity,
    application_date: lone Date
}

one sig Amendment {
    modifications: set Modification
}

fact {
    all m: Modification | m in Amendment.modifications
    all e: ModifiedEntity | e in Modification.modified_entity
    all d: Date | d in Modification.application_date
    some modifications
    all a: Amendment, m: a.modifications | one m.modified_entity and one m.application_date
}