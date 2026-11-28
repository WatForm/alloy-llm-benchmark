disj sig Amendment, Modification, ModifiedEntity, Date {}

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
  all m: Modification | m in Amendment.modifications
  all me: ModifiedEntity | some m: Modification | m.modified_entity = me
  all d: Date | some m: Modification | m.application_date = d
}