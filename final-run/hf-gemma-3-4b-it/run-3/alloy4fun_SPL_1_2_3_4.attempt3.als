```alloy
sig Kind {
    StoredModel : Kind
    Link
    Command
    Instance
}

sig LinkProperty {
    public : Link -> Kind
    secret : Link -> Kind
    link : Link -> Link
}

fact Disjoint {
    StoredModel <> Link
    StoredModel <> Command
    StoredModel <> Instance
    Link <> Command
    Link <> Instance
    Command <> Instance
}

fact Derivation {
    StoredModel.derivationOf : Kind -> KindSet(StoredModel)
}

fact Association {
    StoredModel.public : LinkProperty.public -> Kind
    StoredModel.secret : LinkProperty.secret -> Kind
    StoredModel.command : Command -> Kind
}

fact SecretSubset {
    StoredModel <: Secret
}

fact InstanceAssociation {
    Instance.instanceOf : Command
    Instance.model : KindSet(StoredModel)
    Instance.link : Link
}

fact LinkOwner {
    Link.owner : Kind
}

fact SecretLinkSecret {
    Secret.secret : LinkProperty.secret
}

fact SecretLinkPublic {
    Secret.public : LinkProperty.public
}

fact SecretPublicReachSecret {
    Secret.public -> Secret
}

fact SecretPublicReachSecretDerivation {
    Secret.public -> (
        (StoredModel.derivationOf : Kind -> KindSet(StoredModel)) ->
        StoredModel in StoredModel.derivationOf.result ->
        StoredModel.secret
    )
}

fact NoSelfDerivation {
    StoredModel.derivationOf : Kind -> KindSet(StoredModel)
}

fact NoPublicLinkNoCommand {
    StoredModel.public == false -> Command
}

fact NoPublicLinkOneDerivation {
    StoredModel.public == false -> StoredModel.derivationOf.result <= 1
}

fact ReachSecret {
    StoredModel.derivationOf : Kind -> KindSet(StoredModel) -> Secret
}

fact CommandInstance {
    Command.instanceOf : Instance
}

fact CommandOneInstance {
    Command.instanceOf : Instance <= 1
}

sig Secret {
    secret : LinkProperty.secret
}

sig Instance {
    instanceOf : Command
    model : KindSet(StoredModel)
    link : Link
}

sig Command {
    instanceOf : Instance
}

sig Link {
    owner : Kind
}
```