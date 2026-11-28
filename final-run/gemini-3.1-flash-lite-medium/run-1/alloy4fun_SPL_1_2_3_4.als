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
    all l: Link | one e: (StoredModel + Instance) | l in e.public or l in e.secret or l in e.link
    all s: StoredModel | some s.secret implies s in Secret
    all s: Secret | some s.secret implies some s.public
    all s: Secret | some s.public implies (some s.secret or some (s.^(derivationOf) & Secret))
    no s: StoredModel | s in s.^(derivationOf)
    all s: StoredModel | no s.public implies lone s.~derivationOf
    all s: StoredModel | (some (s.^(derivationOf) & Secret)) implies s in Secret
    all s: Secret | (some s.public and no s.secret) implies no sm: StoredModel | (s in sm.*(derivationOf)) and some sm.secret
    all c: Command | one s: StoredModel | s.command = c
    all s: StoredModel | (no s.public) <=> (some s.command)
    all i: Instance | i.model = { s: StoredModel | s.command = i.instanceOf }
    all c: Command | lone i: Instance | i.instanceOf = c
}