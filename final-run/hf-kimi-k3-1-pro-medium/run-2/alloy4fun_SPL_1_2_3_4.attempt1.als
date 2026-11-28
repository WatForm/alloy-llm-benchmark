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
    model: set StoredModel,
    link: one Link
}

sig Secret in StoredModel {}

fact {
    disj[StoredModel, Link, Command, Instance]
}

fact {
    all l: Link | one (public.l + secret.l + link.l)
}

fact {
    all s: StoredModel | some s.secret implies s in Secret
}

fact {
    all s: Secret | some s.secret implies some s.public
}

fact {
    all s: Secret |
        some s.public implies (some s.secret or some s.^derivationOf.secret)
}

fact {
    no s: StoredModel | s in s.^derivationOf
}

fact {
    all s: StoredModel | no s.public implies lone derivationOf.s
}

fact {
    all s: StoredModel | some s.^derivationOf & Secret implies s in Secret
}

fact {
    all s: Secret |
        (some s.public and no s.secret) implies
            no m: StoredModel | s in m.*derivationOf and some m.secret
}

fact {
    all c: Command | one command.c
}

fact {
    all s: StoredModel | no s.public iff some s.command
}

fact {
    all i: Instance |
        i.model = { s: StoredModel | s.command = i.instanceOf }
}

fact {
    all c: Command | lone instanceOf.c
}