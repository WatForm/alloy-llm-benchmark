sig Amendment {}

sig Modification {
    modified_entity: one ModifiedEntity,
    application_date: one Date
}

sig ModifiedEntity {}

sig Date {}

one sig Amendment {
    modifications: set Modification
} {
    // Every Modification is in the set of modifications of some Amendment
    all m: Modification | m in modifications
}

some Modification {
    // Every ModifiedEntity is in the set of modified_entity of some Modification
    all m: Modification | m.modified_entity in ModifiedEntity
}

some Modification {
    // Every Date is in the set of application_date of some Modification
    all m: Modification | m.application_date in Date
}