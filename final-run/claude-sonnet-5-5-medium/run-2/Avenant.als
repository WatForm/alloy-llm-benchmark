abstract sig Dummy {}

sig Amendment {
  modifications: set Modification
}

sig Modification {
  modified_entity: lone ModifiedEntity,
  application_date: lone Date
}

sig ModifiedEntity {}

sig Date {}

fact ExactlyOneAmendment {
  one Amendment
}

fact DisjointSets {
  no (Amendment & Modification)
  no (Amendment & ModifiedEntity)
  no (Amendment & Date)
  no (Modification & ModifiedEntity)
  no (Modification & Date)
  no (ModifiedEntity & Date)
}

fact EveryModificationInAmendment {
  all m: Modification | some a: Amendment | m in a.modifications
}

fact EveryModifiedEntityUsed {
  all e: ModifiedEntity | some m: Modification | e in m.modified_entity
}

fact EveryDateUsed {
  all d: Date | some m: Modification | d in m.application_date
}

fact SomeModifications {
  some modifications
}

fact AssociatedModificationsComplete {
  all m: Modification | (some a: Amendment | m in a.modifications) implies (one m.modified_entity and one m.application_date)
}