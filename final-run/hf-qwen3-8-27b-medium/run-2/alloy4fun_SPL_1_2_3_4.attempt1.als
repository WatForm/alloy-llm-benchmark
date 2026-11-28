sig StoredModel {
    derivationOf: lone StoredModel,
    public: lone Link,
    secret: lone Link,
    command: lone Command
}

sig Secret extends StoredModel {}

sig Link {}

sig Command {}

sig Instance {
    instanceOf: Command,
    model: set StoredModel,
    link: Link
}

fact {
    all l: Link | #({s: StoredModel | l in s.public} + {s: StoredModel | l in s.secret} + {i: Instance | l in i.link}) = 1
}

fact {
    all s: StoredModel | s.secret != none => s in Secret
}

fact {
    all s: Secret | s.secret != none => s.public != none
}

fact {
    all s: Secret | s.public != none => s.secret != none || some t: StoredModel | t.secret != none && s in (t.derivationOf* - t)
}

fact {
    all s: StoredModel | (s.derivationOf * s.derivationOf*) & s = none
}

fact {
    all s: StoredModel | s.public = none => #s.^derivationOf <= 1
}

fact {
    all s: StoredModel | (s.derivationOf * s.derivationOf*) & Secret != none => s in Secret
}

fact {
    all s: Secret | s.public != none && s.secret = none => no t: StoredModel | s in t.derivationOf* && t.secret != none
}

fact {
    all c: Command | #c.^command = 1
}

fact {
    all s: StoredModel | s.public = none <=> s.command != none
}

fact {
    all i: Instance | i.model = {s: StoredModel | s.command = i.instanceOf}
}

fact {
    all c: Command | #c.^instanceOf <= 1
}