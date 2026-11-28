```alloy
sig Amendment {
    modifications : set Modification
}

sig Modification {
    modified_entity : set ModifiedEntity
    application_date : set Date
}

sig ModifiedEntity {}

sig Date {}

inv disjoint {Amendment, Modification, ModifiedEntity, Date}

fact exactlyOneAmendment {
    amendment = one Amendment
}

fact amendmentsHaveModifications {
    amendment in Amendment implies amendment.modifications.size = 1
}

fact modificationsHaveModifiedEntity {
    Modification in Modification implies Modification.modified_entity.size = 1
}

fact modificationsHaveApplicationDate {
    Modification in Modification implies Modification.application_date.size = 1
}

fact modificationHasAmendment {
    Modification in Modification implies some amendment in Modification.modifications
}

fact modifiedEntityInModification {
    ModifiedEntity in Modification.modified_entity
}

fact dateInModification {
    Date in Modification.application_date
}
```