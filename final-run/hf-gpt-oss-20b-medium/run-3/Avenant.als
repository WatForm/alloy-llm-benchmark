sig Amendment { modifications: set Modification }
sig Modification {
    modified_entity: lone ModifiedEntity
    application_date: lone Date
}
sig ModifiedEntity {}
sig Date {}

fact {
    one Amendment
}

fact {
    some Modification
}

fact {
    all m: Modification | m in Amendment.modifications
}

fact {
    all e: ModifiedEntity | some m: Modification | e = m.modified_entity
}

fact {
    all d: Date | some m: Modification | d = m.application_date
}

fact {
    all m: Modification | (m in Amendment.modifications implies (one m.modified_entity and one m.application_date))
}