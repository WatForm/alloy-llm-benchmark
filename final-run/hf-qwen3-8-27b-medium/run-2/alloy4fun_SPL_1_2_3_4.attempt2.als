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
    all l: Link | #({s: StoredModel | s.public = l or s.secret = l}) + #({i: Instance | i.link = l}) = 1
}

fact {
    all s: StoredModel | s.secret != none => s in Secret
}

fact {
    all s: Secret | s.secret != none => s.public != none
}

fact {
    all s: Secret | s.public != none => s.secret != none || some t: StoredModel | t.secret != none && t in s.(derivationOf).(derivationOf*)
}

fact {
    all s: StoredModel | s !in s.(derivationOf).(derivationOf*)
}

fact {
    all s: StoredModel | s.public = none => #s.^derivationOf <= 1
}

fact {
    all s: StoredModel | (s.(derivationOf).(derivationOf*)) & Secret != none => s in Secret
}

fact {
    all s: Secret | s.public != none && s.secret = none => no t: StoredModel | t.secret != none && s in t.(derivationOf*)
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