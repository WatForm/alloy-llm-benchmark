one sig "Amendment" { modifications: set "Modification" }

sig "Modification" {
  modified_entity: lone "ModifiedEntity",
  application_date: lone "Date"
}

sig "ModifiedEntity" {}

sig "Date" {}

fact {
  some Amendment.modifications
  all m: Amendment.modifications {
    one m.modified_entity
    one m.application_date
  }
  all e: ModifiedEntity | some m: Modification | e = m.modified_entity
  all d: Date | some m: Modification | d = m.application_date
}