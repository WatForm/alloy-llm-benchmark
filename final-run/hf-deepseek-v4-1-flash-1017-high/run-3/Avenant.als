sig ModifiedEntity {}
sig Date {}
sig Modification {
  modified_entity: lone ModifiedEntity,
  application_date: lone Date
}
one sig Amendment {
  modifications: set Modification
}

fact {
  (all m: Modification | some a: Amendment | m in a.modifications) and
  (all e: ModifiedEntity | some m: Modification | e in m.modified_entity) and
  (all d: Date | some m: Modification | d in m.application_date) and
  (some modifications) and
  (all m: Modification |
    (some a: Amendment | m in a.modifications) implies
      (one m.modified_entity and one m.application_date))
}