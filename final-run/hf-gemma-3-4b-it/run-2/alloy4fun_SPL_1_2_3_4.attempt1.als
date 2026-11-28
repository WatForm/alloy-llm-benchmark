```alloy
sig Kind {
    StoredModel : Kind
    Link
    Command
    Instance
}

sig LinkProp {
    owner : Kind
}

pred derivationOf(s : Kind) {
    s == Kind.StoredModel /\
    size(s.derivationOf) in {0..1}
}

pred associatedPublicLink(s : Kind) {
    s == Kind.StoredModel /\
    size(s.public) in {0..1}
}

pred associatedSecretLink(s : Kind) {
    s == Kind.StoredModel /\
    size(s.secret) in {0..1}
}

pred hasCommand(s : Kind) {
    s == Kind.StoredModel /\
    size(s.command) in {0..1}
}

pred isSecret {
    s : Kind == Kind.StoredModel /\
    s == Kind.Link
}

pred hasSecretLink(s : Kind) {
    s == Kind.StoredModel /\
    s.secret != none
}

pred mustHavePublicLinkIfSecret(s : Kind) {
    s == Kind.StoredModel /\
    hasSecretLink(s) /\
    size(s.public) in {0..1}
}

pred mustReachSecretLinkIfPublic(s : Kind) {
    s == Kind.StoredModel /\
    s.public != none /\
    size(s.secret) in {0..1}
}

pred noSelfDerivation {
    s : Kind == Kind.StoredModel /\
    not (s in s.derivationOf)
}

pred hasCommandForStoredModel(c : Kind) {
    c == Kind.Command /\
    size(c.instanceOf) in {0..1}
}

pred hasModelForInstance(i : Kind) {
    i == Kind.Instance /\
    size(i.model) in {0..1}
}

pred hasLinkForInstance(i : Kind) {
    i == Kind.Instance /\
    size(i.link) in {0..1}
}

pred everyLinkHasOwner {
    l : Kind == Kind.Link /\
    size(l.owner) in {0..1}
}

pred everyStoredModelHasCommand {
    s : Kind == Kind.StoredModel /\
    s.command != none
}

pred noPublicLinkIfNoCommand {
    s : Kind == Kind.StoredModel /\
    s.public == none /\
    s.command != none
}

pred modelOfInstance(i : Kind, s : Kind) {
    i == Kind.Instance /\
    s == Kind.StoredModel /\
    s.command == i.instanceOf /\
    s in i.model
}

pred oneInstancePerCommand {
    c : Kind == Kind.Command /\
    size(c.instanceOf) in {0..1}
}

pred secretHasPublic {
    s : Kind == Kind.Secret /\
    s.public != none /\
    not (s.secret != none)
}
```