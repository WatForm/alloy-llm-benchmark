sig Amendment {
  modifications: set Modification
}

sig Modification {
  modified_entity: lone ModifiedEntity
  application_date: lone Date
}

sig ModifiedEntity {}

sig Date {}

fact oneAmendment {
  one Amendment
}

fact modsExist {
  some Amendment.modifications
}

fact modsInAmendment {
  all m: Modification | m in Amendment.modifications
}

fact eachModHasEntityAndDate {
  all m: Amendment.modifications |
    one m.modified_entity and
    one m.application_date
}

fact modifiedEntitiesCovered {
  all e: ModifiedEntity |
    e in Amendment.modifications.modified_entity
}

fact datesCovered {
  all d: Date |
    d in Amendment.modifications.application_date
}