sig Amendment { modifications: Modification }
sig Modification { modified_entity: lone ModifiedEntity, application_date: lone Date }
sig ModifiedEntity {}
sig Date {}

fact {
    #Amendment = 1
    Modification in Amendment.modifications
    ModifiedEntity in Modification.modified_entity
    Date in Modification.application_date
    #Modification >= 1
    all m: Modification | m in Amendment.modifications implies m.modified_entity = 1 && m.application_date = 1
}