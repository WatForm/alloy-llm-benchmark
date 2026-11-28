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
    all sm: StoredModel | lone sm.derivationOf

    all sm: StoredModel | lone sm.public implies lone sm.secret
    all sm: StoredModel | lone sm.secret implies lone sm.public

    all sm: StoredModel | lone sm.command

    all sm: StoredModel | no sm.public <=> some sm.command

    all i: Instance | i.model = {m: StoredModel | m.command = i.instanceOf}

    all c: Command | lone c.command

    no sm: StoredModel | sm.derivationOf.*StoredModel = sm

    all s: Secret | lone s.secret implies lone s.public

    all s: Secret | lone s.public implies (s.secret in s.derivationOf.*StoredModel)
    
    all sm: StoredModel | no sm.public implies lone sm.derivationOf

    all s: Secret | lone s.public and no s.secret implies no sm: StoredModel | sm.derivationOf.*Secret and sm.secret
}