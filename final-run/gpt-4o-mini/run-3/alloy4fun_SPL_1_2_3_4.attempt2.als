abstract sig StoredModel {} 
sig Link {} 
sig Command {} 
sig Instance {
    instanceOf: Command,
    model: set StoredModel,
    link: Link
}

sig Secret extends StoredModel {}

fact {
    // Relations
    derivationOf: StoredModel -> lone StoredModel
    public: StoredModel -> lone Link
    secret: StoredModel -> lone Link
    command: StoredModel -> lone Command

    // Constraints
    all s: StoredModel | (s in Secret implies (s.secret != none => s.public != none))
    all s: Secret | (s.secret != none implies some s2: StoredModel | s in derivationOf.*(s2))
    no s: StoredModel | s in derivationOf.*(s)

    all s: StoredModel | (s.public = none iff s.command != none)
    all i: Instance | i.model = StoredModel.command = i.instanceOf
    all c: Command | lone i: Instance | i.instanceOf = c
    all s: StoredModel | (s.secret = none => lone s2: StoredModel | s in derivationOf[s2])
}