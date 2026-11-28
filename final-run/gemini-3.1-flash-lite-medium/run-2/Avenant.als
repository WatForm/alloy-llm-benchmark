one sig Amendment {
  modifications: set Modification
}

sig Modification {
  modified_entity: one ModifiedEntity,
  application_date: one Date
}

sig ModifiedEntity {}

sig Date {}

fact {
  all m: Modification | some a: Amendment | m in a.modifications
  all me: ModifiedEntity | some m: Modification | m.modified_entity = me
  all d: Date | some m: Modification | m.application_date = d
}