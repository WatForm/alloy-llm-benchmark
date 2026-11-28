sig Amendment {
    modifications: set Modification
}

sig Modification {
    modified_entity: ModifiedEntity
    application_date: Date
}

sig ModifiedEntity {}

sig Date {}

fact {
    #Amendment = 1
    #Modification >= 1
    Modification in Amendment.modifications
    ModifiedEntity in Modification.modified_entity
    Date in Modification.application_date
    all m: Modification | #m.modified_entity = 1
    all m: Modification | #m.application_date = 1
}