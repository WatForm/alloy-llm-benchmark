sig Link {}
sig Command {}
sig StoredModel {
    derivationOf: lone StoredModel,
    public: lone Link,
    secret: lone Link,
    command: lone Command
}
sig Secret extends StoredModel {}
sig Instance {
    instanceOf: Command,
    model: set StoredModel,
    link: one Link
}
fact {
    all l: Link |
        let owners = { s: StoredModel | s.public = l } +
                      { s: StoredModel | s.secret = l } +
                      { i: Instance | i.link = l } |
            #owners = 1
}
fact {
    all sm: StoredModel | (sm.public = none) <=> (sm.command != none)
}
fact {
    all s: Secret | s.secret != none => sm in Secret
}
fact {
    all s: Secret | s.secret != none => s.public != none
}
fact {
    all s: Secret | s.public != none =>
        (s.secret != none or some t: s.derivationOf^+ | t.secret != none)
}
fact {
    all sm: StoredModel | sm !in sm.derivationOf^+
}
fact {
    all sm: StoredModel | sm.public = none =>
        #( { p: StoredModel | p.derivationOf = sm } ) <= 1
}
fact {
    all sm: StoredModel | (some t: sm.derivationOf^+ | t in Secret) => sm in Secret
}
fact {
    all s: Secret |
        s.public != none && s.secret = none =>
            all sm: StoredModel | s in sm.derivationOf* => sm.secret = none
}
fact {
    all c: Command | #( { sm: StoredModel | sm.command = c } ) = 1
}
fact {
    all i: Instance |
        i.model = { sm: StoredModel | sm.command = i.instanceOf }
}
fact {
    all c: Command | #( { i: Instance | i.instanceOf = c } ) <= 1
}