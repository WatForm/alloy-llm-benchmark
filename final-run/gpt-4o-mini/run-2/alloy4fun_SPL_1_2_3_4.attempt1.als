sig StoredModel {}
sig Link {}
sig Command {}
sig Instance {
    instanceOf: Command,
    model: set StoredModel,
    link: Link
}

sig Secret extends StoredModel {}

fact {
    all sm: StoredModel | lone sm.derivationOf // derivationOf relation
    all sm: StoredModel | lone sm.public: Link
    all sm: StoredModel | lone sm.secret: Link
    all sm: StoredModel | lone sm.command: Command

    all s: Secret | lone s.secret: Link implies lone s.public: Link
    all s: Secret | lone s.public: Link implies (s.secret: Link or (s.derivationOf.*(Secret).secret: Link))

    no sm: StoredModel | sm.derivationOf.*(StoredModel) = sm

    all sm: StoredModel | no sm.public: Link implies lone sm.derivationOf
    all sm: StoredModel | sm.derivationOf.*(Secret) implies sm: Secret

    all s: Secret | lone s.public: Link and no s.secret: Link implies no sm: StoredModel | sm.derivationOf.*(Secret) and sm.secret: Link

    all c: Command | lone c.command: StoredModel

    all sm: StoredModel | no sm.public: Link <=> some sm.command: Command

    all i: Instance | i.model = StoredModel | i.instanceOf: Command
    all c: Command | lone c.instanceOf
}  

// relations
some StoredModel.derivationOf: StoredModel
some StoredModel.public: Link
some StoredModel.secret: Link
some StoredModel.command: Command
some Instance.link: Link