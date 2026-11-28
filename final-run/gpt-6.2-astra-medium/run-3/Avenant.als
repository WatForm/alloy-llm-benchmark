one sig Amendment {
    modifications: set Modification
}

sig Modification {
    modified_entity: lone ModifiedEntity,
    application_date: lone Date
}

sig ModifiedEntity {}
sig Date {}

fact {
    Modification = Amendment.modifications
    ModifiedEntity = Modification.modified_entity
    Date = Modification.application_date

    some Amendment.modifications
    all m: Amendment.modifications | {
        one m.modified_entity
        one m.application_date
    }
}