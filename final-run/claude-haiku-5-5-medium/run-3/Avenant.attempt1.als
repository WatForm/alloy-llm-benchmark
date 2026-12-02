module amendment_model

one sig Amendment {
  modifications: set Modification
}

sig Modification {
  modified_entity: lone ModifiedEntity,
  application_date: lone Date
}

sig ModifiedEntity {}

sig Date {}

fact {
  some Amendment.modifications
  Modification in Amendment.modifications
  ModifiedEntity in Modification.modified_entity
  Date in Modification.application_date
  all m: Amendment.modifications | one m.modified_entity and one m.application_date
}