one sig Amendment {
  modifications: some Modification
}

sig Modification {
  modified_entity: one ModifiedEntity,
  application_date: one Date
}

sig ModifiedEntity {}

sig Date {}

fact {
  all me: ModifiedEntity | some m: Modification | me in m.modified_entity
  all d: Date | some m: Modification | d in m.application_date
  all m: Modification | m in Amendment.modifications
}