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
  all m: Modification | some a: Amendment | m in a.modifications
}

fact EveryModifiedEntityModified {
  all e: ModifiedEntity | some m: Modification | e in m.modified_entity
}

fact EveryDateApplied {
  all d: Date | some m: Modification | d in m.application_date
}

fact SomeModifications {
  some Amendment.modifications
}

fact AmendmentModificationsComplete {
  all m: Amendment.modifications | one m.modified_entity and one m.application_date
}
```