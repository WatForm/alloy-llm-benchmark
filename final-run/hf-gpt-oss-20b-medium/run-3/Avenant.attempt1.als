sig Amendment { modifications: set Modification }
sig Modification {
    modified_entity: one ModifiedEntity
    application_date: one Date
}
sig ModifiedEntity {}
sig Date {}

fact {
    one Amendment
    some Modification
}
fact {
    all m:Modification | m in Amendment.modifications
}
fact {
    all e:ModifiedEntity | some m:Modification | e = m.modified_entity
}
fact {
    all d:Date | some m:Modification | d = m.application_date
}