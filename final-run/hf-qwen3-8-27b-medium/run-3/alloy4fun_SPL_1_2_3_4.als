sig StoredModel {
    derivationOf: lone StoredModel,
    public: lone Link,
    secret: lone Link,
    command: lone Command
}

sig Link {}

sig Command {}

sig Secret extends StoredModel {}

sig Instance {
    instanceOf: one Command,
    model: StoredModel,
    link: one Link
}

fact {
    all l: Link | #({s: StoredModel | l in s.public} + {s: StoredModel | l in s.secret} + {i: Instance | l in i.link}) = 1
    all s: StoredModel | s.secret != none => s in Secret
    all s: Secret | s.secret != none => s.public != none
    all s: Secret | s.public != none => (s.derivationOf* & {t: StoredModel | t.secret != none} != none) or ({t: StoredModel | t.secret != none and s in t.derivationOf^} != none)
    all s: StoredModel | s & s.derivationOf^ = none
    all s: StoredModel | s.public = none => #{t: StoredModel | s in t.derivationOf} <= 1
    all s: StoredModel | s.derivationOf^ & Secret != none => s in Secret
    all s: Secret | s.public != none and s.secret = none => {t: StoredModel | s in t.derivationOf* and t.secret != none} = none
    all c: Command | #{s: StoredModel | c in s.command} = 1
    all s: StoredModel | s.public = none iff s.command != none
    all i: Instance | i.model = {s: StoredModel | i.instanceOf in s.command}
    all c: Command | #{i: Instance | c in i.instanceOf} <= 1
}