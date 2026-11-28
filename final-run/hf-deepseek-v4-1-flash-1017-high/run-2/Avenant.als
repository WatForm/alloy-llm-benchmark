sig ModifiedEntity {}
sig Date {}

some sig Modification {
  modified_entity: lone ModifiedEntity,
  application_date: lone Date
}

one sig Amendment {
  modifications: set Modification
}

fact { all m: Modification | some a: Amendment | m in a.modifications }
fact { all e: ModifiedEntity | some m: Modification | e in m.modified_entity }
fact { all d: Date | some m: Modification | d in m.application_date }
fact {
  all m: Modification |
    ((some a: Amendment | m in a.modifications) implies
      (one m.modified_entity and one m.application_date))
}