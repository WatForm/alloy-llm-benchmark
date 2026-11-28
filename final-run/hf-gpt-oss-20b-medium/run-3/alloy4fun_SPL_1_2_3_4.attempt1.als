sig StoredModel {
    derivationOf: lone StoredModel
    public: lone Link
    secret: lone Link
    command: lone Command
}

sig Link {}

sig Command {}

sig Instance {
    instanceOf: one Command
    model: set StoredModel
    link: one Link
}

sig Secret extends StoredModel {}

fact DerivationOwners {
    all l: Link | #( (public^-)[l] + (secret^-)[l] + (link^-)[l] ) = 1
}

fact NoCycle {
    all sm: StoredModel | no sm in sm.derivationOf+
}

fact SecretFromSecretLink {
    all sm: StoredModel | secret[sm] != none => sm in Secret
}

fact SecretHasPublic {
    all s: Secret | secret[s] != none => public[s] != none
}

fact SecretReachSecret {
    all s: Secret | public[s] != none and secret[s] = none implies
        some sm: StoredModel | sm in s.derivationOf+ and secret[sm] != none
}

fact InheritDerivation {
    all sm: StoredModel | public[sm] = none => #(derivationOf^- [sm]) <= 1
}

fact ReachSecretImplySecret {
    all sm: StoredModel | sm.derivationOf+.Secret != none => sm in Secret
}

fact NoReachSecretFromPrivate {
    all s: Secret | public[s] != none and secret[s] = none implies
        no sm: StoredModel | s in sm.derivationOf* and secret[sm] != none
}

fact CommandExistence {
    all sm: StoredModel | (public[sm] = none) <=> (command[sm] != none)
}

fact OneCommand {
    all c: Command | one sm: StoredModel | command[sm] = c
}

fact InstanceModelEq {
    all i: Instance | i.model = { sm: StoredModel | sm.command = i.instanceOf }
}

fact InstanceAtMostOne {
    all c: Command | #(instanceOf^- [c]) <= 1
}