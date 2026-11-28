sig Link {}
sig Command {}

sig StoredModel {
    derivationOf: lone StoredModel,
    public: lone Link,
    secret: lone Link,
    command: lone Command
}

sig Instance {
    instanceOf: one Command,
    model: set StoredModel,
    link: one Link
}

sig Secret in StoredModel {}

fact {
    all l: Link |
        one (public.l + secret.l + link.l)

    all m: StoredModel |
        some m.secret implies m in Secret

    all m: Secret |
        some m.secret implies some m.public

    all m: Secret |
        some m.public implies some ((m.*derivationOf).secret)

    all m: StoredModel |
        no (m & m.^derivationOf)

    all m: StoredModel |
        no m.public implies lone (derivationOf.m)

    all m: StoredModel |
        some (m.^derivationOf & Secret) implies m in Secret

    all s: Secret |
        (some s.public and no s.secret) implies
            no m: StoredModel |
                s in (m.*derivationOf) and some m.secret

    all c: Command |
        one (command.c)

    all m: StoredModel |
        (no m.public) iff (some m.command)

    all i: Instance |
        i.model = {m: StoredModel | m.command = i.instanceOf}

    all c: Command |
        lone (instanceOf.c)
}