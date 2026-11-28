sig StoredModel {
    derivationOf: lone StoredModel,
    public: lone Link,
    secret: lone Link,
    command: lone Command
}

sig Link {}

sig Command {}

sig Instance {
    instanceOf: Command,
    model: StoredModel,
    link: Link
}

sig Secret extends StoredModel {}

fact {
    all l: Link | #(l."public" + l."secret" + l."link") = 1
    all m: StoredModel | m.secret != none => m in Secret
    all s: Secret | s.secret != none => s.public != none
    all s: Secret | s.public != none => s.secret != none or s.**derivationOf intersects (StoredModel: m | m.secret != none)
    all m: StoredModel | m not in m.**derivationOf
    all m: StoredModel | m.public = none => #m."derivationOf" <= 1
    all m: StoredModel | m.**derivationOf intersects Secret => m in Secret
    all s: Secret | s.public != none && s.secret = none => no m: StoredModel | m.secret != none && s in m.*derivationOf
    all c: Command | #c."command" = 1
    all m: StoredModel | m.public = none iff m.command != none
    all i: Instance | i.model = {m: StoredModel | m.command = i.instanceOf}
    all c: Command | #c."instanceOf" <= 1
}