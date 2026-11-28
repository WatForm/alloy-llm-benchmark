abstract sig Element {}

sig StoredModel extends Element {
    derivationOf: lone StoredModel,
    public: lone Link,
    secret: lone Link,
    command: lone Command
}

sig Link extends Element {}

sig Command extends Element {}

sig Instance extends Element {
    instanceOf: one Command,
    model: set StoredModel,
    link: one Link
}

sig Secret extends StoredModel {}

fact {
    all l: Link | one ({sm: StoredModel | l in (sm.public + sm.secret)} + {i: Instance | i.link = l})

    all sm: StoredModel | some sm.secret implies sm in Secret

    all s: Secret | some s.secret implies some s.public

    all s: Secret | some s.public implies (some s.secret or some (s.^derivationOf).secret)

    all sm: StoredModel | sm not in sm.^derivationOf

    all sm: StoredModel | no sm.public implies lone sm.~derivationOf

    all sm: StoredModel | some (sm.^derivationOf & Secret) implies sm in Secret

    all s: Secret | (some s.public and no s.secret) implies (no sm: StoredModel | s in sm.*derivationOf and some sm.secret)

    all c: Command | one c.~command

    all sm: StoredModel | (no sm.public) iff (some sm.command)

    all i: Instance | i.model = {sm: StoredModel | sm.command = i.instanceOf}

    all c: Command | lone c.~instanceOf
}