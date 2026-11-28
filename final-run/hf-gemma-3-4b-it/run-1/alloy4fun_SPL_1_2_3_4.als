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

pred derivationOf(s : StoredModel) {
    s.StoredModel in s.StoredModel
}

pred publicLink(s : StoredModel) {
    s.Link in [l | l.owner == s] and l.owner.public
}

pred secretLink(s : StoredModel) {
    s.Link in [l | l.owner == s] and l.owner.secret
}

pred command(s : StoredModel) {
    s.Command in s.Command
}

pred isSecret(s : StoredModel) {
    s.StoredModel in sig Kind.Secret
}

pred hasSecretLink(s : StoredModel) {
    s.Link in [l | l.owner == s] and l.owner.secret
}

pred hasPublicLink(s : StoredModel) {
    s.Link in [l | l.owner == s] and l.owner.public
}

pred secretReachesSecret(s : StoredModel) {
    s.StoredModel in sig Kind.Secret and derivationOf(s)
}

pred secretReachesNonSecret(s : StoredModel) {
    s.StoredModel in sig Kind.Secret and not secretReachesSecret(s)
}

pred noSelfDerivation {
    not derivationOf(s) in [s | s.StoredModel == s.StoredModel]
}

pred noPublicIfNoCommand(s : StoredModel) {
    not publicLink(s) implies s.Command
}

pred modelOfInstance(i : Instance) {
    i.StoredModel in [s | s.Command == i.instanceOf]
}

pred instanceOfCommand(i : Instance) {
    i.Command == i.instanceOf
}

assert noSelfDerivation {}
assert noPublicIfNoCommand {}
assert modelOfInstance {}
assert instanceOfCommand {}
```