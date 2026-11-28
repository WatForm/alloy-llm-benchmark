sig StoredModel {
    derivationOf: lone StoredModel
    `public`: lone Link
    `secret`: lone Link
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
    all l: Link | #((`public`^- )[l]) + #((`secret`^- )[l]) + #((link^- )[l]) = 1
}

fact NoCycle {
    all sm: StoredModel | no sm in sm.derivationOf+
}

fact SecretFromSecretLink {
    all sm: StoredModel | sm.`secret` != none implies sm in Secret
}

fact SecretHasPublic {
    all s: Secret | s.`secret` != none implies s.`public` != none
}

fact SecretReachSecret {
    all s: Secret | s.`public` != none implies (s.`secret` != none or some sm: StoredModel | sm in s.derivationOf+ and sm.`secret` != none)
}

fact InheritDerivation {
    all sm: StoredModel | sm.`public` = none implies #(derivationOf^- )[sm] <= 1
}

fact ReachSecretImplySecret {
    all sm: StoredModel | (some sp: Secret | sp in sm.derivationOf+) implies sm in Secret
}

fact NoReachSecretFromPrivate {
    all s: Secret | s.`public` != none and s.`secret` = none implies no sm: StoredModel | sm in s.derivationOf* and sm.`secret` != none
}

fact CommandExistence {
    all sm: StoredModel | sm.`public` = none <=> sm.command != none
}

fact OneCommand {
    all c: Command | one sm: StoredModel | sm.command = c
}

fact InstanceModelEq {
    all i: Instance | i.model = { sm: StoredModel | sm.command = i.instanceOf }
}

fact InstanceAtMostOne {
    all c: Command | #(instanceOf^- )[c] <= 1
}