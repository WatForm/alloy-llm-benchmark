```alloy
one sig Amendment {
  modifications: set Modification
}

sig Modification {
  modified_entity: lone ModifiedEntity,
  application_date: lone Date
}

sig ModifiedEntity {}

sig Date {}

fact EveryModificationInAmendment {
  Modification in Amendment.modifications
}

fact EveryModifiedEntityModified {
  ModifiedEntity in Modification.modified_entity
}

fact EveryDateApplied {
  Date in Modification.application_date
}

fact SomeModifications {
  some Amendment.modifications
}

fact AmendmentModificationsComplete {
  all m: Amendment.modifications | one m.modified_entity and one m.application_date
}
```