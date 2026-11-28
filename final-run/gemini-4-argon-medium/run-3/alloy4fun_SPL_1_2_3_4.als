sig StoredModel {
    derivationOf: lone StoredModel,
    public: lone Link,
    secret: lone Link,
    command: lone Command
}

sig Secret in StoredModel {}

sig Link {}

sig Command {}

sig Instance {
    instanceOf: one Command,
    model: set StoredModel,
    link: one Link
}

fact {
    // Every "Link" has exactly one owner, where an owner is an element related to that "Link" through at least one of the "public", "secret", or "link" relations.
    all l: Link | one l.~(public + secret + link)

    // Every "StoredModel" that has a "secret" "Link" is a "Secret".
    all m: StoredModel | some m.secret implies m in Secret

    // Every "Secret" that has a "secret" "Link" must have a "public" "Link".
    all s: Secret | some s.secret implies some s.public

    // Every "Secret" that has a "public" "Link" must reach a "secret" "Link" or must be reach a "secret" "Link" via one or more "derivationOf" steps.
    all s: Secret | some s.public implies some s.(*derivationOf).secret

    // No "StoredModel" is reachable from itself by following "derivationOf" one or more times.
    all m: StoredModel | m not in m.^derivationOf

    // Every "StoredModel" that has no "public" "Link" is the "derivationOf" at most one "StoredModel".
    all m: StoredModel | no m.public implies lone derivationOf.m

    // Every "StoredModel" that can reach a "Secret" by following one or more "derivationOf" steps is also a "Secret".
    all m: StoredModel | some (m.^derivationOf & Secret) implies m in Secret

    // If a "Secret" has a "public" value and no "secret" value, then there is no "StoredModel" that can reach it by following "derivationOf" zero or more times that has a "secret" value.
    all s: Secret | (some s.public and no s.secret) implies no ((*derivationOf).s).secret

    // Every "Command" is the "command" of exactly one "StoredModel".
    all c: Command | one command.c

    // Every "StoredModel" has no "public" value if and only if it has some "command".
    all m: StoredModel | no m.public iff some m.command

    // For every "Instance", its "model" set is exactly the set of "StoredModel"s whose "command" value is the "instanceOf" value of the "Instance".
    all i: Instance | i.model = command.(i.instanceOf)

    // Every "Command" has at most one "Instance" that is the "instanceOf" of that "Command".
    all c: Command | lone instanceOf.c
}