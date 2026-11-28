sig StoredModel {
    derivationOf: lone StoredModel,
    public: lone Link,
    secret: lone Link,
    command: lone Command
}

sig Secret extends StoredModel {}

sig Link {
    owner: some (StoredModel + Secret + Instance)
}

sig Command {
    command: lone StoredModel
}

sig Instance {
    instanceOf: Command,
    model: set StoredModel,
    link: Link
}

fact {
    all sm: StoredModel | no sm.derivationOf.*StoredModel = sm

    all sm: StoredModel | no sm.public implies lone sm.derivationOf

    all sm: StoredModel | sm.derivationOf.*Secret implies sm: Secret

    all s: Secret | lone s.secret implies lone s.public

    all s: Secret | lone s.public implies (s.secret or s.derivationOf.*StoredModel.secret)

    all s: Secret | lone s.public and no s.secret implies no sm: StoredModel | sm.derivationOf.*Secret and sm.secret

    all c: Command | lone c.command

    all sm: StoredModel | no sm.public <=> some sm.command

    all i: Instance | i.model = StoredModel | i.instanceOf

    all c: Command | lone c.instanceOf
}