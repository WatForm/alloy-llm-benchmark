sig StoredModel {
    derivationOf: lone StoredModel,
    public: lone Link,
    secret: lone Link,
    command: lone Command
}

sig Link {}

sig Command {}

sig Instance {
    instanceOf: one Command,
    model: StoredModel,
    link: one Link
}

sig Secret extends StoredModel {}

all l: Link | #(l.^public + l.^secret + l.^link) = 1

all s: StoredModel | s.secret != none implies s in Secret

all s: Secret | s.secret != none implies s.public != none

all s: Secret | s.public != none implies s.(derivationOf*) & Link.^secret != none

all s: StoredModel | s !in (s.(derivationOf*) - {s})

all s: StoredModel | s.public = none implies #s.^derivationOf <= 1

all s: StoredModel | (s.(derivationOf*) - {s}) & Secret != none implies s in Secret

all s: Secret | s.public != none && s.secret = none implies s.(^derivationOf*) & Link.^secret = none

all c: Command | #c.^command = 1

all s: StoredModel | s.public = none iff s.command != none

all i: Instance | i.model = i.instanceOf.^command

all c: Command | #c.^instanceOf <= 1