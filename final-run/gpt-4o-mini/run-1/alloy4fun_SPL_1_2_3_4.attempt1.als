sig StoredModel {}

sig Link {
    owner: one StoredModel
}

sig Command {}

sig Instance {
    instanceOf: one Command,
    model: set StoredModel,
    link: one Link
}

abstract sig Secret extends StoredModel {}

fact {
    // Derivation of relation
    all sm: StoredModel | lone sm.derivationOf

    // Association of Links
    all sm: StoredModel | lone sm.public + lone sm.secret

    // Association of Commands
    all sm: StoredModel | lone sm.command

    // Every Link has exactly one owner
    all l: Link | lone l.owner

    // Secrets with secret Links are Secrets
    all sm: StoredModel | sm.secret in Link implies sm in Secret

    // Secrets with secret Links must have public Links
    all s: Secret | s.secret in Link implies s.public in Link

    // Secrets with public Links must reach secret Links
    all s: Secret | s.public in Link implies (s.secret in Link or s.derivationOf.*.secret in Link)

    // No StoredModel is reachable from itself
    no sm: StoredModel | sm in sm.derivationOf.*

    // StoredModels with no public Links
    all sm: StoredModel | no sm.public in Link implies lone sm.derivationOf

    // StoredModels that can reach a Secret are Secrets
    all sm: StoredModel | sm.derivationOf.*.Secret implies sm in Secret

    // Secrets must not be reachable without a secret value
    all s: Secret | s.public in Link && no s.secret in Link implies no sm: StoredModel | sm.derivationOf.*.secret in Link 

    // Every Command is the command of exactly one StoredModel
    all c: Command | one sm: StoredModel | sm.command = c

    // StoredModels have no public value if and only if they have a command
    all sm: StoredModel | no sm.public in Link <=> some sm.command

    // Each Instance model set corresponds to its instanceOf Command
    all i: Instance | i.model = StoredModel | StoredModel.command = i.instanceOf

    // Each Command has at most one Instance
    all c: Command | lone i: Instance | i.instanceOf = c
}