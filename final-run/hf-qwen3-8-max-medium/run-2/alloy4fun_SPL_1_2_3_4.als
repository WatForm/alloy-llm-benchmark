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

sig Secret extends StoredModel {}

fact disjoint_kinds {
    no StoredModel & Link
    no StoredModel & Command
    no StoredModel & Instance
    no Link & Command
    no Link & Instance
    no Command & Instance
}

fact link_owner {
    all l: Link | one ({m: StoredModel | l in m.public or l in m.secret} + {i: Instance | l = i.link})
}

fact secret_from_secret_link {
    all m: StoredModel | some m.secret implies m in Secret
}

fact secret_with_secret_link_has_public {
    all s: Secret | some s.secret implies some s.public
}

fact secret_with_public_reaches_secret_link {
    all s: Secret | some s.public implies (some s.secret or some (s.^derivationOf).secret)
}

fact acyclic_derivation {
    all m: StoredModel | m not in m.^derivationOf
}

fact no_public_at_most_one_derived {
    all m: StoredModel | no m.public implies lone m.~derivationOf
}

fact reaches_secret_is_secret {
    all m: StoredModel | some (m.^derivationOf & Secret) implies m in Secret
}

fact secret_public_no_secret_no_reach_with_secret {
    all s: Secret | (some s.public and no s.secret) implies (no m: StoredModel | s in m.*derivationOf and some m.secret)
}

fact command_exactly_one_model {
    all c: Command | one c.~command
}

fact no_public_iff_command {
    all m: StoredModel | (no m.public) iff (some m.command)
}

fact instance_model_definition {
    all i: Instance | i.model = {m: StoredModel | m.command = i.instanceOf}
}

fact command_at_most_one_instance {
    all c: Command | lone c.~instanceOf
}