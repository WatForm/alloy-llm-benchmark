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
    all l: Link | #(l.~StoredModel.public + l.~StoredModel.secret + l.~Instance.link) = 1
    all s: StoredModel | s.secret != none => s in Secret
    all s: Secret | s.secret != none => s.public != none
    all s: Secret | s.public != none => s.secret != none or s in {t: StoredModel | t.secret != none}.~StoredModel.derivationOf^
    all s: StoredModel | s & s.derivationOf^ = none
    all s: StoredModel | s.public = none => #s.~StoredModel.derivationOf <= 1
    all s: StoredModel | s.derivationOf^ & Secret != none => s in Secret
    all s: Secret | s.public != none and s.secret = none => ({s} + s.~StoredModel.derivationOf^) & {t: StoredModel | t.secret != none} = none
    all c: Command | #c.~StoredModel.command = 1
    all s: StoredModel | s.public = none iff s.command != none
    all i: Instance | i.model = i.instanceOf.~StoredModel.command
    all c: Command | #c.~Instance.instanceOf <= 1
}