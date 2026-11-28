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
    all m: Modification | m in Amendment.modifications
    all m: Modification | m.modified_entity in ModifiedEntity
    all m: Modification | m.application_date in Date
    some Modification
    all m: Modification | m in Amendment.modifications implies 
        (one m.modified_entity and one m.application_date)
}