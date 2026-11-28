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
  all m: Modification | m in Amendment.modifications
  all e: ModifiedEntity | some m: Modification | e in m.modified_entity
  all d: Date | some m: Modification | d in m.application_date
  some Amendment.modifications
  all m: Amendment.modifications {
    one m.modified_entity
    one m.application_date
  }
}