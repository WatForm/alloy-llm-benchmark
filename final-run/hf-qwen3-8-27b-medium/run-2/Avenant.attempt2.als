sig Amendment {
    modifications: set Modification
}

sig Modification {
    modified_entity: lone ModifiedEntity
    application_date: lone Date
}

sig ModifiedEntity

sig Date

fact {
    #Amendment = 1
    Modification != none
    Modification in Amendment.modifications
    ModifiedEntity in Modification.modified_entity
    Date in Modification.application_date
    Amendment.modifications => modified_entity != none
    Amendment.modifications => application_date != none
}