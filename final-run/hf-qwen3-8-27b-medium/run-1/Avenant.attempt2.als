sig Amendment { modifications: Modification }
sig Modification { modified_entity: ModifiedEntity, application_date: Date }
sig ModifiedEntity {}
sig Date {}

fact { #Amendment = 1 }

fact { all m: Modification | #m.modified_entity <= 1 }

fact { all m: Modification | #m.application_date <= 1 }

fact { all m: Modification | m in Amendment.modifications }

fact { all e: ModifiedEntity | e in Modification.modified_entity }

fact { all d: Date | d in Modification.application_date }

fact { some Modification }

fact { all m: Modification | m in Amendment.modifications && #m.modified_entity = 1 && #m.application_date = 1 }