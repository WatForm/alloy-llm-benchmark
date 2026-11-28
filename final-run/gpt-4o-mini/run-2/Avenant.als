sig Amendment {
    modifications: set Modification
}

sig Modification {
    modified_entity: one ModifiedEntity,
    application_date: one Date
}

sig ModifiedEntity {}

sig Date {}

one sig Amendment {}

some Modification {
    // Every Modification is in the set of modifications of some Amendment
    all m: Modification | m in Amendment.modifications
}

some Modification {
    // Every ModifiedEntity is in the set of modified_entity of some Modification
    all m: Modification | m.modified_entity in ModifiedEntity
}

some Modification {
    // Every Date is in the set of application_date of some Modification
    all m: Modification | m.application_date in Date
}

some Modification {
    // Every Modification associated with an Amendment has exactly one modified_entity and exactly one application_date
    all m: Modification | m.modified_entity in ModifiedEntity and m.application_date in Date
}